'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { test } = require('node:test');
const { git, makeFolder, makeRepo, runFile, runScript } = require('./fixture.js');

const source = (name, label = 'Own') =>
  `## ${name}\n\n- **Label**: ${label}\n- **From**: none\n- **Took**: nothing\n- **Differs**: it is invented\n- **Left out**: nothing\n\n`;

const page = (name, { before = 'You need one.', during, after, more } = {}) =>
  [
    `# ${name}`,
    'You get one.',
    `## Before\n\n${before}`,
    during && `## During\n\n${during}`,
    after && `## After\n\n${after}`,
    '## Judge it by\n\n1. It is there.',
    more,
  ]
    .filter(Boolean)
    .join('\n\n') + '\n';

const commandPage = (name) => page(name, { during: 'It asks.', after: 'It is saved.' });

// A guide that calls a guide, and a command that names one not built yet.
const passing = {
  'README.md': '# Kit\n\n- [a-guide](pages/a-guide.md)\n',
  'SOURCES.md': `# Sources\n\nHow to read this.\n\n${source('a-guide')}${source('b-guide', 'Combined')}${source('scope', 'Adapted')}## Notices\n\nMIT\n`,
  'pages/a-guide.md': page('a-guide', { during: 'It asks.\n\nCalls: [b-guide](b-guide.md)' }),
  'pages/b-guide.md': page('b-guide'),
  'pages/scope.md': page('scope', {
    during: 'It asks.\n\nCalls: [a-guide](a-guide.md), [b-guide](b-guide.md)',
    after: 'A file.\n\nNext: `/spec`',
  }),
  'skills/a-guide/SKILL.md':
    '---\nname: a-guide\ndescription: Guides. Use when guiding.\n---\n\n# A guide\n\nSee [more](more.md). Call `Skill(b-guide)`.\n',
  'skills/a-guide/more.md': '# More\n\nBack to [the guide](SKILL.md).\n',
  'skills/b-guide/SKILL.md': '---\nname: b-guide\ndescription: Guides too.\n---\n\n# B guide\n',
  'skills/scope/SKILL.md':
    '---\nname: scope\ndescription: Scopes a change.\ndisable-model-invocation: true\n---\n\n# Scope\n\nCall `Skill(a-guide)`, then `Skill(b-guide)`. Tell the user to type `/spec`.\n',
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

// The passing fixture with some files changed, or removed when undefined.
function changed(changes) {
  return Object.fromEntries(
    Object.entries({ ...passing, ...changes }).filter(([, text]) => text !== undefined),
  );
}

// Such a fixture must give exactly this one fault.
function assertOneFault(t, changes, fault) {
  const run = runScript('check', makeRepo(t, changed(changes)));
  assert.equal(run.output, `${fault}\ncheck: 1 fault\n`);
  assert.equal(run.status, 1);
}

function assertPasses(t, changes) {
  const run = runScript('check', makeRepo(t, changed(changes)));
  assert.equal(run.output, 'check: no faults\n');
  assert.equal(run.status, 0);
}

const guide = 'skills/a-guide/SKILL.md';
const body = '\n# A guide\n\nCall `Skill(b-guide)`.\n';
const withFrontmatter = (...lines) => `---\n${lines.join('\n')}\n---\n${body}`;

// What a skill added to the passing fixture needs beside its SKILL.md.
const beside = (...names) => ({
  'SOURCES.md': passing['SOURCES.md'] + names.map((name) => source(name)).join(''),
  ...Object.fromEntries(names.map((name) => [`pages/${name}.md`, commandPage(name)])),
});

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
  assertOneFault(t, { [guide]: body }, `${guide}:1: frontmatter must start with --- on line 1`);
});

test('rule 1: frontmatter never closed', (t) => {
  assertOneFault(t, { [guide]: `---\nname: a-guide\n${body}` }, `${guide}:1: frontmatter is not closed with ---`);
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
  const folder = makeRepo(t, { ...passing, ...beside('new') });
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
    { ...beside('deliver'), 'skills/deliver/SKILL.md': '---\nname: deliver\ndescription: Delivers.\n---\n' },
    'skills/deliver/SKILL.md: a command must set "disable-model-invocation: true"',
  );
});

for (const value of ['false', '"true"', 'yes', '']) {
  test(`rule 2: a command that sets disable-model-invocation to ${value || 'nothing'}`, (t) => {
    assertOneFault(
      t,
      { 'skills/scope/SKILL.md': passing['skills/scope/SKILL.md'].replace('invocation: true', `invocation: ${value}`) },
      'skills/scope/SKILL.md: a command must set "disable-model-invocation: true"',
    );
  });
}

for (const value of ['true', 'false']) {
  test(`rule 2: a guide that sets disable-model-invocation to ${value}`, (t) => {
    assertOneFault(
      t,
      { [guide]: withFrontmatter('name: a-guide', `disable-model-invocation: ${value}`) },
      `${guide}: only a command (scope, spec, survey, tickets, build, deliver, sort, debrief, relay, upkeep, ask, assemble, setup) may set disable-model-invocation`,
    );
  });
}

for (const name of ['sort', 'debrief', 'relay', 'upkeep', 'ask', 'assemble', 'setup']) {
  test(`rule 2: the command ${name} that does not disable model invocation`, (t) => {
    assertOneFault(
      t,
      { ...beside(name), [`skills/${name}/SKILL.md`]: `---\nname: ${name}\ndescription: Does it.\n---\n` },
      `skills/${name}/SKILL.md: a command must set "disable-model-invocation: true"`,
    );
  });
}

test('rule 2 allows all thirteen commands', (t) => {
  const others = ['spec', 'survey', 'tickets', 'build', 'deliver', 'sort', 'debrief', 'relay', 'upkeep', 'ask', 'assemble', 'setup'];
  const skills = others.map((name) => [
    `skills/${name}/SKILL.md`,
    `---\nname: ${name}\ndisable-model-invocation: true\n---\n`,
  ]);
  assertPasses(t, { ...beside(...others), ...Object.fromEntries(skills) });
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
    makeRepo(t, { ...passing, [guide]: body, 'README.md': '[a](gone.md)\n', 'CLAUDE.md': 'private\n' }),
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

test('rule 5: a skill without a Page', (t) => {
  assertOneFault(
    t,
    { 'SOURCES.md': passing['SOURCES.md'] + source('c-guide'), 'skills/c-guide/SKILL.md': '---\nname: c-guide\n---\n' },
    'skills/c-guide/SKILL.md: has no Page, pages/c-guide.md',
  );
});

test('rule 5: a Page without a skill', (t) => {
  assertOneFault(t, { 'pages/gone.md': '# anything\n' }, 'pages/gone.md: has no skill, skills/gone/SKILL.md');
});

const sourceless = (change) => ({ 'SOURCES.md': change(passing['SOURCES.md']) });

test('rule 6: a skill without a SOURCES.md entry', (t) => {
  assertOneFault(
    t,
    sourceless((text) => text.replace(source('a-guide'), '')),
    'SOURCES.md: no entry for "a-guide"',
  );
});

test('rule 6: no SOURCES.md', (t) => {
  const names = ['a-guide', 'b-guide', 'scope'];
  const run = runScript('check', makeRepo(t, changed({ 'SOURCES.md': undefined })));
  assert.equal(run.output, `${names.map((name) => `SOURCES.md: no entry for "${name}"\n`).join('')}check: 3 faults\n`);
  assert.equal(run.status, 1);
});

test('rule 6: an entry inside a code block does not count', (t) => {
  assertOneFault(
    t,
    sourceless((text) => text.replace(source('a-guide'), `\`\`\`\n${source('a-guide')}\`\`\`\n\n`)),
    'SOURCES.md: no entry for "a-guide"',
  );
});

for (const field of ['Label', 'From', 'Took', 'Differs', 'Left out']) {
  const line = new RegExp(`- \\*\\*${field}\\*\\*: .*\n`);
  test(`rule 6: an entry without ${field}`, (t) => {
    assertOneFault(
      t,
      sourceless((text) => text.replace(line, '')),
      `SOURCES.md:5: entry "a-guide" has no ${field}`,
    );
  });
  test(`rule 6: an entry with nothing under ${field}`, (t) => {
    assertOneFault(
      t,
      sourceless((text) => text.replace(line, `- **${field}**:\n`)),
      `SOURCES.md:5: entry "a-guide" has no ${field}`,
    );
  });
}

test('rule 6: a label the Kit does not have', (t) => {
  assertOneFault(
    t,
    sourceless((text) => text.replace('Own', 'Copied')),
    'SOURCES.md:5: entry "a-guide" has Label "Copied", not one of: Own, Combined, Adapted',
  );
});

test('rule 6 allows a name in code, a list under a field and other fields', (t) => {
  assertPasses(
    t,
    sourceless((text) =>
      text
        .replace('## a-guide', '### `a-guide`')
        .replace('- **Took**: nothing\n', '- **Took**:\n  - one idea\n\n  - another\n- **Quotes**: none\n'),
    ),
  );
});

// Changes one Page of the passing fixture. a-guide's During is on line 9 and
// b-guide, which calls nothing, has only Before (5) and Judge it by (9).
const editPage = (name, change) => ({ [`pages/${name}.md`]: change(passing[`pages/${name}.md`]) });
const addToPage = (name, text) => editPage(name, (old) => `${old}\n${text}\n`);

for (const [what, change, fault] of [
  ['a title that is not the name', (text) => text.replace('# b-guide', '# B guide'), ':1: must start with "# b-guide"'],
  ['no title', (text) => text.replace('# b-guide\n\n', ''), ':1: must start with "# b-guide"'],
  ['no opening line', (text) => text.replace('You get one.\n\n', ''), ':1: needs one opening line under the title'],
  ['two opening paragraphs', (text) => text.replace('one.\n\n', 'one.\n\nAnd more.\n\n'), ':1: needs one opening line under the title'],
  ['a list for an opening line', (text) => text.replace('You get', '- You get'), ':1: needs one opening line under the title'],
  ['an unknown heading', (text) => `${text}\n## Common questions\n\nOne.\n`, ':13: unknown heading "Common questions"'],
  ['a heading below a known one', (text) => `${text}\n### Judge it by\n\nOne.\n`, ':13: unknown heading "Judge it by"'],
  ['a second title', (text) => `${text}\n# b-guide\n\nOne.\n`, ':13: unknown heading "b-guide"'],
  ['a heading in other words', (text) => `${text}\n## seen in use\n\nOne.\n`, ':13: unknown heading "seen in use"'],
  ['a repeated heading', (text) => `${text}\n## Before\n\nOne.\n`, ':13: "Before" is repeated'],
  ['headings out of order', (text) => `${text}\n## After\n\nOne.\n`, ':13: "After" is out of order'],
  ['Seen in use with no entry', (text) => `${text}\n## Seen in use\n`, ':13: "Seen in use" is empty'],
  ['a heading over only a comment', (text) => text.replace('1. It is there.', '<!-- soon -->'), ':9: "Judge it by" is empty'],
  ['no Before', (text) => text.replace('## Before\n\nYou need one.\n\n', ''), ': no "Before" heading'],
  ['no Judge it by', (text) => text.replace('## Judge it by\n\n1. It is there.\n', ''), ': no "Judge it by" heading'],
]) {
  test(`rule 7: ${what}`, (t) => {
    assertOneFault(t, editPage('b-guide', change), `pages/b-guide.md${fault}`);
  });
}

for (const heading of ['During', 'After']) {
  test(`rule 7: a command's Page without ${heading}`, (t) => {
    const section = new RegExp(`## ${heading}\n[^#]*`);
    assertOneFault(
      t,
      editPage('scope', (text) => text.replace(section, '')),
      `pages/scope.md: no "${heading}" heading`,
    );
  });
}

test('rule 7 allows all five headings, with headings quoted in code', (t) => {
  assertPasses(t, {
    'pages/b-guide.md': page('b-guide', {
      during: 'It asks.\n\n```\n## Anything\n```',
      after: 'Saved.',
      more: '## Seen in use\n\n- One thing.',
    }),
  });
});

const aGuidePage = (parts) => ({ 'pages/a-guide.md': page('a-guide', { during: 'Calls: [b-guide](b-guide.md)', ...parts }) });

for (const [what, before] of [
  ['a list', '- You need one.'],
  ['a numbered list', '1. You need one.'],
  ['a table', '| When | What |\n|---|---|'],
  ['a quote', '> You need one.'],
]) {
  test(`rule 8: Before opens with ${what}`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ before: `${before}\n\nYou need one.` }),
      'pages/a-guide.md:7: Before must open with the situation, as a paragraph',
    );
  });
}

for (const [what, during] of [
  ['a During that has no Calls: line', 'It asks.'],
  ['no During', undefined],
  ['Calls: in the middle of a line', 'It asks. Calls: [b-guide](b-guide.md)'],
  ['Calls: in a code block', '```\nCalls: [b-guide](b-guide.md)\n```\n\nIt asks.'],
]) {
  test(`rule 8: a skill that calls another, and ${what}`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ during }),
      'pages/a-guide.md: During has no "Calls:" line, though skills/a-guide/SKILL.md calls "b-guide"',
    );
  });
}

for (const line of [
  'Calls:',
  'Calls: none',
  'Calls: b-guide',
  'Calls: `b-guide`',
  'Calls: [b-guide](b-guide.md) when asked',
  'Calls: see [b-guide](b-guide.md)',
]) {
  test(`rule 8: "${line}" is not a line of links`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ during: line }),
      'pages/a-guide.md:11: "Calls:" must be only links, such as "Calls: [a](a.md), [b](b.md)"',
    );
  });
}

test('rule 8: Calls: outside During', (t) => {
  assertOneFault(
    t,
    aGuidePage({ during: 'It asks.', after: 'Saved.\n\nCalls: [b-guide](b-guide.md)' }),
    'pages/a-guide.md:17: "Calls:" belongs in During',
  );
});

test('rule 8: Calls: written twice', (t) => {
  const line = 'Calls: [b-guide](b-guide.md)';
  assertOneFault(t, aGuidePage({ during: `${line}\n\n${line}` }), 'pages/a-guide.md:13: "Calls:" is repeated');
});

test('rule 8: a command named in After, and no Next: line', (t) => {
  assertOneFault(
    t,
    aGuidePage({ after: 'Saved. Type `/scope`.' }),
    'pages/a-guide.md: After names "/scope", but has no "Next:" line',
  );
});

test('rule 8: Next: outside After', (t) => {
  assertOneFault(
    t,
    aGuidePage({ during: 'Calls: [b-guide](b-guide.md)\n\nNext: `/scope`' }),
    'pages/a-guide.md:13: "Next:" belongs in After',
  );
});

test('rule 8: Next: that says nothing', (t) => {
  assertOneFault(t, aGuidePage({ after: 'Saved.\n\nNext:' }), 'pages/a-guide.md:17: "Next:" is empty');
});

test('rule 8: Next: written twice', (t) => {
  assertOneFault(
    t,
    aGuidePage({ after: 'Next: `/scope`\n\nNext: `/scope`' }),
    'pages/a-guide.md:17: "Next:" is repeated',
  );
});

test("rule 8: a guide's Next: naming a command not built yet", (t) => {
  assertOneFault(
    t,
    aGuidePage({ after: 'Next: `/spec`' }),
    'pages/a-guide.md:15: "Next:" names "/spec", which does not exist',
  );
});

test("rule 8: a command's Next: naming something that is not a skill", (t) => {
  assertOneFault(
    t,
    editPage('scope', (text) => text.replace('/spec', '/specs')),
    'pages/scope.md:19: "Next:" names "/specs", which does not exist',
  );
});

for (const line of ['Called by: [scope](scope.md)', '**Called by** [scope](scope.md)', '- Called by scope']) {
  test(`rule 8: "${line}" is written`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ during: `${line}\n\nCalls: [b-guide](b-guide.md)` }),
      'pages/a-guide.md:11: Called by is worked out, never written',
    );
  });
}

test('rule 8 allows a Next: in words, a built command, and commands named before After', (t) => {
  assertPasses(t, {
    ...aGuidePage({ before: 'You need one. Otherwise `/scope` or `/spec`.', after: 'Next: [scope](scope.md)' }),
    'pages/b-guide.md': page('b-guide', { after: 'Run `/context` if unsure.\n\nNext: fix it, or nothing.' }),
    ...editPage('scope', (text) => text.replace('`/spec`', '`/a-guide`, then `/spec`')),
  });
});

test('rule 9: Calls: names a skill that does not exist', (t) => {
  assertOneFault(
    t,
    aGuidePage({ during: 'Calls: [b-guide](b-guide.md), [gone](b-guide.md)' }),
    'pages/a-guide.md:11: "Calls:" names "gone", which does not exist',
  );
});

test('rule 9: Calls: names a skill that SKILL.md does not call', (t) => {
  assertOneFault(
    t,
    { [guide]: passing[guide].replace(' Call `Skill(b-guide)`.', ' Like b-guide.') },
    'pages/a-guide.md:13: "Calls:" names "b-guide", which skills/a-guide/SKILL.md does not call',
  );
});

test('rule 9: Calls: leaves out a skill that SKILL.md calls', (t) => {
  assertOneFault(
    t,
    editPage('scope', (text) => text.replace(', [b-guide](b-guide.md)', '')),
    'pages/scope.md:13: "Calls:" leaves out "b-guide", which skills/scope/SKILL.md calls',
  );
});

test("rule 9: Calls: links a skill to another skill's Page", (t) => {
  assertOneFault(
    t,
    aGuidePage({ during: 'Calls: [b-guide](scope.md)' }),
    'pages/a-guide.md:11: "Calls:" links "b-guide" to "scope.md", not "b-guide.md"',
  );
});

for (const [what, call, named] of [
  ['that does not exist', 'Skill(gone)', 'gone'],
  ['with words after its name', 'Skill(b-guide now)', 'b-guide now'],
  ['of no name', 'Skill()', ''],
]) {
  test(`rule 10: a guide calls a skill ${what}`, (t) => {
    assertOneFault(
      t,
      { [guide]: `${passing[guide]}\nThen \`${call}\`.\n` },
      `${guide}:10: calls "${named}", which does not exist`,
    );
  });
}

test('rule 10: a guide calls a skill that does not exist, and no other', (t) => {
  assertOneFault(
    t,
    { [guide]: passing[guide].replace('b-guide', 'gone'), ...aGuidePage({ during: undefined }) },
    `${guide}:8: calls "gone", which does not exist`,
  );
});

for (const name of ['scope', 'spec']) {
  test(`rule 10: a guide calls the command ${name}`, (t) => {
    assertOneFault(
      t,
      { [guide]: `${passing[guide]}\nThen \`Skill(${name})\`.\n` },
      `${guide}:10: calls "${name}", a command, which only the user can start`,
    );
  });
}

test('rule 10 allows a permission in frontmatter, and a call made twice', (t) => {
  assertPasses(t, {
    [guide]: withFrontmatter('name: a-guide', 'allowed-tools: Skill(anything)') + body,
  });
});

for (const [what, link] of [
  ['its Page', '[page](../../pages/a-guide.md)'],
  ['a heading in its Page', '[page](../../pages/a-guide.md#before)'],
  ['its Page from the root', '[page](/pages/a-guide.md)'],
  ['its Page by its address on GitHub', '[page](https://github.com/jeio-dev/kaylodevkit/blob/main/pages/a-guide.md)'],
]) {
  test(`rule 11: SKILL.md links to ${what}`, (t) => {
    assertOneFault(t, { [guide]: `${passing[guide]}\n${link}\n` }, `${guide}:10: links to its Page`);
  });
}

test('rule 11 allows naming its Page without a link', (t) => {
  assertPasses(t, { [guide]: `${passing[guide]}\nNever read \`pages/a-guide.md\`.\n` });
});

test('rule 5: a Page in a folder of its own', (t) => {
  assertOneFault(t, { 'pages/sub/b-guide.md': '# b-guide\n' }, 'pages/sub/b-guide.md: has no skill, skills/sub/b-guide/SKILL.md');
});

test('rule 5: a Page whose name ends in capitals', (t) => {
  assertOneFault(t, { 'pages/gone.MD': '# gone\n' }, 'pages/gone.MD: has no skill, skills/gone/SKILL.md');
});

test('rule 6: two entries for a skill', (t) => {
  assertOneFault(
    t,
    sourceless((text) => text + source('a-guide')),
    'SOURCES.md:32: entry "a-guide" is repeated',
  );
});

for (const [what, text] of [
  ['an underlined heading', 'Common questions\n---'],
  ['a title underlined', 'Common questions\n==='],
]) {
  test(`rule 7: ${what}`, (t) => {
    assertOneFault(
      t,
      editPage('b-guide', (old) => `${old}\n${text}\n\nOne.\n`),
      'pages/b-guide.md:13: unknown heading "Common questions"',
    );
  });
}

for (const [what, opening] of [
  ['HTML', '<br>'],
  ['two lines', 'You get one.\nAnd another.'],
  ['a code block', '```\ncode\n```'],
]) {
  test(`rule 7: ${what} for an opening line`, (t) => {
    assertOneFault(
      t,
      editPage('b-guide', (old) => old.replace('You get one.', opening)),
      'pages/b-guide.md:1: needs one opening line under the title',
    );
  });
}

for (const [what, before] of [
  ['a rule', '***'],
  ['HTML', '<table></table>'],
  ['a table without outer pipes', 'You | need\n--- | ---'],
  ['a code block', '```\ncode\n```'],
]) {
  test(`rule 8: Before opens with ${what}`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ before: `${before}\n\nYou need one.` }),
      'pages/a-guide.md:7: Before must open with the situation, as a paragraph',
    );
  });
}

for (const [what, text] of [
  ['with words after it', 'Then type `/scope 14`.'],
  ['without code marks', 'Then type /scope.'],
  ['as a link', 'Then type [scope](scope.md).'],
]) {
  test(`rule 8: a command named in After ${what}, and no Next: line`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ after: text }),
      'pages/a-guide.md: After names "/scope", but has no "Next:" line',
    );
  });
}

for (const named of ['`/gone 14`', '/gone']) {
  test(`rule 8: Next: ${named}`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ after: `Next: ${named}` }),
      'pages/a-guide.md:15: "Next:" names "/gone", which does not exist',
    );
  });
}

for (const line of ['Used; called by: scope', '| Called by | scope |', '**Called by:** scope', 'Called by [scope](scope.md)']) {
  test(`rule 8: "${line}" is written`, (t) => {
    assertOneFault(
      t,
      aGuidePage({ during: `${line}\n\nCalls: [b-guide](b-guide.md)` }),
      'pages/a-guide.md:11: Called by is worked out, never written',
    );
  });
}

test('rule 8 allows "called by" in a sentence, paths, and a command named on its own Page', (t) => {
  assertPasses(t, {
    ...aGuidePage({ before: 'You need one.\n\nCalled by accident, it stops.', after: 'Saved in docs/spec and /spec/x.' }),
    ...editPage('scope', (text) => text.replace('Next: `/spec`', 'You can type `/scope` again.')),
  });
});

test('rule 9: a call in a comment is not a call', (t) => {
  assertOneFault(
    t,
    { [guide]: passing[guide].replace('`Skill(b-guide)`', '<!-- Skill(b-guide) -->') },
    'pages/a-guide.md:13: "Calls:" names "b-guide", which skills/a-guide/SKILL.md does not call',
  );
});

test('rule 10 allows an example call in a code block', (t) => {
  assertPasses(t, { [guide]: `${passing[guide]}\n\`\`\`\nSkill(name)\n\`\`\`\n` });
});

test('rule 10: a guide names a command not built yet', (t) => {
  assertOneFault(
    t,
    { [guide]: `${passing[guide]}\nThen \`/spec 14\`.\n` },
    `${guide}:10: names "/spec", which is not built yet; only a command may`,
  );
});

test('rule 10 allows a guide to name a built command and what is not the Kit\'s', (t) => {
  assertPasses(t, { [guide]: `${passing[guide]}\nThen \`/scope\`, or \`/context\`. See /tmp/spec.\n` });
});

for (const link of [
  '<https://github.com/x/y/blob/main/pages/a-guide.md>',
  'https://github.com/x/y/blob/main/pages/a-guide.md',
  '[page](../../pages/./a-guide.md)',
  '[page](../../pages//a-guide.md)',
]) {
  test(`rule 11: SKILL.md links to its Page by ${link}`, (t) => {
    assertOneFault(t, { [guide]: `${passing[guide]}\n${link}\n` }, `${guide}:10: links to its Page`);
  });
}
