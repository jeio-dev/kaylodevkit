---
name: define-terms
description: Settles what a project term means and records it in the glossary, after listing every place the project uses the word or a synonym to avoid. Use when a word is vague, names several things, or clashes with the glossary.
---

# Define terms

One thing, one name; one name, one meaning. A word written in the glossary is no proof that the project uses it that way: check the uses before recording anything.

The meaning is the user's to choose. Your part is to show where the project already disagrees with it, ask, and then write it down. You always ask before writing, even when the request gave the meaning.

## 1. Find the glossary

- If `GLOSSARY-MAP.md` is at the project root, read it and take the glossary it gives for the area the term belongs to. If the term could belong to more than one area, that is an open question for step 4.
- Otherwise the glossary is `GLOSSARY.md` at the project root. If it is missing, it is created in step 5, after the user's answer, not before.

Read any entry it has for the term or for the words the request names alongside it.

Ends when you know the path you will write to, and what that file says about the term now, or that it says nothing.

## 2. Pin down the request

Write down three things from the request:

- **Term**: the word that should name the thing.
- **Meaning**: what the thing is, in the user's words.
- **Words to avoid**: other names for the same thing that should not be used.

Mark each as given or open. Do not fill an open one with your own guess.

Ends when each of the three is written down as given, or marked open.

## 3. List where the project uses them

Search the project for the term and each word to avoid, with Grep, case-insensitive, so that hits inside identifiers (`addPendingMember`, `member_id`), plurals and compounds count. Cover code, comments, docs, tests, config, schemas, UI text and the glossary itself. Skip dependencies and build output.

For each hit, give its path and line, quote the text, and mark it:

- **Fits**: it names the thing the meaning describes, by the term.
- **Breaks**: it uses the term for something else, uses a word to avoid for the thing, or states something the meaning rules out. Say which, in a few words.
- **Unclear**: it could be read either way. Say what would decide it.

A word with many hits that plainly mean something else (`user` as a login, everywhere) may be counted in one line instead of listed. Every breaking use is listed on its own. A search with no hits is a result: name where you looked. Never list a use you did not read.

Leave every use as it is, even an obvious rename. Fixing them is a separate change, for the user to ask for.

Ends when every hit is marked or counted.

## 4. Show the uses and ask

Always stop here and ask before writing anything, even when the user gave the whole meaning in the request. In the same message, in this order:

1. The list of uses from step 3.
2. The entry you would write, with any part still open marked open.
3. One question: whether to record it as it stands. When the meaning is open or clashes with what the glossary says, offer two or three meanings drawn from the uses found, each with which uses it would put in breach, and ask which one.

Other names the search found for the same thing, and any use that raises a point the request did not settle (what to call the half-way state, who counts), go in as questions. Do not decide them, and do not put them in the entry.

Write no file in this turn: no glossary, and no other file. Then stop and wait for the answer.

In a fresh subagent, ask the user nothing: return the list, the entry as proposed and the open question as the result, with nothing written.

Ends when the message with the uses and the question is sent, and nothing has been written.

## 5. Write the entry

Start when the user has answered. If the answer changes the meaning or the words to avoid, change the entry to match; if it leaves a point open, ask again and write nothing.

Write the entry in the glossary from step 1, in the format in [entry.md](entry.md). Create the file now if it is missing. If the term already has an entry, rewrite that entry in place, so the file never holds two meanings for one word.

Change no other file. Commit nothing: the glossary edit stays in the working tree for the user, or the next change built on it, to commit.

Ends when the entry holds the term, its meaning and the words to avoid, and the glossary is the only file changed.

## 6. Return the result

Write it in the format in [result.md](result.md).

- Typed alone, give the result in the conversation and stop.
- Called by another skill, hand the result back to it.
- In a fresh subagent, ask the user nothing and launch no reviewers or other agents. Open questions go in the result, and nothing is written.
