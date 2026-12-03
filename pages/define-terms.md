# define-terms

One settled meaning for a word, written in your glossary, with every place your project already uses it differently pointed out first.

## Before

A word in your project is vague, stands for more than one thing, or is used against what the glossary says, and you want it settled once. Claude picks this up by itself when that happens; you can also ask for it by name.

- Say the word, what it should mean, and any other names people should stop using for it. You are asked to confirm before anything is written, and to give the meaning if you left it out.
- The glossary is `GLOSSARY.md` at the project root, or, where the project keeps several, the one `GLOSSARY-MAP.md` points to. If there is none yet, it is created with the first entry.
- To work out what the product does in each state or case, ask for that instead: this settles words, not behavior.

## During

It does not assume the word is used the way you mean it, even when the glossary already defines it. It searches the project for the word and the names you want dropped, in code, names inside code, comments, docs and the glossary, and shows you each use with its file and line, marked as fitting your meaning, breaking it, or unclear.

It always stops there and asks, even when your request gave the whole meaning. Under the list it shows the entry it would write and asks whether to record it as it stands. Points your request did not settle, such as what to call people halfway in, come as questions for you to decide, not as part of the entry. When you have not given a meaning, or the glossary already says something else, it offers two or three meanings drawn from what it found and asks which. Nothing is written until you answer. Run as a subagent, it asks nothing and returns the list, the proposed entry and the question instead.

## After

Once you have answered, the glossary has one entry for the word: the term, what it means in a sentence or two, and the words to avoid. An existing entry for it is replaced, not added to. No other file is changed, and nothing is committed.

In the conversation you have the entry as written and the list of uses. The ones that break the meaning are left as they were, for you to fix in a separate change if you want.

## Judge it by

1. Before anything was written, you saw where the project uses the word and the synonyms to avoid, with the uses that break the meaning flagged.
2. The flagged uses were left as they were: nothing outside the glossary changed.
3. The entry holds the term, what it means and the words to avoid, in `GLOSSARY.md` or the glossary `GLOSSARY-MAP.md` points to.
4. The meaning was yours: when you had not given one, it asked and wrote nothing until you answered.
