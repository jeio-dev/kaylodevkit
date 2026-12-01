#!/usr/bin/env node
'use strict';

// Stands in for "claude plugin eval" in the tests of scripts/scenarios. It
// calls no model: it notes how it was called and what the plugin folder held in
// STAND_IN_LOG, and writes the result that STAND_IN_PLAN describes.

const fs = require('node:fs');
const path = require('node:path');

const { values, flags, target } = readArgs(process.argv.slice(2));
const plan = { ...JSON.parse(process.env.STAND_IN_PLAN) };
Object.assign(plan, plan.cases?.[values['--case']]);

const call = { values, flags, target, effort: process.env.CLAUDE_CODE_EFFORT_LEVEL, links: [], files: {} };
list(target, '');
fs.appendFileSync(process.env.STAND_IN_LOG, `${JSON.stringify(call)}\n`);

const place = `${values['--eval-dir']}/${values['--case']}`;
const manifest = call.files['.claude-plugin/plugin.json'];
const loaded = manifest !== undefined && !plan.noPlugin;
if (plan.silent) process.exit(1);

let spent = 0;
let partialReason = plan.partial;
const arms = { with: runArm('with') };
if (values['--ablation'] === 'with-without') arms.without = runArm('without');

fs.mkdirSync(values['--output-dir'], { recursive: true });
fs.writeFileSync(path.join(values['--output-dir'], 'aggregate-result.json'), JSON.stringify({
  schemaVersion: 1,
  claudeVersion: '9.8.7',
  costUsd: spent,
  partial: partialReason !== undefined,
  ...(partialReason && { partialReason }),
  suite: {
    ablation: values['--ablation'],
    modelOverride: values['--model'],
    plugins: loaded ? [{ name: JSON.parse(manifest).name, path: target }] : [],
  },
  cases: plan.noCases ? [] : [{ name: values['--case'], dir: place, arms }],
}));
process.exit(partialReason ? 2 : Object.values(arms.with).every((run) => run.passed) ? 0 : 1);

// The ceiling is checked before each run starts, as the real one does.
function runArm(arm) {
  const runs = [];
  for (let number = 1; number <= Number(values['--runs']) - (plan.missing?.[arm] ?? 0); number += 1) {
    if (spent >= Number(values['--max-cost-usd'])) partialReason = 'cost_ceiling';
    if (partialReason) break;
    spent += plan.costPerRun ?? 0.1;
    const passed = number <= (plan.passes?.[arm] ?? (arm === 'with' ? 3 : 0));
    const picked = number <= (plan.picked ?? 3);
    const failed = number <= (plan.errors?.[arm] ?? 0);
    const capped = number <= (plan.capped?.[arm] ?? 0);
    const compared = values['--ablation'] === 'with-without';
    const fired = { name: 'fired', passed: picked, explanation: 'Skill called', scored: !compared, withOnly: compared };
    runs.push({
      passed: !failed && passed && (picked || compared),
      error: failed ? 'API error' : capped ? 'reached the turn cap' : null,
      skippedPaidGraders: plan.skipped ?? false,
      ...(plan.aborted && { aborted: { reason: 'stopped' } }),
      // A run that ended on an API error is not graded; one that was cut short is.
      graders: failed ? [] : [
        ...(arm === 'with' ? [fired] : []),
        { name: 'reply', passed, explanation: passed ? 'judge votes: PASS' : 'judge votes: FAIL', scored: true },
      ],
    });
  }
  return runs;
}

function list(folder, inside) {
  for (const entry of fs.readdirSync(path.join(folder, inside), { withFileTypes: true })) {
    const name = path.posix.join(inside, entry.name);
    if (entry.isSymbolicLink()) call.links.push(name);
    else if (entry.isDirectory()) list(folder, name);
    else call.files[name] = fs.readFileSync(path.join(folder, name), 'utf8');
  }
}

// The real one takes the words after --allow-tools, up to the next option, as tools.
function readArgs([group, command, target, ...rest]) {
  if (group !== 'plugin' || command !== 'eval') throw new Error(`unexpected: ${group} ${command}`);
  const read = { values: {}, flags: [], target };
  const alone = ['--no-publish', '--scaffold', '--trust-plugin'];
  while (rest.length > 0) {
    const name = rest.shift();
    if (alone.includes(name)) read.flags.push(name);
    else if (name === '--allow-tools') {
      read.values[name] = [];
      while (rest.length > 0 && !rest[0].startsWith('--')) read.values[name].push(rest.shift());
    } else if (name.startsWith('--')) read.values[name] = rest.shift();
    else throw new Error(`unexpected: ${name}`);
  }
  return read;
}
