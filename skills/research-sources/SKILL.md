---
name: research-sources
description: Answers a question about an outside library, API, service or standard from its primary sources, quoting the passage behind each claim and checking it against the version the project uses. Use when a decision waits on docs or API facts; show its result to the user whole, adding no claims before or after it.
context: fork
background: false
---

# Research sources

The question: $ARGUMENTS

You run in a context of your own. The question above and the project's files are all you have; if no question is given, return that and stop. Answer from what you read in this run, not from what you remember: an answer from memory is what this skill replaces.

## 1. Pin the question

Write the question in one line, narrowed to one thing: one behavior, one option, one version. If it holds several questions, number them and answer each on its own. If it can be read two or three ways, list the readings with what would tell them apart, take the likeliest and say why.

When the question says what decision it serves, name the fact that decision turns on and spend most of the reading there.

Ends when each question is one line and the fact the decision turns on is named, or the question names no decision.

## 2. Find the project's version

Find which version of the thing the project uses: the manifest and lockfile (`package.json`, `package-lock.json`, `pyproject.toml`, `requirements.txt`, `go.mod`, `Cargo.lock`, `Gemfile.lock`), an image tag, an API version set in config or code, a vendored copy and any local patch on it.

Ends when the version is written with the file and line that pin it, or as unknown with the places searched.

## 3. Gather the sources

Start with sources the question names or the project already holds, such as saved docs or notes. Then go to whoever owns the fact: the vendor's reference, the changelog or release notes, the library's own code (the project's installed copy first, as in `node_modules/<name>`), the standard. A post, an answer or a summary is secondary; when it rests on an original, open the original.

Trust no citation you have not opened yourself: a link, a "the docs say", a reference inside a post. Open it and find the passage. A citation you cannot reach, or whose passage is not there, supports nothing; say so.

For each source, note what it is, who wrote it, its date, and the version it says it describes. When it does not say, its version is unknown.

Ends when every source you will cite has been opened, with its owner, date and version noted.

## 4. Answer claim by claim

- **Quote**: give each claim the passage behind it, word for word, with its source named (path or URL, and section). Mark any trimming with "…". A claim with no passage, your own inferences and arithmetic included, is marked **unsupported**, in that word.
- **Version**: compare the version each passage describes with the project's. When they match, say so. When they differ, say both, then look for what holds for the project's version (the changelog, that version's docs, the installed code) and answer for that version. When either is unknown, say so, and that the claim may not hold for the project.
- **Disagreement**: when sources disagree, show their passages side by side, each with its source, date and version. Then say what could explain the gap (versions, dates, a secondary source) and which fits the project, with the reason. When nothing settles it, leave it open. Never drop one source silently.
- **Not found**: a question the sources do not answer stays open. Say which sources you read and that none answers it. A search that found nothing is a finding.

Add what the asker did not ask but will need, such as a default or a change between versions that alters the answer, under the same rule: a quote or the mark.

Ends when every claim has its quote and source or the unsupported mark, every passage's version has been compared with the project's, and every question is answered or listed as open.

## The result

Write it in the format in [result.md](result.md) and return it.

- Read only: change no code, config or dependency.
- Save nothing, unless the question says the answer must outlive this session, for a later session, a ticket or a spec. Then write the result to one Markdown file where the project keeps such notes, or a place you choose when it keeps none, and give the path in the result.
- Ask the user nothing and launch no agents or reviewers. A question only a person can settle, or a source you could not reach, goes in the result as open.
- Give the facts the decision needs; leave the decision to whoever asked.
- Typed alone, the result is reported in the conversation whole, and nothing more is done. Called by another skill, hand the result back to it.
