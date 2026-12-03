# Entry format

A new glossary starts with:

```
# Glossary

What this project's words mean. Use the term; never the words to avoid.
```

Each entry is one heading and two lines. Entries go in alphabetical order.

```
## <Term>

<What the thing is, in one or two sentences.>

Words to avoid: <word>, <word>
```

- **Meaning**: say what the thing is, not what it does or how the code stores it. When it names another term in the glossary, bold that term, and let the sentence say how the two relate.
- **Words to avoid**: write "none" when there are none. A word that is a term of its own here (a `user` that is a login) is still listed, with its own entry beside it.
- Only words with a meaning particular to this project get an entry. A general programming word (cache, queue) gets one only when the project gives it a meaning of its own.
- Nothing else goes in the glossary: no behavior, decisions, rules or notes.

Example:

```
## Member

Someone who has accepted an invite to a **Workspace**. Before accepting, they are an **Invitee**.

Words to avoid: user, pending member
```
