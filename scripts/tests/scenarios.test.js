'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { test } = require('node:test');
const { git, makeFolder, makeRepo, runFileWith } = require('./fixture.js');

const script = fs.readFileSync(path.join(__dirname, '../scenarios'), 'utf8');
const standIn = path.join(__dirname, 'stand-in-claude.js');
const asUser = ['-c', 'user.name=Kit', '-c', 'user.email=kit@example.com', '-c', 'commit.gpgsign=false'];

function skill(name, more = '') {
  return { [`skills/${name}/SKILL.md`]: `---\nname: ${name}\ndescription: Test skill.\n${more}---\nDo it.\n` };
}

// A case as the layout has it: case.yaml, prompt.md, a seed script and graders.
function scenario(place, { tools = '[Read, Skill]', max = '' } = {}) {
  const [name, label] = place.split('/');
  return {
    [`scenarios/${place}/case.yaml`]: `schema_version: "1.1"\nname: ${label}\ncontext:\n  scaffold_script: seed.sh\n`,
    [`scenarios/${place}/prompt.md`]: `---\nmax_turns: 20\nallowed_tools: ${tools}\n---\nIs it good?\n`,
    [`scenarios/${place}/seed.sh`]: 'echo hello > notes.md\n',
    [`scenarios/${place}/graders/fired.md`]: `---\ntype: tool_used\ntool: Skill\ninput_match: '${name}'\n${max}---\n`,
    [`scenarios/${place}/graders/reply.md`]: '---\ntype: llm\n---\nPASS if it says yes.\n',
  };
}

const miss = { max: 'min: 0\nmax: 0\n' };
const guide = { ...skill('find-shells'), ...scenario('find-shells/hit') };

// The real claude spends money, so no test may reach it: the path holds only
// the stand-in and Git, and the home has no login. Run the script with run().
function makeHome(t, { settings, claude }) {
  const home = makeFolder(t, {
    'bin/keep': '',
    'tmp/keep': '',
    ...(claude && { 'bin/claude': `#!/bin/sh\nexec '${process.execPath}' '${standIn}' "$@"\n` }),
    ...(settings && { '.claude/settings.json': JSON.stringify(settings) }),
  });
  if (claude) fs.chmodSync(path.join(home, 'bin/claude'), 0o755);
  const git = process.env.PATH.split(path.delimiter).map((place) => path.join(place, 'git')).find((file) => fs.existsSync(file));
  fs.symlinkSync(git, path.join(home, 'bin/git'));
  return home;
}

// Runs the script in a committed repo, with a stand-in for claude.
function run(t, files, options = {}) {
  const { args = ['find-shells'], plan = {}, env = {}, settings = { model: 'opus' }, claude = true, commit = true, change } = options;
  const repo = makeRepo(t, { 'scripts/scenarios': script, ...files });
  if (commit) git(repo, ...asUser, 'commit', '-qm', 'all');
  change?.(repo);
  const home = makeHome(t, { settings, claude });
  const log = path.join(home, 'log');
  const result = runFileWith({
    ...env,
    HOME: home,
    USERPROFILE: home,
    TMPDIR: path.join(home, 'tmp'),
    PATH: path.join(home, 'bin'),
    ANTHROPIC_MODEL: env.ANTHROPIC_MODEL,
    ANTHROPIC_API_KEY: undefined,
    ANTHROPIC_AUTH_TOKEN: undefined,
    CLAUDE_CODE_OAUTH_TOKEN: undefined,
    CLAUDE_CONFIG_DIR: env.CLAUDE_CONFIG_DIR,
    STAND_IN_LOG: log,
    STAND_IN_PLAN: JSON.stringify(plan),
  }, path.join(repo, 'scripts/scenarios'), ...args);
  const calls = fs.existsSync(log) ? fs.readFileSync(log, 'utf8').trim().split('\n').map((line) => JSON.parse(line)) : [];
  return { ...result, calls, repo, home };
}

// What is printed to be pasted: the lines that start with a date.
function resultLines({ stdout }) {
  return stdout.split('\n').filter((line) => /^- \d{4}-\d\d-\d\d: /.test(line)).map((line) => line.slice('- 2026-12-02: '.length));
}

test('a guide hit is run three times in each arm, and each arm reported on a line', (t) => {
  const { status, calls, repo, ...result } = run(t, guide);
  const commit = fs.readFileSync(path.join(repo, '.git/logs/HEAD'), 'utf8').split(' ')[1].slice(0, 7);
  assert.deepEqual(resultLines(result), [
    `find-shells/hit, with the Kit: 3 of 3 passed, skill picked in 3; opus, Claude Code 9.8.7, commit ${commit}`,
    `find-shells/hit, without the Kit: 0 of 3 passed; opus, Claude Code 9.8.7, commit ${commit}`,
  ]);
  assert.equal(status, 0);
  assert.equal(calls.length, 1);
  assert.equal(calls[0].values['--ablation'], 'with-without');
  assert.equal(calls[0].values['--runs'], '3');
});

const armsOf = ({ calls }) => Object.fromEntries(calls.map(({ values }) => [values['--case'], values['--ablation']]));

test('a near miss is run in one arm', (t) => {
  const result = run(t, { ...guide, ...scenario('find-shells/miss', miss) });
  assert.deepEqual(armsOf(result), { hit: 'with-without', miss: 'none' });
  assert.deepEqual(resultLines(result).map((line) => line.split(';')[0]), [
    'find-shells/hit, with the Kit: 3 of 3 passed, skill picked in 3',
    'find-shells/hit, without the Kit: 0 of 3 passed',
    'find-shells/miss, with the Kit: 3 of 3 passed',
  ]);
});

test('a hit that also checks that a neighbor is left alone is still a hit', (t) => {
  const neighbor = { 'scenarios/find-shells/hit/graders/neighbor.md': "---\ntype: tool_used\ntool: Skill\ninput_match: 'polish-shells'\nmin: 0\nmax: 0\n---\n" };
  assert.deepEqual(armsOf(run(t, { ...guide, ...neighbor })), { hit: 'with-without' });
});

test('a check that no skill at all is picked makes a near miss', (t) => {
  const none = { 'scenarios/find-shells/hit/graders/fired.md': '---\ntype: tool_used\ntool: "Skill"\nmin: 0\nmax: 0\n---\n' };
  assert.deepEqual(armsOf(run(t, { ...guide, ...none })), { hit: 'none' });
});

test('a command is run in one arm', (t) => {
  const command = { ...skill('find-shells', 'disable-model-invocation: true\n'), ...scenario('find-shells/hit') };
  assert.deepEqual(armsOf(run(t, command)), { hit: 'none' });
});

test('every call passes the required flags', (t) => {
  const { calls } = run(t, { ...guide, ...scenario('find-shells/miss', miss) });
  assert.equal(calls.length, 2);
  for (const { flags, values } of calls) {
    assert.deepEqual(flags.toSorted(), ['--no-publish', '--scaffold', '--trust-plugin']);
    assert.equal(values['--runs'], '3');
    assert.equal(values['--model'], 'opus');
    assert.equal(values['--judge-model'], 'opus');
    assert.equal(values['--max-cost-usd'] > 0, true);
  }
});

test('the model is the one asked for, else the one in the environment, else the one in settings', (t) => {
  const models = (options) => run(t, guide, options).calls.map(({ values }) => [values['--model'], values['--judge-model']])[0];
  const env = { ANTHROPIC_MODEL: 'sonnet' };
  assert.deepEqual(models({ env, args: ['find-shells', '--model', 'haiku'] }), ['haiku', 'haiku']);
  assert.deepEqual(models({ env }), ['sonnet', 'sonnet']);
  assert.deepEqual(models({}), ['opus', 'opus']);
  const config = makeFolder(t, { 'settings.json': '{"model":"fable"}' });
  assert.deepEqual(models({ env: { CLAUDE_CONFIG_DIR: config } }), ['fable', 'fable']);
});

test('without a normal model, nothing is run', (t) => {
  for (const settings of [null, {}]) {
    assertRefused(run(t, guide, { settings }), 'no model: pass --model, or set one in Claude Code');
  }
});

test('skills and scenarios are copied, links included', (t) => {
  const result = run(t, guide, {
    change: (repo) => {
      fs.mkdirSync(path.join(repo, 'shared/deep'), { recursive: true });
      fs.writeFileSync(path.join(repo, 'shared/deep/shapes.md'), 'spirals\n');
      fs.symlinkSync('../../shared/deep', path.join(repo, 'skills/find-shells/reference'));
      fs.symlinkSync('deep/shapes.md', path.join(repo, 'shared/link.md'));
      fs.symlinkSync('../../../shared/link.md', path.join(repo, 'scenarios/find-shells/hit/shapes.md'));
    },
  });
  const [{ target, links, files }] = result.calls;
  assert.deepEqual(links, []);
  assert.deepEqual(JSON.parse(files['.claude-plugin/plugin.json']), { name: 'kit' });
  assert.equal(files['skills/find-shells/SKILL.md'], guide['skills/find-shells/SKILL.md']);
  assert.equal(files['skills/find-shells/reference/shapes.md'], 'spirals\n');
  assert.equal(files['scenarios/find-shells/hit/shapes.md'], 'spirals\n');
  assert.equal(files['scenarios/find-shells/hit/seed.sh'], 'echo hello > notes.md\n');
  assert.equal(path.relative(result.repo, target).startsWith('..'), true);
  assert.equal(fs.existsSync(target), false); // thrown away
});

test('a case is granted Write and Edit if it asks, and others are not', (t) => {
  const { calls } = run(t, { ...guide, ...scenario('find-shells/writes', { tools: '[Read, Write, Edit]' }) });
  assert.deepEqual(calls.map(({ values }) => [values['--case'], values['--allow-tools']]), [
    ['hit', undefined],
    ['writes', ['Write', 'Edit']],
  ]);
});

// Every way a case can write a list of tools.
const toolLists = {
  'in brackets': '[Read, TOOL]',
  'in brackets over lines': '[\n  Read,\n  TOOL\n]',
  'in quotes': '["Read", "TOOL"]',
  'in single quotes': "[ 'TOOL' ]",
  'as a list': '\n  - Read\n  - TOOL',
  'as a list that is not indented': '\n- Read\n- TOOL',
  'as a list with comments': ' # what it needs\n\n  # to read\n  - Read # files\n  - "TOOL" # and more',
};

for (const [how, list] of Object.entries(toolLists)) {
  test(`Write is granted when asked for ${how}`, (t) => {
    const { calls, output } = run(t, { ...guide, ...scenario('find-shells/hit', { tools: list.replace('TOOL', 'Write') }) });
    assert.deepEqual(calls[0]?.values['--allow-tools'], ['Write'], output);
  });

  test(`Bash is refused when asked for ${how}`, (t) => {
    const result = run(t, { ...guide, ...scenario('find-shells/hit', { tools: list.replace('TOOL', 'Bash') }) });
    assertRefused(result, 'scenarios/find-shells/hit/prompt.md: asks for Bash, which no Scenario gets');
  });
}

test('an unquoted Bash pattern is refused', (t) => {
  const result = run(t, { ...guide, ...scenario('find-shells/hit', { tools: '[Read, Bash(npm test *)]' }) });
  assertRefused(result, 'scenarios/find-shells/hit/prompt.md: asks for Bash(npm test *), which no Scenario gets');
});

for (const tool of ['Bash(git status)', 'Bash(npm test *)', 'Bash(*)', 'bash', 'PowerShell', 'WebFetch', 'mcp__files__write', 'Write(notes/**)', '*']) {
  test(`${tool} is refused`, (t) => {
    const result = run(t, { ...guide, ...scenario('find-shells/hit', { tools: `["${tool}"]` }) });
    assertRefused(result, `scenarios/find-shells/hit/prompt.md: asks for ${tool}, which no Scenario gets`);
  });
}

test('one case that asks for Bash stops them all, before any call', (t) => {
  const result = run(t, { ...guide, ...scenario('find-shells/last', { tools: '[Bash]' }) });
  assertRefused(result, 'scenarios/find-shells/last/prompt.md: asks for Bash, which no Scenario gets');
});

test('tools are asked for in prompt.md only', (t) => {
  const file = 'scenarios/find-shells/hit/case.yaml';
  const start = 'schema_version: "1.1"\nname: hit\n';
  const places = {
    execution: `${start}execution:\n  allowed_tools: [Bash]\n`,
    '"execution"': `${start}"execution": {allowed_tools: [Bash]}\n`,
    allowed_tools: `${start}allowed_tools: [Bash]\n`,
    graders: `${start}graders:\n  - name: a\n    type: llm\n`,
    plugins: `${start}plugins: ["../.."]\n`,
  };
  for (const [key, text] of Object.entries(places)) {
    const named = key.replaceAll('"', '');
    assertRefused(run(t, { ...guide, [file]: text }), `${file}: "${named}" is not allowed here`);
  }
  assertRefused(run(t, { ...guide, [file]: `{name: hit, execution: {allowed_tools: [Bash]}}\n` }), `${file}:1: is not "key: value"`);
});

test('a prompt that asks for tools in a way that cannot be read is refused', (t) => {
  const file = 'scenarios/find-shells/hit/prompt.md';
  const refused = {
    '---\n{allowed_tools: [Bash]}\n---\nGo.\n': `${file}:2: is not "key: value"`,
    '---\nallowed_tools: *tools\n---\nGo.\n': `${file}: allowed_tools is not a plain list`,
    '---\nallowed_tools: >-\n  [Bash]\n---\nGo.\n': `${file}: allowed_tools is not a plain list`,
    '---\nallowed_tools: [[Bash]]\n---\nGo.\n': `${file}: allowed_tools is not a plain list`,
    '---\nallowed_tools: [Read]\nallowed_tools: [Bash]\n---\nGo.\n': `${file}: "allowed_tools" is repeated`,
    '---\nplugins: ["../.."]\n---\nGo.\n': `${file}: "plugins" is not allowed here`,
    'Go.\n': `${file}: has no frontmatter`,
    '---\nallowed_tools: [Bash]\nGo.\n': `${file}: has no frontmatter`,
  };
  for (const [text, message] of Object.entries(refused)) assertRefused(run(t, { ...guide, [file]: text }), message);
});

test('words about tools in the prompt or a comment are not a request', (t) => {
  const { status } = run(t, {
    ...guide,
    'scenarios/find-shells/hit/prompt.md': '---\r\n# not Bash\r\nmax_turns: 20\r\n---\r\nallowed_tools: [Bash]\r\n\r\nWhat does that mean?\r\n',
  });
  assert.equal(status, 0);
});

test('a caller cannot grant tools', (t) => {
  for (const option of [['--allow-tools', 'Bash'], ['--allow-tools=Bash'], ['--allowed-tools', 'Bash']]) {
    const result = run(t, guide, { args: ['find-shells', ...option] });
    assertRefused(result, `${option[0]}: tools are granted by a case only, and never Bash`);
  }
});

// A run that stops part way: what ran stays reported.
function assertStopped(result, message, calls = 1) {
  assert.match(result.output, message);
  assert.equal(result.status, 2);
  assert.equal(result.calls.length, calls);
}

const two = { ...guide, ...scenario('find-shells/miss', miss) };

test('it fails if no plugin loaded, though every run passed', (t) => {
  const result = run(t, two, { plan: { noPlugin: true, passes: { with: 3, without: 3 } } });
  assertStopped(result, /^scenarios: find-shells\/hit: the Kit did not load as a plugin, so nothing was tested$/m);
  assert.deepEqual(resultLines(result), []);
});

test('it fails if the runner gives no result', (t) => {
  assertStopped(run(t, two, { plan: { silent: true } }), /^scenarios: find-shells\/hit: claude plugin eval gave no result \(exit 1\)$/m);
  assertStopped(run(t, two, { plan: { noCases: true } }), /^scenarios: find-shells\/hit: claude plugin eval did not run this case$/m);
});

test('it stops if the runner stopped for another reason', (t) => {
  const result = run(t, two, { plan: { partial: 'auth_failed' } });
  assertStopped(result, /^scenarios: find-shells\/hit: claude plugin eval stopped early \(auth_failed\)$/m);
  assert.deepEqual(resultLines(result), []);
});

test('what finished before a failure stays reported', (t) => {
  const result = run(t, two, { plan: { cases: { miss: { noPlugin: true } } } });
  assertStopped(result, /^scenarios: find-shells\/miss: the Kit did not load/m, 2);
  assert.equal(resultLines(result).length, 2);
});

test('a missing claude is named', (t) => {
  assertRefused(run(t, guide, { claude: false }), 'cannot run claude: spawnSync claude ENOENT');
});

test('it stops at an estimated $10', (t) => {
  // The runner sees the ceiling before each run starts, so the third goes over.
  const result = run(t, two, { plan: { costPerRun: 4 } });
  assertStopped(result, /^scenarios: find-shells\/hit: stopped at the ceiling of \$10\.00; pass --max-cost to raise it$/m);
  assert.deepEqual(resultLines(result), []);
  assert.match(result.output, /^scenarios: estimated cost \$12\.00$/m);
});

test('the ceiling is for all cases together', (t) => {
  const result = run(t, two, { plan: { costPerRun: 1.5 } });
  assert.deepEqual(result.calls.map(({ values }) => Number(values['--max-cost-usd']).toFixed(2)), ['10.00', '1.00']);
  assertStopped(result, /^scenarios: find-shells\/miss: stopped at the ceiling of \$10\.00/m, 2);
  assert.equal(resultLines(result).length, 2);
});

test('a case is not started once the ceiling is reached', (t) => {
  const result = run(t, two, { plan: { costPerRun: 1.7 } });
  assertStopped(result, /^scenarios: find-shells\/miss: stopped at the ceiling of \$10\.00/m);
});

test('the caller may raise the ceiling', (t) => {
  const result = run(t, two, { plan: { costPerRun: 4 }, args: ['find-shells', '--max-cost', '40'] });
  assert.equal(result.status, 0);
  assert.equal(resultLines(result).length, 3);
  assert.match(result.output, /^scenarios: estimated cost \$36\.00$/m);
});

test('a ceiling that is not an amount is refused', (t) => {
  for (const amount of ['ten', '0', '-1', 'Infinity', '', undefined]) {
    const args = ['find-shells', '--max-cost', amount].filter((word) => word !== undefined);
    assertRefused(run(t, guide, { args }), '--max-cost needs an amount in dollars, such as 20');
  }
});

test('a run with the Kit that does not pass is reported, and gives exit 1', (t) => {
  const result = run(t, guide, { plan: { passes: { with: 2, without: 1 } } });
  assert.deepEqual(resultLines(result).map((line) => line.split(';')[0]), [
    'find-shells/hit, with the Kit: 2 of 3 passed, skill picked in 3',
    'find-shells/hit, without the Kit: 1 of 3 passed',
  ]);
  assert.match(result.output, /^ {2}with the Kit, run 3: reply: judge votes: FAIL$/m);
  assert.equal(result.status, 1);
});

test('in two arms, a skill that was not picked does not pass', (t) => {
  const result = run(t, guide, { plan: { picked: 1 } });
  assert.match(resultLines(result)[0], /with the Kit: 1 of 3 passed, skill picked in 1;/);
  assert.equal(result.status, 1);
});

test('runs without the Kit do not change the exit status', (t) => {
  assert.equal(run(t, guide, { plan: { passes: { without: 2 } } }).status, 0);
});

test('a run that ended in an error is no result', (t) => {
  const result = run(t, guide, { plan: { errors: { without: 1 }, passes: { without: 3 } } });
  assert.match(resultLines(result)[1], /^find-shells\/hit, without the Kit: 2 of 3 passed, 1 ended in an error;/);
  assert.match(result.output, /^ {2}without the Kit, run 1: API error$/m);
  assert.match(result.output, /^scenarios: some runs were not completed, so these are not results$/m);
  assert.equal(result.status, 2);
});

test('runs that are missing, stopped or unjudged are no result', (t) => {
  for (const plan of [{ missing: { without: 1 } }, { missing: { with: 3 } }, { aborted: true }, { skipped: true }]) {
    const result = run(t, guide, { plan });
    assert.match(result.output, /^scenarios: some runs were not completed, so these are not results$/m);
    assert.equal(result.status, 2);
  }
});

const neighbors = {
  ...guide,
  ...skill('polish-shells'),
  ...scenario('polish-shells/hit'),
  ...scenario('polish-shells/other'),
};

test("chosen cases of other skills are run too, in one arm", (t) => {
  const result = run(t, neighbors, { args: ['find-shells', '--also', 'polish-shells/hit'] });
  assert.deepEqual(result.calls.map(({ values }) => [values['--eval-dir'], values['--case'], values['--ablation']]), [
    ['scenarios/find-shells', 'hit', 'with-without'],
    ['scenarios/polish-shells', 'hit', 'none'],
  ]);
  assert.match(resultLines(result)[2], /^polish-shells\/hit, with the Kit: 3 of 3 passed, skill picked in 3;/);
});

test('several cases of other skills may be chosen', (t) => {
  const args = ['find-shells', '--also', 'polish-shells/hit', '--also', 'polish-shells/other'];
  assert.equal(run(t, neighbors, { args }).calls.length, 3);
});

test('a chosen case must exist, and may not ask for Bash', (t) => {
  const also = (place) => ({ args: ['find-shells', '--also', place] });
  assertRefused(run(t, neighbors, also('polish-shells/none')), 'scenarios/polish-shells/none does not exist');
  assertRefused(run(t, neighbors, also('sort-shells/hit')), 'skills/sort-shells/SKILL.md does not exist');
  for (const place of ['polish-shells', 'polish-shells/', '../polish-shells/hit', 'find-shells/hit/..']) {
    assertRefused(run(t, neighbors, also(place)), '--also needs a case, such as another-skill/its-case');
  }
  assertRefused(run(t, neighbors, also('find-shells/hit')), 'find-shells/hit is run already');
  assertRefused(
    run(t, { ...neighbors, ...scenario('polish-shells/hit', { tools: '[Bash]' }) }, also('polish-shells/hit')),
    'scenarios/polish-shells/hit/prompt.md: asks for Bash, which no Scenario gets',
  );
});

test('a skill needs its text and a case', (t) => {
  assertRefused(run(t, scenario('find-shells/hit')), 'the repo has no skills folder');
  assertRefused(run(t, skill('find-shells')), 'the repo has no scenarios folder');
  assertRefused(run(t, { ...skill('other'), ...scenario('find-shells/hit') }), 'skills/find-shells/SKILL.md does not exist');
  assertRefused(run(t, { ...skill('find-shells'), ...scenario('other/hit') }), 'scenarios/find-shells does not exist');
  assertRefused(run(t, { ...skill('find-shells'), 'scenarios/find-shells/README.md': 'x\n' }), 'scenarios/find-shells has no cases');
});

test('a case needs a prompt, a grader and its own name', (t) => {
  const without = (...ends) => Object.fromEntries(Object.entries(guide).filter(([file]) => !ends.some((end) => file.endsWith(end))));
  assertRefused(run(t, without('prompt.md')), 'scenarios/find-shells/hit/prompt.md does not exist');
  assertRefused(run(t, without('fired.md', 'reply.md')), 'scenarios/find-shells/hit/graders does not exist');
  assertRefused(
    run(t, { ...guide, 'scenarios/find-shells/hit/case.yaml': 'schema_version: "1.1"\nname: other\n' }),
    'scenarios/find-shells/hit/case.yaml: name is "other", but the folder is "hit"',
  );
  assertRefused(
    run(t, { ...guide, 'scenarios/find-shells/hit/prompt.md': '---\nname: other\n---\nGo.\n' }),
    'scenarios/find-shells/hit/prompt.md: name is "other", but the folder is "hit"',
  );
  assertRefused(
    run(t, { ...guide, 'scenarios/find-shells/hit/graders/fired.md': "---\ntype: tool_used\ntool: Skill\ninput_match: '('\n---\n" }),
    'scenarios/find-shells/hit/graders/fired.md: input_match is not a pattern',
  );
  assert.equal(run(t, without('case.yaml')).status, 0);
});

test('a link that leads nowhere is refused', (t) => {
  const change = (repo) => fs.symlinkSync('nowhere.md', path.join(repo, 'skills/find-shells/gone.md'));
  const result = run(t, guide, { change });
  assert.match(result.output, /^scenarios: ENOENT: .*skills\/find-shells\/gone\.md'$/m);
  assert.equal(result.status, 2);
});

test('changes that are not committed are told', (t) => {
  const change = (repo) => fs.appendFileSync(path.join(repo, 'skills/find-shells/SKILL.md'), 'More.\n');
  assert.match(resultLines(run(t, guide, { change }))[0], /commit [0-9a-f]{7} with uncommitted changes$/);
  const beside = (repo) => fs.writeFileSync(path.join(repo, 'notes.md'), 'x\n');
  assert.match(resultLines(run(t, guide, { change: beside }))[0], /commit [0-9a-f]{7}$/);
});

test('a repo without a commit is refused', (t) => {
  assertRefused(run(t, guide, { commit: false }), 'the repo has no commit to report');
});

test('arguments it does not know are refused', (t) => {
  const usage = /^scenarios: usage: scripts\/scenarios <skill> /m;
  for (const args of [[], ['--also', 'polish-shells/hit'], ['find-shells', 'polish-shells'], ['find-shells', '--runs', '1'], ['../skills'], ['find-shells', '--model'], ['find-shells', '--model', '--also']]) {
    const result = run(t, guide, { args });
    assert.match(result.output, usage);
    assert.equal(result.status, 2);
    assert.equal(result.calls.length, 0);
  }
});

test('a report notes the plugin prefix and the missing skills', (t) => {
  assert.match(run(t, guide).stdout, /^Skills appear as kit:<name> in a run, and the user's other personal skills are absent\.$/m);
});

test('the help tells the options and the known limits', (t) => {
  for (const option of ['--help', '-h']) {
    const { status, stdout, calls } = run(t, guide, { args: [option] });
    assert.equal(status, 0);
    assert.equal(calls.length, 0);
    for (const words of ['--also', '--model', '--max-cost', 'Bash', 'kit:<name>', 'first question', 'AskUserQuestion']) {
      assert.equal(stdout.includes(words), true, words);
    }
  }
});

test('the full results are kept, and their place told', (t) => {
  const result = run(t, guide);
  const [, folder] = /^scenarios: replies and judges' votes are in (.*)$/m.exec(result.output);
  assert.equal(fs.existsSync(path.join(folder, 'find-shells/hit/aggregate-result.json')), true);
});

function assertRefused(result, message) {
  assert.equal(result.output.trimEnd().split('\n').at(-1), `scenarios: ${message}`);
  assert.equal(result.status, 2);
  assert.equal(result.calls.length, 0);
}
