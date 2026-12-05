'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { test } = require('node:test');
const { makeFolder, runFile, runScript } = require('./fixture.js');

const groups = {
  Loop: 'Commands, in order.',
  'Around the loop': 'Commands beside the loop.',
  'Settle it': 'When it is open.',
  'Find out': 'When a fact is missing.',
  'Shape it': 'When the form is in question.',
  'Make it': 'When the work is done.',
  'Prove it': 'Before saying it works.',
};

const readme = (lines = {}) =>
  `# Kit\n\n**The idea.** See [the sources](SOURCES.md).\n\n` +
  Object.entries(groups)
    .map(([group, blurb]) => `## ${group}\n\n${blurb}\n${(lines[group] ?? []).map((line) => `\n${line}`).join('')}\n`)
    .join('\n') +
  '\n## Install\n\n```\n## not a group\n```\n';

const line = (name, what) => `- [${name}](pages/${name}.md): ${what}`;

const page = (name, { before = 'When a thing needs doing.', during, after } = {}) =>
  [
    `# ${name}`,
    'You get a thing.',
    `## Before\n\n${before}`,
    during && `## During\n\n${during}`,
    after && `## After\n\n${after}`,
    '## Judge it by\n\n1. It is there.\n2. It is right.',
  ]
    .filter(Boolean)
    .join('\n\n') + '\n';

// A command and three guides, two in one group, with calls between them.
const passing = {
  'README.md': readme({
    Loop: [line('scope', 'Settles an idea.')],
    'Settle it': [line('a-guide', 'Guides with **care**.'), line('b-guide', 'Guides `again`.')],
    'Find out': [line('c-guide', 'Finds out.')],
  }),
  'pages/scope.md': page('scope', {
    during: 'It asks.\n\nCalls: [a-guide](a-guide.md), [c-guide](c-guide.md)',
    after: 'A file.\n\nNext: `/spec`',
  }),
  'pages/a-guide.md': page('a-guide', {
    before: 'When the plan has holes\nand nobody sees them.\n\n| You have | Type instead |\n|---|:---:|\n| A `a|b` idea | [scope](scope.md) |',
    during: 'It asks.\n\nCalls: [b-guide](b-guide.md)\n\n### More\n\n- A list item\n  that wraps.\n- See [the rules](../WRITING.md#order) and [Before](#before).',
  }),
  'pages/b-guide.md': page('b-guide'),
  'pages/c-guide.md': page('c-guide'),
};

function build(t, files) {
  const folder = makeFolder(t, files);
  const run = runScript('site', folder);
  const read = (name) => fs.readFileSync(path.join(folder, 'site', name), 'utf8');
  return { folder, run, read, written: () => fs.existsSync(path.join(folder, 'site')) };
}

test('the fixture site has the index and every page', (t) => {
  const { folder, run, read } = build(t, passing);
  assert.equal(run.output, `site: 4 skills. Open ${path.join(folder, 'site', 'index.html')}\n`);
  assert.equal(run.status, 0);
  assert.deepEqual(fs.readdirSync(path.join(folder, 'site')).sort(), [
    'a-guide.html',
    'b-guide.html',
    'c-guide.html',
    'index.html',
    'scope.html',
  ]);

  const index = read('index.html');
  assert.match(index, /<h1>Kit<\/h1><div class="lead"><p><strong>The idea\.<\/strong> See <a href="\.\.\/SOURCES\.md">the sources<\/a>\.<\/p><\/div>/);
  for (const [group, blurb] of Object.entries(groups)) assert.match(index, new RegExp(`<h2>${group}</h2><p>${blurb}</p>`));
  assert.match(index, /<a class="row" href="scope\.html"><span class="sk">\/scope<\/span><span>Settles an idea\.<\/span><\/a>/);
  assert.match(index, /<span class="sk">a-guide<\/span><span>Guides with <strong>care<\/strong>\.<\/span>/);
  assert.match(index, /<span class="sk">b-guide<\/span><span>Guides <code>again<\/code>\.<\/span>/);
  assert.equal(index.match(/None yet\./g).length, 4);
  assert.doesNotMatch(index, /Install|not a group/);
});

test('assemble and setup are commands: shown with a slash', (t) => {
  const { run, read } = build(t, {
    ...passing,
    'README.md': readme({
      Loop: [line('scope', 'Settles an idea.'), line('assemble', 'Assembles it.')],
      'Around the loop': [line('setup', 'Sets it up.')],
      'Settle it': [line('a-guide', 'Guides with **care**.'), line('b-guide', 'Guides `again`.')],
      'Find out': [line('c-guide', 'Finds out.')],
    }),
    'pages/assemble.md': page('assemble'),
    'pages/setup.md': page('setup'),
  });
  assert.equal(run.status, 0);
  assert.match(read('index.html'), /<span class="sk">\/assemble<\/span><span>Assembles it\.<\/span>/);
  assert.match(read('index.html'), /<span class="sk">\/setup<\/span><span>Sets it up\.<\/span>/);
  assert.match(read('assemble.html'), /<h1 class="sk">\/assemble<\/h1>/);
  assert.match(read('setup.html'), /<h1 class="sk">\/setup<\/h1>/);
});

test('a page has its sections, Calls and Called by, and previous and next within its group', (t) => {
  const { read } = build(t, passing);
  const a = read('a-guide.html');
  assert.match(a, /<p class="crumb">Settle it<\/p><h1 class="sk">a-guide<\/h1><div class="lead"><p>You get a thing\.<\/p><\/div>/);
  assert.match(a, /<section id="before"><h2>Before<\/h2><p>When the plan has holes and nobody sees them\.<\/p>/);
  assert.match(a, /<th>You have<\/th><th>Type instead<\/th>/);
  assert.match(a, /<td>A <code>a\|b<\/code> idea<\/td><td><a href="scope\.html">scope<\/a><\/td>/);
  assert.match(a, /<h3>More<\/h3>\n<ul><li>A list item that wraps\.<\/li>/);
  assert.match(a, /<a href="\.\.\/WRITING\.md#order">the rules<\/a> and <a href="#before">Before<\/a>/);
  assert.match(a, /<section id="judge-it-by" class="judge"><h2>Judge it by<\/h2><ol><li>It is there\.<\/li><li>It is right\.<\/li><\/ol>/);
  assert.doesNotMatch(a, /Calls:/);
  assert.match(a, /<h3>Calls<\/h3><a class="sk" href="b-guide\.html">b-guide<\/a>/);
  assert.match(a, /<h3>Called by<\/h3><a class="sk" href="scope\.html">scope<\/a>/);
  assert.match(a, /<span><\/span><span><a class="sk" href="b-guide\.html">b-guide<\/a> →<\/span>/);
  assert.match(a, /<a class="sk" href="a-guide\.html" data-words="[^"]*" aria-current="page">a-guide<\/a>/);

  const b = read('b-guide.html');
  assert.match(b, /<span>← <a class="sk" href="a-guide\.html">a-guide<\/a><\/span><span><\/span>/);
  assert.match(b, /<h3>Called by<\/h3><a class="sk" href="a-guide\.html">a-guide<\/a><\/aside>/);
  assert.doesNotMatch(b, /<h3>Calls<\/h3>/);

  const scope = read('scope.html');
  assert.match(scope, /<h1 class="sk">\/scope<\/h1>/);
  assert.match(scope, /<h3>Calls<\/h3><a class="sk" href="a-guide\.html">a-guide<\/a><a class="sk" href="c-guide\.html">c-guide<\/a><\/aside>/);
  assert.match(scope, /<p>Next: <code>\/spec<\/code><\/p>/);
  assert.match(scope, /<nav class="steps" aria-label="Loop"><span><\/span><span><\/span><\/nav>/);
});

test('the filter searches names, README lines and situations, and nothing else', (t) => {
  const { read } = build(t, passing);
  const words = [...read('index.html').matchAll(/href="([\w-]+)\.html" data-words="([^"]*)"/g)];
  assert.deepEqual(Object.fromEntries(words.map(([, name, text]) => [name, text])), {
    scope: 'scope settles an idea. when a thing needs doing.',
    'a-guide': 'a-guide guides with care. when the plan has holes and nobody sees them.',
    'b-guide': 'b-guide guides again. when a thing needs doing.',
    'c-guide': 'c-guide finds out. when a thing needs doing.',
  });
  assert.match(read('index.html'), /<input id="filter" type="search"/);
});

// Each with the line of the fault, counted from the first line of the Markdown.
const unknown = [
  ['a code block', '```\ncode\n```'],
  ['an indented code block', '    code'],
  ['a quote', '> quoted'],
  ['HTML', '<div>x</div>'],
  ['a horizontal rule', '---'],
  ['an underlined heading', 'Title\n===', 1],
  ['a link definition', '[a]: https://example.com'],
  ['a "####" heading', '#### Deep'],
  ['a nested list', '- one\n  - two', 1],
  ['a list that changes its marker', '- one\n1. two', 1],
  ['a table without a "|---|" line under its header', '| a | b |\n| c | d |'],
  ['a row with 3 cells under a header of 2', '| a | b |\n|---|---|\n| c | d | e |', 2],
  ['emphasis with "*"', 'Some *stress* here.'],
  ['emphasis with "_"', 'Some _stress_ here.'],
  ['strikethrough', 'Some ~~gone~~ text.'],
  ['an image', 'See ![a](a.png).'],
  ['HTML or an angle-bracket link', 'See <https://example.com>.'],
  ['a backslash escape or line break', 'A \\* star.'],
  ['an HTML entity', 'A &amp; B.'],
  ['a link it cannot read', 'See [a](a b.md).'],
  ['an unclosed code span', 'See `code.'],
];

for (const [what, markdown, offset = 0] of unknown) {
  test(`${what} stops it, naming the file and line, and nothing is written`, (t) => {
    // Line 7 of the Page is the situation, and the Markdown starts on line 9.
    const before = `When a thing needs doing.\n\n${markdown}`;
    const { run, written } = build(t, { ...passing, 'pages/b-guide.md': page('b-guide', { before }) });
    assert.equal(run.output, `pages/b-guide.md:${9 + offset}: ${what} is not accepted\nsite: stopped; nothing written\n`);
    assert.equal(run.status, 1);
    assert.equal(written(), false);
  });
}

test('a fault on a wrapped line names that line', (t) => {
  const before = 'When a thing\nneeds *doing*.';
  const { run } = build(t, { ...passing, 'pages/b-guide.md': page('b-guide', { before }) });
  assert.match(run.output, /^pages\/b-guide\.md:8: emphasis with "\*" is not accepted\n/);
});

test('comments are left out, and line numbers still hold', (t) => {
  const before = '<!-- a note\nover two lines -->\nWhen a thing needs doing.\n\n> quoted';
  const { run } = build(t, { ...passing, 'pages/b-guide.md': page('b-guide', { before }) });
  assert.match(run.output, /^pages\/b-guide\.md:11: a quote is not accepted\n/);
});

test('unknown Markdown in the README stops it too', (t) => {
  const { run } = build(t, { ...passing, 'README.md': passing['README.md'].replace('**The idea.**', '*The idea.*') });
  assert.match(run.output, /^README\.md:3: emphasis with "\*" is not accepted\n/);
  assert.equal(run.status, 1);
});

test('a README without a group heading stops it', (t) => {
  const { run } = build(t, { ...passing, 'README.md': passing['README.md'].replace('## Shape it', '## Shaping') });
  assert.equal(run.output, 'README.md: no "## Shape it" heading\nsite: stopped; nothing written\n');
  assert.equal(run.status, 1);
});

test('a list item under a group that is not a skill line stops it', (t) => {
  const { run } = build(t, { ...passing, 'README.md': readme({ 'Make it': ['- [d](d.md): wrong place'] }) });
  assert.match(run.output, /^README\.md:\d+: a skill line must read "- \[name\]\(pages\/name\.md\): what it does"\n/);
  assert.equal(run.status, 1);
});

test('a skill line without a Page stops it', (t) => {
  const { run } = build(t, { 'README.md': readme({ 'Make it': [line('gone', 'Is not there.')] }) });
  assert.match(run.output, /^README\.md:\d+: "gone" has no Page, pages\/gone\.md\n/);
  assert.equal(run.status, 1);
});

test('a skill listed twice stops it', (t) => {
  const twice = readme({ Loop: [line('scope', 'One.')], 'Make it': [line('scope', 'Two.')] });
  const { run } = build(t, { ...passing, 'README.md': twice });
  assert.match(run.output, /^README\.md:\d+: "scope" is listed twice\n/);
});

test('a Page that does not open with its name stops it', (t) => {
  const { run } = build(t, { ...passing, 'pages/b-guide.md': page('other') });
  assert.match(run.output, /^pages\/b-guide\.md:1: must start with "# b-guide"\n/);
});

test('a Page the README does not list is left out, with a note', (t) => {
  const { folder, run } = build(t, { ...passing, 'pages/draft.md': '# draft\n\n_anything_\n' });
  assert.equal(run.status, 0);
  assert.match(run.output, /\nsite: pages\/draft\.md is left out: README\.md lists no skill "draft"\n/);
  assert.equal(fs.existsSync(path.join(folder, 'site', 'draft.html')), false);
});

test('a rebuild drops pages of skills no longer listed and keeps other files', (t) => {
  const folder = makeFolder(t, { ...passing, 'site/old.html': 'old', 'site/notes.txt': 'mine' });
  assert.equal(runScript('site', folder).status, 0);
  const left = fs.readdirSync(path.join(folder, 'site'));
  assert.equal(left.includes('old.html'), false);
  assert.equal(left.includes('notes.txt'), true);
});

test('a README with no skills yet gives an index of empty groups', (t) => {
  const { run, read } = build(t, { 'README.md': readme() });
  assert.equal(run.status, 0, run.output);
  assert.match(run.output, /^site: 0 skills\./);
  assert.equal(read('index.html').match(/None yet\./g).length, 7);
});

test('it runs on the real README and whatever Pages exist', (t) => {
  const repo = path.join(__dirname, '..', '..');
  const files = { 'README.md': fs.readFileSync(path.join(repo, 'README.md'), 'utf8') };
  const pages = path.join(repo, 'pages');
  for (const entry of fs.existsSync(pages) ? fs.readdirSync(pages) : []) {
    files[`pages/${entry}`] = fs.readFileSync(path.join(pages, entry), 'utf8');
  }
  const { run, read } = build(t, files);
  assert.equal(run.status, 0, run.output);
  assert.match(read('index.html'), /<h2>Prove it<\/h2>/);
});

test('the repo the script is in is built by default', (t) => {
  const script = fs.readFileSync(path.join(__dirname, '../site'), 'utf8');
  const folder = makeFolder(t, { ...passing, 'scripts/site': script });
  const run = runFile(path.join(folder, 'scripts/site'));
  assert.equal(run.status, 0, run.output);
  assert.equal(fs.existsSync(path.join(folder, 'site', 'index.html')), true);
});

test('a folder that does not exist is refused', () => {
  const run = runScript('site', '/no/such/folder');
  assert.equal(run.status, 2);
  assert.match(run.output, /\/no\/such\/folder is not a folder/);
});

test('a folder without a README is refused', (t) => {
  const run = runScript('site', makeFolder(t, { 'pages/a.md': '# a\n' }));
  assert.equal(run.status, 2);
  assert.match(run.output, /has no README\.md/);
});

test('an unknown option is refused', () => {
  const run = runScript('site', '--open');
  assert.equal(run.status, 2);
  assert.match(run.output, /usage/);
});
