# check-reach

The one risk that matters most outside your diff, who depends on what changed and what they assume, with a line or a run that shows the risk does not happen, and a yes or no; where that proof is missing, the answer is no.

## Before

You have a change that looks small, and other code may depend on what it changes. A diff shows what was edited, not who relies on it, and the code that breaks is usually code nobody opened. Claude picks this up by itself as one angle of a review or before a merge; you can also ask for it by name.

- Name the diff: a file, or a range of commits. With none named it takes the uncommitted changes, else the branch against `main`. With nothing to read it answers no, with nothing checked, and returns that as an open question.
- The repository should be there to search. A note from the author, such as a pull request description saying the change is safe, is read as a claim to test, not as evidence.
- To judge a diff against a Spec, a Ticket or written rules, or to trace code that is not changing, ask for that instead: this looks only at what the change could break elsewhere.

## During

It runs in a fresh subagent whether you typed it or Claude called it. It reads the whole diff and writes, for each thing the change alters, what others got from it before and what they get now. Besides names added, renamed or removed, it looks for what shifted under an unchanged name: a returned value, an empty or error case, a format, a unit, an order, a default, a stored or sent shape, timing.

It then searches the repository by name, and by what a name search misses: values written out as text elsewhere, paths built at run time, data handed on through a table, a file, a queue or an environment variable, documents that state a contract with something outside the repository, tests and scripts, and the library a change calls into. It opens each dependent before describing it and records what it assumes, with the file and line. Code that only shares a word with the change is left out, a search that finds nothing is reported as that, and it never names a caller it did not open.

From the dependents it names one main risk, with its place, what it assumes, what the change gives it instead and how it fails. It first looks for the one reason most of them are fine, then takes the one the change is most likely to break, weighing the cost and whether it can be undone. The other dependents get a line each.

It then looks for proof that the main risk does not happen: the dependent's own line, quoted; a trace in which each step was read; or a run of a named test or command that reaches that very case, at the commit being judged. Output someone else ran counts when it is quoted, tied to the commit and marked as theirs. "Probably", "should be fine", the author's note, a passing run that never reaches the risk, a run from another commit, a type check or a build, and reading the diff alone are not proof. If it cannot find proof, it says so and what would settle it.

It always ends yes or no. Yes needs a cited proof of the main risk and no other dependent found breaking. No means the risk happens, the proof is missing, or some dependent breaks, and it says which. Before it writes the result it rereads each line it cites.

It asks you nothing and starts no other agents. A question only a person can answer comes back in the result.

## After

You have the result in the conversation: the change checked, the answer with one line of why, the main risk, its proof or what is missing, the other dependents each with a line, where it searched, and any open questions. Typed alone, it reports there and stops; when Claude called it, the result goes back to the work that asked.

Nothing is saved or changed in the project.

## Judge it by

1. It looked outside the diff: it names who depends on what changed, and the file and line of each dependent it relied on.
2. It names one main risk and shows proof that it does not happen, a line or a run that touches that risk, or says the proof is missing.
3. It always ends in yes or no, and an unproven main risk is a no: "probably", "should be safe" and passing tests that do not touch the risk were not accepted as proof.
4. Where it said yes, the proof it cites is one you can open: the line that handles it, or a run you can find that covers that very case.
5. It ran in a fresh subagent, asked you nothing and saved nothing.
