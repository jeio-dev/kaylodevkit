# research-sources

An answer to a question about a library, API or standard, built from what its sources say: each claim with the passage behind it, checked against the version your project uses.

## Before

You are about to decide something that rests on how a tool outside your project behaves: what an option does, whether an API returns something, what changed in a release. You could answer from memory, but memory is often about another version, or simply wrong. Claude picks this up by itself when a decision waits on such facts; you can also ask for it by name.

- Ask one narrow question: one behavior, one option, one version. Several questions are answered one by one.
- If you have saved docs, a changelog or a post, say where they are; it reads those first. It can also look for the owner's documentation, release notes and code.
- To learn how your own code behaves, ask about the code instead: this reads what others wrote about the tool.

## During

It works apart from your conversation, in a subagent of its own, so the reading does not crowd your session.

It first finds which version of the tool your project uses, from the lockfile, manifest or config, or says it could not tell.

It does not trust a citation it has not opened: a link, a "the docs say", a post quoting the docs. It opens the original and finds the passage. Posts and summaries count as secondary.

Every claim it makes comes with the passage behind it, word for word, and where that passage is. A claim it cannot quote, including its own reasoning, is marked unsupported. Each passage's version is set against yours: when the docs describe a newer release, it says so and looks for what holds for the one you have.

When sources disagree, you see both passages side by side, with their dates and versions, and what might explain the gap. It does not quietly pick one.

It asks you nothing. A question no source answers is left open, with the sources it read, rather than filled from memory.

## After

You have the answer in the conversation, shown whole rather than summed up: your version, each claim with its quote or the unsupported mark, any disagreement laid out, and what is still open. The decision stays yours.

Nothing in your project is changed. A file is written only when you said the answer must outlive the session, for a later session, a ticket or a spec; its path is in the answer.

## Judge it by

1. Each claim came with the passage behind it, quoted, and its source named; a claim with no passage was marked unsupported.
2. It compared the version each passage describes with the one your project uses, and said when they differ or the version is unknown.
3. Sources that disagree were shown side by side, not settled silently.
4. A question the sources do not answer was left open and said to be, not answered from memory.
5. The answer stayed in the conversation, unless it had to outlive the session.
