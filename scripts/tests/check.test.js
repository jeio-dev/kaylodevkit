'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { test } = require('node:test');
const { git, makeFolder, makeRepo, runFile, runScript } = require('./fixture.js');

const passing = {
  'README.md': '# Kit\n\n- [a-guide](skills/a-guide/SKILL.md)\n',
  'skills/a-guide/SKILL.md':
    '---\nname: a-guide\ndescription: Guides. Use when guiding.\n---\n\n# A guide\n\nSee [more](more.md).\n',
  'skills/a-guide/more.md': '# More\n\nBack to [the guide](SKILL.md).\n',
  'skills/scope/SKILL.md':
    '---\nname: scope\ndescription: Scopes a change.\ndisable-model-invocation: true\n---\n\n# Scope\n',
};

test('the passing fixture passes', (t) => {
  const run = runScript('check', makeRepo(t, passing));
  assert.equal(run.output, 'check: no faults\n');
  assert.equal(run.status, 0);
});

test('a repo with no skills passes', (t) => {
  const run = runScript('check', makeRepo(t, { LICENSE: 'MIT\n' }));
  assert.equal(run.status, 0, run.output);
});

test('the repo the script is in is checked by default, wherever it is run', (t) => {
  const script = fs.readFileSync(path.join(__dirname, '../check'), 'utf8');
  const folder = makeRepo(t, { 'scripts/check': script, 'README.md': '[a](gone.md)\n' });
  const run = runFile(path.join(folder, 'scripts/check'));
  assert.equal(run.output, 'README.md:1: link to "gone.md" does not resolve\ncheck: 1 fault\n');
  assert.equal(run.status, 1);
});

test('a folder that does not exist is refused', () => {
  const run = runScript('check', '/no/such/folder');
  assert.equal(run.status, 2);
  assert.match(run.output, /\/no\/such\/folder/);
});

test('a folder outside Git is refused', (t) => {
  const run = runScript('check', makeFolder(t, passing));
  assert.equal(run.status, 2);
  assert.match(run.output, /not in a Git repo/);
});

test('an unknown option is refused', () => {
  const run = runScript('check', '--fix');
  assert.equal(run.status, 2);
  assert.match(run.output, /usage/);
});

// The passing fixture with some files changed, or removed when undefined, must
// give exactly this one fault.
function assertOneFault(t, changes, fault) {
  const files = Object.fromEntries(
    Object.entries({ ...passing, ...changes }).filter(([, text]) => text !== undefined),
  );
  const run = runScript('check', makeRepo(t, files));
  assert.equal(run.output, `${fault}\ncheck: 1 fault\n`);
  assert.equal(run.status, 1);
}

function assertPasses(t, changes) {
  const run = runScript('check', makeRepo(t, { ...passing, ...changes }));
  assert.equal(run.output, 'check: no faults\n');
  assert.equal(run.status, 0);
}

const guide = 'skills/a-guide/SKILL.md';
const withFrontmatter = (...lines) => `---\n${lines.join('\n')}\n---\n\n# A guide\n`;

test('rule 1: name differs from the folder', (t) => {
  assertOneFault(
    t,
    { [guide]: withFrontmatter('name: other', 'description: Guides.') },
    `${guide}: name is "other", but the folder is "a-guide"`,
  );
});

test('rule 1: no name', (t) => {
  assertOneFault(
    t,
    { [guide]: withFrontmatter('description: Guides.') },
    `${guide}: frontmatter has no name`,
  );
});

test('rule 1: a skill folder without SKILL.md', (t) => {
  assertOneFault(
    t,
    { 'skills/empty/notes.md': '# Notes\n' },
    'skills/empty/SKILL.md: missing',
  );
});

test('rule 1: no frontmatter', (t) => {
  assertOneFault(t, { [guide]: '# A guide\n' }, `${guide}:1: frontmatter must start with --- on line 1`);
});

test('rule 1: frontmatter never closed', (t) => {
  assertOneFault(t, { [guide]: '---\nname: a-guide\n' }, `${guide}:1: frontmatter is not closed with ---`);
});

for (const [what, number, ...lines] of [
  ['indented less than its first line', 5, 'description: >', '   Guides', '  and more'],
  ['after a blank line indented more than it', 4, 'description: >', '    ', '  Guides'],
]) {
  test(`rule 1: a block line ${what}`, (t) => {
    assertOneFault(
      t,
      { [guide]: withFrontmatter('name: a-guide', ...lines) },
      `${guide}:${number}: block lines must be indented alike`,
    );
  });
}

// Each of these is either invalid YAML or is not read as the text it looks like.
for (const [what, line, fault] of [
  ['a colon in a bare value', 'description: Guides: use it', 'value needs quotes: it contains ": "'],
  ['a bare value cut short by a comment', 'description: Guides #1 thing', 'value needs quotes: it contains " #"'],
  ['a bare value ending in a colon', 'description: Guides:', 'value needs quotes: it ends with ":"'],
  ['a bare value starting with a YAML mark', 'argument-hint: [ticket]', 'value needs quotes: it starts with "["'],
  ['an unclosed quote', 'description: "Guides', 'quoted value is not closed, or has text after it'],
  ['text after a quote', "description: 'Guides' well", 'quoted value is not closed, or has text after it'],
  ['an invalid escape', 'description: "Guides \\q"', 'quoted value has an escape YAML does not know'],
  ['a tab before a key', '\tdescription: Guides', 'use spaces, not tabs'],
  ['a tab in a value', 'description: Guides\t', 'use spaces, not tabs'],
  ['a line that is not a pair', 'description', 'expected "key: value"'],
  ['no space after the colon', 'description:Guides', 'expected "key: value"'],
  ['a continued line', 'description: Guides\n  and more', 'expected "key: value"'],
  ['a repeated key', 'name: a-guide', '"name" is repeated'],
]) {
  test(`rule 1: ${what}`, (t) => {
    const number = line.includes('\n') ? 4 : 3;
    assertOneFault(t, { [guide]: withFrontmatter('name: a-guide', line) }, `${guide}:${number}: ${fault}`);
  });
}

for (const [what, ...lines] of [
  ['a colon inside quotes', 'name: "a-guide"', 'description: "Guides: use \\"it\\" #1"'],
  ['a doubled single quote', "name: 'a-guide'", "description: 'It''s: a guide'"],
  ['a block value', 'name: a-guide', 'description: >-', '  Guides: use it', '', '  #1'],
  ['comments and blank lines', '# a note', 'name: a-guide', '', 'description: C# and a:b'],
  ['an empty value', 'name: a-guide', 'description:'],
]) {
  test(`rule 1 allows ${what}`, (t) => {
    assertPasses(t, { [guide]: withFrontmatter(...lines) });
  });
}

test('rule 1 allows Windows line ends', (t) => {
  assertPasses(t, { [guide]: passing[guide].replaceAll('\n', '\r\n') });
});

test('a skill not yet added to Git is checked', (t) => {
  const folder = makeRepo(t, passing);
  fs.mkdirSync(path.join(folder, 'skills/new'));
  fs.writeFileSync(path.join(folder, 'skills/new/SKILL.md'), '---\nname: old\n---\n');
  const run = runScript('check', folder);
  assert.equal(run.output, 'skills/new/SKILL.md: name is "old", but the folder is "new"\ncheck: 1 fault\n');
});

test('a deleted skill is not checked, even before the deletion is committed', (t) => {
  const folder = makeRepo(t, { ...passing, 'skills/gone/SKILL.md': '# Gone\n' });
  fs.rmSync(path.join(folder, 'skills/gone'), { recursive: true });
  assert.equal(runScript('check', folder).output, 'check: no faults\n');
});

test('rule 2: a command that does not disable model invocation', (t) => {
  assertOneFault(
    t,
    { 'skills/deliver/SKILL.md': '---\nname: deliver\ndescription: Delivers.\n---\n' },
    'skills/deliver/SKILL.md: a command must set "disable-model-invocation: true"',
  );
});

for (const value of ['false', '"true"', 'yes', '']) {
  test(`rule 2: a command that sets disable-model-invocation to ${value || 'nothing'}`, (t) => {
    assertOneFault(
      t,
      { 'skills/scope/SKILL.md': `---\nname: scope\ndisable-model-invocation: ${value}\n---\n` },
      'skills/scope/SKILL.md: a command must set "disable-model-invocation: true"',
    );
  });
}

for (const value of ['true', 'false']) {
  test(`rule 2: a guide that sets disable-model-invocation to ${value}`, (t) => {
    assertOneFault(
      t,
      { [guide]: withFrontmatter('name: a-guide', `disable-model-invocation: ${value}`) },
      `${guide}: only a command (scope, spec, tickets, build, deliver) may set disable-model-invocation`,
    );
  });
}

test('rule 2 allows all five commands', (t) => {
  const commands = ['scope', 'spec', 'tickets', 'build', 'deliver'].map((name) => [
    `skills/${name}/SKILL.md`,
    `---\nname: ${name}\ndisable-model-invocation: true\n---\n`,
  ]);
  assertPasses(t, Object.fromEntries(commands));
});

const readme = (text) => ({ 'README.md': text });

for (const [what, text, target, line = 1] of [
  ['an inline link', 'See [it](gone.md).', 'gone.md'],
  ['a link in a later line', '# Kit\n\nText\n[it](gone.md)', 'gone.md', 4],
  ['an image', '![it](gone.png)', 'gone.png'],
  ['an image inside a link', '[![it](gone.png)](LICENSE)', 'gone.png'],
  ['a link around an image', '[![it](LICENSE)](gone.md)', 'gone.md'],
  ['a link with a title', '[it](gone.md "Title")', 'gone.md'],
  ['a link in angle brackets', '[it](<gone away.md>)', 'gone away.md'],
  ['a link with escapes', '[it](gone%20away.md)', 'gone%20away.md'],
  ['a link with a heading', '[it](gone.md#part)', 'gone.md#part'],
  ['a link with parentheses', '[it](gone_(far).md)', 'gone_(far).md'],
  ['a reference', '[it][ref]\n\n[ref]: gone.md "Title"', 'gone.md', 3],
  ['an HTML link', '<a href="gone.md">it</a>', 'gone.md'],
  ['an HTML image', "<img alt='it' src='gone.png'>", 'gone.png'],
  ['a link out of the folder', '[it](../gone.md)', '../gone.md'],
  ['a link from the root', '[it](/home/someone/gone.md)', '/home/someone/gone.md'],
  ['a link in the wrong case', '[it](license)', 'license'],
  ['a link after code', '`code` [it](gone.md) `code`', 'gone.md'],
  ['a link after a closed fence', '```\ncode\n```\n[it](gone.md)', 'gone.md', 4],
  ['a link after a longer fence', '````\n```\n````\n[it](gone.md)', 'gone.md', 4],
  ['a link between stray backticks', 'A ` here\n\n[it](gone.md)\n\nand ` there', 'gone.md', 3],
]) {
  test(`rule 3: ${what}`, (t) => {
    assertOneFault(t, { LICENSE: 'MIT\n', ...readme(text) }, `README.md:${line}: link to "${target}" does not resolve`);
  });
}

test('rule 3: a link in a skill resolves from its own folder', (t) => {
  assertOneFault(
    t,
    { 'skills/a-guide/more.md': '[readme](README.md)\n' },
    'skills/a-guide/more.md:1: link to "README.md" does not resolve',
  );
});

test('rule 3: a link to a file Git ignores', (t) => {
  const folder = makeRepo(t, { ...passing, '.gitignore': 'private.md\n', ...readme('[it](private.md)\n') });
  fs.writeFileSync(path.join(folder, 'private.md'), '# Private\n');
  assert.equal(
    runScript('check', folder).output,
    'README.md:1: link to "private.md" does not resolve\ncheck: 1 fault\n',
  );
});

for (const [what, text] of [
  ['links elsewhere', '[a](https://example.com/x) [b](mailto:a@example.com) [c](//example.com/x)'],
  ['a heading in the same file', '[a](#part)'],
  ['a file with a heading or query', '[a](skills/a-guide/more.md#more) [b](skills/a-guide/more.md?plain=1)'],
  ['a folder', '[a](skills/a-guide) [b](skills/a-guide/) [c](.) [d](./skills)'],
  ['a file from the root', '[a](/skills/a-guide/more.md)'],
  ['escaped names', '[a](notes%20here.md) [b](<notes here.md>)'],
  ['a reference', '[a][ref]\n\n[ref]: skills/a-guide/more.md'],
  ['code spans', '`[a](gone.md)` and ``[a](gone.md) ` ``'],
  ['fences', '```md\n[a](gone.md)\n```\n\n~~~\n[a](gone.md)\n```\n[b](gone.md)\n~~~'],
  ['fences in lists and quotes', '- item\n\n  ```\n  [a](gone.md)\n  ```\n\n> ```\n> [a](gone.md)\n> ```'],
  ['an unclosed fence', '```\n[a](gone.md)'],
  ['comments', '<!-- [a](gone.md)\n[b](gone.md) -->'],
  ['escaped brackets and footnotes', '\\[a\\](gone.md)\n\n[^1]: gone.md'],
  ['a definition-like sentence', '[Note]: this is a sentence'],
  ['an empty link', '[a]()'],
]) {
  test(`rule 3 allows ${what}`, (t) => {
    assertPasses(t, { 'notes here.md': '# Notes\n', ...readme(`${text}\n`) });
  });
}

test('rule 3 reads only Markdown', (t) => {
  assertPasses(t, { 'notes.txt': '[a](gone.md)\n' });
});

for (const file of [
  'AGENTS.md',
  'CLAUDE.md',
  'GLOSSARY.md',
  'docs/adr/0001.md',
  '.scratch/feature/spec.md',
  '.claude/settings.json',
  'docs',
]) {
  test(`rule 4: ${file} is tracked`, (t) => {
    assertOneFault(t, { [file]: 'private\n' }, `${file}: private path is tracked`);
  });
}

test('rule 4: a private link is tracked', (t) => {
  const folder = makeFolder(t, passing);
  fs.symlinkSync('/no/such/place', path.join(folder, '.scratch'));
  git(folder, 'init', '-q');
  git(folder, 'add', '-A', '-f');
  const run = runScript('check', folder);
  assert.equal(run.output, '.scratch: private path is tracked\ncheck: 1 fault\n');
  assert.equal(run.status, 1);
});

test('rule 4 allows private files that are not tracked', (t) => {
  const folder = makeRepo(t, { ...passing, '.gitignore': '/AGENTS.md\n/docs\n' });
  fs.writeFileSync(path.join(folder, 'AGENTS.md'), '# Private\n');
  fs.mkdirSync(path.join(folder, 'docs'));
  fs.writeFileSync(path.join(folder, 'docs/notes.md'), '[a](gone.md)\n');
  assert.equal(runScript('check', folder).output, 'check: no faults\n');
});

test('rule 4 allows the same names deeper down', (t) => {
  assertPasses(t, { 'scenarios/a-guide/case/AGENTS.md': '# Seed\n', 'docs.md': '# Not docs\n' });
});

test('every fault is reported', (t) => {
  const run = runScript(
    'check',
    makeRepo(t, { ...passing, [guide]: '# A guide\n', 'README.md': '[a](gone.md)\n', 'CLAUDE.md': 'private\n' }),
  );
  assert.equal(
    run.output,
    [
      `${guide}:1: frontmatter must start with --- on line 1`,
      'README.md:1: link to "gone.md" does not resolve',
      'CLAUDE.md: private path is tracked',
      'check: 3 faults\n',
    ].join('\n'),
  );
  assert.equal(run.status, 1);
});
