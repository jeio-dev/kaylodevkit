'use strict';

const { execFileSync, spawnSync } = require('node:child_process');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');

// Git variables set by a surrounding hook would point Git at the wrong repo.
const env = Object.fromEntries(
  Object.entries(process.env).filter(([name]) => !name.startsWith('GIT_')),
);

// Fixtures are built in temporary folders rather than tracked, so that a
// malformed skill or a private path never sits in the real repo.
function makeFolder(t, files) {
  const folder = fs.mkdtempSync(path.join(os.tmpdir(), 'kit-fixture-'));
  t.after(() => fs.rmSync(folder, { recursive: true, force: true }));
  for (const [name, text] of Object.entries(files)) {
    const file = path.join(folder, name);
    fs.mkdirSync(path.dirname(file), { recursive: true });
    fs.writeFileSync(file, text);
  }
  return folder;
}

function git(folder, ...args) {
  return execFileSync('git', args, { cwd: folder, env, stdio: 'pipe', encoding: 'utf8' }).trim();
}

// A Git repo with every file tracked, whatever the user's global ignores say.
function makeRepo(t, files) {
  const folder = makeFolder(t, files);
  git(folder, 'init', '-q');
  git(folder, 'add', '-A', '-f');
  return folder;
}

function runScript(name, ...args) {
  return runFile(path.join(__dirname, '..', name), ...args);
}

function runFile(file, ...args) {
  return runFileWith({}, file, ...args);
}

// With other environment variables; one that is undefined is unset.
function runFileWith(changes, file, ...args) {
  const run = spawnSync(process.execPath, [file, ...args], { env: { ...env, ...changes }, encoding: 'utf8' });
  return { status: run.status, output: run.stdout + run.stderr, stdout: run.stdout };
}

module.exports = { git, makeFolder, makeRepo, runFile, runFileWith, runScript };
