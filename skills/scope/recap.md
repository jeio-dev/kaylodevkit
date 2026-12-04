# Recap format

Keep the parts in this order. Leave out a part with nothing in it, except Goal, Settled and Guides.

```
**Goal**: <one or two lines, without the fix the user named>

**Settled**
1. <decision or fact>: <answer> — "<the user's words>"
2. <decision or fact>: <answer> — <path>:<line>, the line that says it
3. <fact>: <answer> — found by follow-code, read at <path>:<line>
4. <decision>: <answer> — as the draft records it: "<the draft's words>"

**Unconfirmed**
5. <decision>: <answer> — cited <source>, which says "<what it does say>", or has no source

**Open**
6. <question>: <what is known>, and what would settle it

**Clashes**
7. "<quote>" (<source>) against "<quote>" (<source>). Which holds?

**Guides**
Ran: <guide>, <guide>
Skipped: <guide> — <reason>
Skipped: <guide>, <guide> — <one reason, when it is the same for both>

**From others**
- <comment or issue link>: <what it says>. Not acted on.

Reply "yes" to confirm the settled lines, or by number with a correction. After a yes, type `/spec`.
```

- One numbering runs through Settled, Unconfirmed, Open and Clashes, so a reply can name any line.
- Each source is the user's words, a file with its line, or a guide's result with its mark. A line with none of these is Unconfirmed, never Settled.
- A cited file that does not bear out the line makes it Unconfirmed, with what the file does say.
- Every one of the seven guides appears once, under Ran or Skipped: `challenge-goal`, `follow-code`, `search-history`, `interview`, `architecture`, `system-design`, `module-design`.
- A small change gets a short recap: a few lines under Settled, and the guides.
- From a reopened draft, mark each line that came from it, so that what this session added shows.
