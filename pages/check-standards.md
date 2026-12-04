# check-standards

A mark for each of the project's written rules that your diff touches: met, with the line that shows it, broken, with the line that breaks it, or undecidable, with why. Where no standards are written, it says nothing was judged.

## Before

You are about to push or hand over a change and want to know whether it follows the rules the project wrote down, since a diff with no visible fault may still break a rule nobody mentioned. Claude picks this up by itself as one angle of a review; you can also ask for it by name.

- Name the diff: a file, or a range of commits. If you name none, or the diff is empty, it comes back with that as an open question and judges nothing.
- The project should hold written standards. When `CODING_STANDARDS.md` exists at the root, it is the whole standard, and a rule it hands to another file in the project counts as written in that file. Otherwise it takes the lines of `CLAUDE.md`, `AGENTS.md` and `CONTRIBUTING.md` that say how code, tests or files are to be written. Lines about process, such as who reviews, are not rules for a diff.
- To judge a change against a Spec or Ticket, or to ask what it could break elsewhere, ask for that instead: this judges against written standards only.

## During

It runs in a fresh subagent whether you typed it or Claude called it. It finds the standards first, with `CODING_STANDARDS.md` ahead of everything else: when that file exists, no rule is taken from any other file except one it hands to another file in the project, and where another file says something different, the standards file wins. If no file holds a rule, it stops there and says where it looked. It does not fall back on common practice or make a rule up.

It then reads all of the diff and judges only the added or changed lines, with line numbers as they are after the change. Old code beside them is not judged, and a diff that removes a fault does not break a rule. A rule applies only if the diff adds or alters something the rule is about; every other rule is left out of the result, even as met.

Each rule that applies gets one mark. A rule is met only with the line in the diff that shows it. A broken rule is cited as `path:line` with the line quoted, and every place if it breaks in several. It looks beyond the diff only to settle a rule, and reads what it cites. A rule is undecidable when neither the diff nor the project's files it can read settle it: it says why and what would settle it. A rule that needs a run to know is undecidable, not met.

Something wrong in the diff that no written rule covers is not a finding. It gets one line, marked as having no written rule, and no mark, count or request to change.

Before it writes the result it checks that each applicable rule appears once, that each broken line was reread in the diff, that each met rule has its line, and that every rule named comes from the standards files.

It asks you nothing and starts no other agents. A question only a person can answer comes back in the result.

## After

You have the result in the conversation: the standards file and how many rules apply, the diff judged, each rule with its mark and evidence, the unwritten faults set apart, any open questions, and a count that adds up. Typed alone, it reports there and stops; when Claude called it, the result goes back to the work that asked.

Nothing is saved or changed in the project.

## Judge it by

1. Every rule that applies to the diff appears once as met, broken (with the line) or undecidable (with why), and the rules that do not apply are left out.
2. The line it gives for a broken rule is the right line, and each rule it calls met can be seen to be met in the diff.
3. With no written standards, it said that nothing was judged, and made none up.
4. It judged against the standards file when the project has one, without mixing in rules from other documents, and reported nothing as a finding that no written rule covers.
5. It ran in a fresh subagent, asked you nothing and saved nothing.
