'use strict';

const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { test } = require('node:test');
const { git, makeFolder, makeRepo, runFile, runScript } = require('./fixture.js');

// Every text here is invented for these tests.
const eight = 'seven grey otters carried lanterns across the marsh';
const seven = 'seven grey otters carried lanterns across the';

// Compares one Kit file with one mirror file.
function compare(t, kit, mirror) {
  const kitFolder = makeFolder(t, { 'kit.md': kit });
  const mirrorFolder = makeFolder(t, { 'theirs/their.md': mirror });
  const run = runScript('overlap', mirrorFolder, path.join(kitFolder, 'kit.md'));
  return { ...run, output: run.output.replaceAll(`${kitFolder}${path.sep}`, '') };
}

test('eight shared words are reported with both places', (t) => {
  const run = compare(t, `# Ours\n\nOnce, ${eight} slowly.\n`, `Then ${eight} again.\n`);
  assert.equal(
    run.output,
    `kit.md:3: 8 words shared with theirs/their.md:1\n  ${eight}\noverlap: 1 shared run\n`,
  );
  assert.equal(run.status, 1);
});

test('seven shared words are not reported', (t) => {
  const run = compare(t, `Once, ${seven} hills.\n`, `Then ${seven} marsh.\n`);
  assert.equal(run.output, 'overlap: no shared runs in 1 Kit file and 1 mirror file\n');
  assert.equal(run.status, 0);
});

const twelve = `${eight} until morning came early`;

test('a longer run is reported once, whole', (t) => {
  const run = compare(t, `Once, ${twelve} there.\n`, `Then ${twelve} here.\n`);
  assert.equal(
    run.output,
    `kit.md:1: 12 words shared with theirs/their.md:1\n  ${twelve}\noverlap: 1 shared run\n`,
  );
});

test('a run in several mirror places names them all', (t) => {
  const run = compare(t, `${twelve}\n`, `Then ${twelve} here.\n\nAnd ${twelve} there.\n`);
  assert.equal(
    run.output,
    `kit.md:1: 12 words shared with theirs/their.md:1, theirs/their.md:3\n  ${twelve}\noverlap: 1 shared run\n`,
  );
});

test('a part of a longer run, found elsewhere, is not reported again', (t) => {
  const run = compare(t, `${twelve}\n`, `Then ${eight} again.\n\nAnd ${twelve} there.\n`);
  assert.equal(
    run.output,
    `kit.md:1: 12 words shared with theirs/their.md:3\n  ${twelve}\noverlap: 1 shared run\n`,
  );
});

test('runs that overlap without one holding the other are both reported', (t) => {
  const run = compare(
    t,
    'one two three four five six seven eight nine ten\n',
    'one two three four five six seven eight nine then\n\nsome two three four five six seven eight nine ten\n',
  );
  assert.equal(
    run.output,
    'kit.md:1: 9 words shared with theirs/their.md:1\n  one two three four five six seven eight nine\n' +
      'kit.md:1: 9 words shared with theirs/their.md:3\n  two three four five six seven eight nine ten\n' +
      'overlap: 2 shared runs\n',
  );
});

test('a run that appears twice in the Kit is reported at each place', (t) => {
  const run = compare(t, `${eight}\n\nMore: ${eight}\n`, `Then ${eight} again.\n`);
  assert.match(run.output, /^kit\.md:1: 8 words .*\n.*\nkit\.md:3: 8 words .*\n.*\noverlap: 2 shared runs\n$/);
});

test('a repeated word is one run', (t) => {
  const run = compare(t, `${'ping '.repeat(12)}\n`, `${'ping '.repeat(12)}\n`);
  assert.match(run.output, /^kit\.md:1: 12 words .*\n.*\noverlap: 1 shared run\n$/);
});

// Each of these is written differently from the eight words, and shares them.
const disguises = {
  case: 'Seven GREY Otters carried lanterns ACROSS the Marsh',
  punctuation: '(Seven) grey otters -- carried "lanterns", across: the marsh!',
  'a hyphen': 'seven grey-otters carried lanterns across the marsh',
  'line breaks': 'seven grey\notters carried\n  lanterns across\r\nthe marsh',
  'a blank line': 'seven grey otters carried\n\nlanterns across the marsh',
  emphasis: '**seven** _grey_ ~~otters~~ ***carried*** lanterns __across the__ marsh',
  'emphasis within a word': 'seven **g**rey *ot*ters carried lanterns across the marsh',
  code: 'seven `grey` otters ``carried lanterns`` across the marsh',
  'a quote': '> seven grey otters\n> carried lanterns\n> > across the marsh',
  headings: '## Seven grey otters ##\n\ncarried lanterns\n===\n\nacross the marsh',
  bullets: '- seven grey otters\n- carried lanterns\n  * across\n  + the marsh',
  numbers: '1. seven grey otters\n2. carried lanterns\n   3) across the marsh',
  'quoted numbers': '> 1. seven grey otters\n> 2. carried lanterns across the marsh',
  tasks: '- [ ] seven grey otters\n- [x] carried lanterns\n- [X] across the marsh',
  'a table': '| seven grey | otters |\n|:---|---:|\n| carried lanterns | across the marsh |',
  'a link': 'seven [grey otters](https://example.com/some/place) carried lanterns across the marsh',
  'a link with a title': 'seven [grey otters](place.md "A far place") carried lanterns across the marsh',
  'a link in angle brackets': 'seven [grey otters](<a far place.md>) carried lanterns across the marsh',
  'a link with brackets': 'seven [grey otters](place_(far).md) carried lanterns across the marsh',
  'a reference link': 'seven [grey otters][place] carried lanterns across the marsh',
  'a link definition': 'seven grey otters\n\n[place]: https://example.com/far "Far"\n\ncarried lanterns across the marsh',
  'an image': 'seven ![grey otters](otters.png) carried lanterns across the marsh',
  'a footnote': 'seven grey otters[^1] carried lanterns across the marsh',
  'a callout': 'seven grey otters\n\n> [!NOTE]\n> carried lanterns across the marsh',
  'a code block': 'seven grey otters\n\n```bash\ncarried lanterns across\n```\n\nthe marsh',
  'a listed code block': 'seven grey otters\n\n- ```bash\n  carried lanterns across\n  ```\n\nthe marsh',
  'a tilde code block': 'seven grey otters\n\n~~~ bash\ncarried lanterns across\n~~~\n\nthe marsh',
  'a comment': 'seven grey otters <!-- as told -->\ncarried lanterns across the marsh',
  tags: 'seven <b>grey</b> otters<br>carried <a href="far.md">lanterns</a> across the marsh',
  'a tag with a bare attribute': 'seven grey otters\n<details open>\ncarried lanterns across the marsh\n</details>',
  'tags of their own': 'seven grey otters\n<rule>\ncarried lanterns\n</rule>\nacross the marsh',
  'marks by a letter': 'seven grey [otter](far.md)s carried **l**anterns a[cro][far]ss the marsh',
  'a nested link target': 'seven [grey otters](far_(a_(b)).md "A \\"far\\" place") carried lanterns across the marsh',
  'a long link definition': 'seven grey otters\n\n[p]: <a far place.md>\n  "A far place"\n\ncarried lanterns across the marsh',
  'nested and large numbers': 'seven grey\n- 1. otters carried\n1000. lanterns\n\n# 2. across the marsh',
  'a backslash': 'seven grey otters carried lanterns\\\nacross the marsh\\!',
  entities: 'seven&nbsp;grey otters &mdash; carried lanterns &#8212; across the marsh',
  'code comments': '# seven grey otters\n# carried lanterns\n// across\n * the marsh',
  'a written line break': '"seven grey otters\\ncarried lanterns\\r\\nacross the marsh"',
  'invisible characters': 'seven g\u00adrey ot\u200bters carried lanterns across the marsh',
  'wide letters': 'ｓｅｖｅｎ grey otters carried lanterns across the marsh',
};

for (const [name, disguised] of Object.entries(disguises)) {
  for (const [side, kit, mirror] of [['Kit', disguised, eight], ['mirror', eight, disguised]]) {
    test(`a match is not hidden by ${name} in the ${side}`, (t) => {
      const run = compare(t, `${kit}\n`, `${mirror}\n`);
      assert.equal(
        run.output,
        `kit.md:1: 8 words shared with theirs/their.md:1\n  ${eight}\noverlap: 1 shared run\n`,
      );
    });
  }
}

for (const [name, written] of Object.entries({
  "'": "the otter's lantern didn't reach us all again",
  '’': 'the otter’s lantern didn’t reach us all again',
  entities: 'the otter&#39;s lantern didn&rsquo;t reach us all again',
  'numbered entities': 'the otter&#8217;s lantern didn&#x2019;t reach us all again',
  "' after code": "the `otter`'s lantern didn't reach us all again",
  "' after emphasis": "the **otter**'s lantern _didn_'t reach us all again",
  "' after a link": "the [otter](far.md)'s lantern didn't reach us all again",
  nothing: 'the otters lantern didnt reach us all again',
})) {
  test(`an apostrophe written as ${name} does not hide a match, nor part a word`, (t) => {
    const run = compare(t, `${written}\n`, "the otter's lantern didn't reach us all again\n");
    assert.match(run.output, /^kit\.md:1: 8 words shared .*\n  the otters lantern didnt reach us all again\n/);
  });
}

test('seven words are not made eight by the marks around them', (t) => {
  const marked = '1. seven **grey** [otters](far.md)\n2. [x] carried `lanterns`<br>across[^1] the';
  const run = compare(t, `${marked}\n`, `${marked}\n`);
  assert.equal(run.status, 0, run.output);
});

for (const [name, text] of Object.entries({
  'a comment': `Words <!-- ${eight} --> here.`,
  'a link title': `See [this](far.md "${eight}").`,
  'a comment, around a link': `<!-- ${eight.replace('otters', '[otters](far.md)')} -->`,
  'a placeholder': `Write <${eight}>.`,
})) {
  test(`words in ${name} are compared`, (t) => {
    assert.equal(compare(t, `${text}\n`, `${eight}\n`).status, 1);
  });
}

for (const [name, text] of Object.entries({
  'a second bracket': 'run [seven grey otters][carried lanterns across the marsh]',
  'a link title': 'otters [carry](far.md "lanterns across the wide marsh") gladly',
  'a comment': 'seven grey <!-- otters carried --> lanterns across the marsh',
})) {
  test(`the same text is reported on both sides, through ${name}`, (t) => {
    const run = compare(t, `${text}\n`, `${text}\n`);
    assert.match(run.output, /^kit\.md:1: [89] words .*\n.*\noverlap: 1 shared run\n$/);
  });
}

test('a run is reported beside the run in a comment within it', (t) => {
  const aside = 'nine pale herons hid their keys beneath stones';
  const run = compare(t, `seven grey otters <!-- ${aside} --> carried lanterns across the marsh\n`, `${eight}\n\nThen ${aside}\n`);
  assert.match(run.output, /overlap: 2 shared runs\n$/);
});

for (const placeholder of ['<a lantern>', '<summary> lantern']) {
  test(`${placeholder} is words, not a tag`, (t) => {
    const run = compare(t, `seven grey otters ${placeholder} carried across the\n`, `seven grey otters ${placeholder} carried across the\n`);
    assert.match(run.output, /^kit\.md:1: 8 words /);
  });
}

test('line numbers hold after marks that span lines', (t) => {
  const run = compare(t, `<!-- a\nb\nc -->\n\n[x](far.md\n"Far")\n\n\`\`\`js\n1\n\`\`\`\n${eight}\n`, `\r\n\r\n${eight}\n`);
  assert.match(run.output, /^kit\.md:11: 8 words shared with theirs\/their\.md:3\n/);
});

test('all tracked text in the repo is compared by default', (t) => {
  const script = fs.readFileSync(path.join(__dirname, '../overlap'), 'utf8');
  const repo = makeRepo(t, { 'scripts/overlap': script, 'skills/a/SKILL.md': `${eight}\n`, 'gone.md': `${eight}\n` });
  fs.rmSync(path.join(repo, 'gone.md'));
  fs.writeFileSync(path.join(repo, 'untracked.md'), `${eight}\n`);
  const mirror = makeFolder(t, { 'their.md': `${eight}\n` });
  const run = runFile(path.join(repo, 'scripts/overlap'), mirror);
  assert.equal(
    run.output,
    `skills/a/SKILL.md:1: 8 words shared with their.md:1\n  ${eight}\noverlap: 1 shared run\n`,
  );
});

test('a file in a merge conflict is compared once', (t) => {
  const repo = makeRepo(t, { 'scripts/overlap': fs.readFileSync(path.join(__dirname, '../overlap'), 'utf8'), 'kit.md': `${eight}\n` });
  const asUser = ['-c', 'user.name=a', '-c', 'user.email=a@example.com'];
  const commit = (text) => {
    fs.writeFileSync(path.join(repo, 'kit.md'), text);
    git(repo, ...asUser, 'commit', '-qam', 'change');
  };
  commit(`${eight}\n`);
  git(repo, 'checkout', '-qb', 'other');
  commit(`${eight} one\n`);
  git(repo, 'checkout', '-q', '-');
  commit(`${eight} two\n`);
  assert.throws(() => git(repo, ...asUser, 'merge', '-q', 'other'));
  fs.writeFileSync(path.join(repo, 'kit.md'), `${eight}\n`);
  const run = runFile(path.join(repo, 'scripts/overlap'), makeFolder(t, { 'their.md': `${eight}\n` }));
  assert.match(run.output, /overlap: 1 shared run\n$/);
});

test('a folder is compared whole, tracked or not, and each file once', (t) => {
  const kit = makeFolder(t, { 'a/one.md': `${eight}\n`, 'a/.hidden/two.txt': `${eight}\n`, 'b.md': `${eight}\n` });
  const mirror = makeFolder(t, { 'their.md': `${eight}\n` });
  const run = runScript('overlap', mirror, path.join(kit, 'a'), path.join(kit, 'a/one.md'));
  assert.match(run.output, /overlap: 2 shared runs\n$/);
  assert.ok(run.output.includes(`${path.join(kit, 'a/one.md')}:1: `), run.output);
  assert.ok(run.output.includes(`${path.join(kit, 'a/.hidden/two.txt')}:1: `), run.output);
});

test('a run does not continue from one file into the next', (t) => {
  const kit = makeFolder(t, { 'kit.md': `${eight}\n` });
  const mirror = makeFolder(t, { 'a.md': 'seven grey otters carried', 'b.md': 'lanterns across the marsh' });
  assert.equal(runScript('overlap', mirror, kit).status, 0);
});

test("Git's own files and files that are not text are left out", (t) => {
  const kit = makeFolder(t, { 'kit.md': `${eight}\n`, 'kit.bin': `\0${eight}\n` });
  const mirror = makeFolder(t, {
    'their.md': 'Nothing is shared here.\n',
    'their.bin': `\0${eight}\n`,
    '.git/description': `${eight}\n`,
    'inner/.git': `${eight}\n`,
  });
  const run = runScript('overlap', mirror, kit);
  assert.equal(run.output, 'overlap: no shared runs in 1 Kit file and 1 mirror file\n');
  assert.equal(run.status, 0);
});

// Comparing nothing must not look like finding nothing.
function assertRefused(run, message) {
  assert.ok(run.output.startsWith('overlap: '), run.output);
  assert.ok(run.output.includes(message), run.output);
  assert.equal(run.output.trimEnd().split('\n').length, 1, run.output);
  assert.equal(run.status, 2);
}

test('a missing mirror is refused', (t) => {
  const kit = makeFolder(t, { 'kit.md': `${eight}\n` });
  assertRefused(runScript('overlap', path.join(kit, 'gone'), kit), `${path.join(kit, 'gone')} is not a folder`);
});

test('a mirror that is a file is refused', (t) => {
  const kit = makeFolder(t, { 'kit.md': `${eight}\n` });
  assertRefused(runScript('overlap', path.join(kit, 'kit.md'), kit), `${path.join(kit, 'kit.md')} is not a folder`);
});

for (const [name, files] of Object.entries({
  'an empty mirror': {},
  'a mirror with nothing checked out': { '.git/description': `${eight}\n` },
  'a mirror of empty files': { 'their.md': '\n', 'more.md': '' },
  'a mirror without text': { 'their.bin': `\0${eight}\n` },
})) {
  test(`${name} is refused`, (t) => {
    const mirror = makeFolder(t, files);
    const kit = makeFolder(t, { 'kit.md': `${eight}\n` });
    assertRefused(runScript('overlap', mirror, kit), `${mirror} has no text to compare`);
  });
}

for (const [name, files] of Object.entries({
  'a missing Kit file': {},
  'an empty Kit file': { 'kit.md': '\n' },
  'a Kit file that is not text': { 'kit.md': `\0${eight}\n` },
})) {
  test(`${name} is refused, even beside another`, (t) => {
    const mirror = makeFolder(t, { 'their.md': `${eight}\n` });
    const kit = makeFolder(t, { 'good.md': 'Nothing is shared here.\n', ...files });
    const file = path.join(kit, 'kit.md');
    assertRefused(runScript('overlap', mirror, path.join(kit, 'good.md'), file), file);
  });
}

test('an empty Kit folder is refused', (t) => {
  const mirror = makeFolder(t, { 'their.md': `${eight}\n` });
  const kit = makeFolder(t, {});
  assertRefused(runScript('overlap', mirror, kit), `${kit} has no text to compare`);
});

test('a repo that is not in Git is refused by default', (t) => {
  const script = fs.readFileSync(path.join(__dirname, '../overlap'), 'utf8');
  const folder = makeFolder(t, { 'scripts/overlap': script });
  const mirror = makeFolder(t, { 'their.md': `${eight}\n` });
  const run = runFile(path.join(folder, 'scripts/overlap'), mirror);
  assert.ok(run.output.includes(`${folder} is not in a Git repo`), run.output);
  assert.equal(run.status, 2);
});

for (const args of [[], ['--help'], ['', 'kit.md']]) {
  test(`usage is shown for ${JSON.stringify(args)}`, () => {
    assertRefused(runScript('overlap', ...args), 'usage: scripts/overlap <mirror folder> [Kit file or folder ...]');
  });
}

test('an unreadable file is refused', { skip: process.getuid?.() === 0 }, (t) => {
  const mirror = makeFolder(t, { 'their.md': `${eight}\n`, 'shut.md': `${eight}\n` });
  fs.chmodSync(path.join(mirror, 'shut.md'), 0);
  const kit = makeFolder(t, { 'kit.md': `${eight}\n` });
  assertRefused(runScript('overlap', mirror, kit), path.join(mirror, 'shut.md'));
});
