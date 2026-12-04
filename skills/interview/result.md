# Result format

Keep the parts in this order. Leave out a part with nothing in it, except Settled and Open.

```
**Settled**
1. <decision>: <answer> — "<the user's words>"
2. <decision>: <answer> — <path>:<line>, the line that made the decision
3. <decision>: <answer> — "<the user's words>" [accepted recommendation; ground: <ground>]
4. <decision>: <answer> — "<the user's words>" [accepted recommendation; ground: preference]

**Looked up** (facts, not asked)
- <question>: <answer> — <path>:<line>, or the skill that found it

**Clashes**
- <what>: "<quote>" (<source>) against "<quote>" (<source>) — settled as <which>, or still open

**Open**
- <decision>: the user does not know — could be settled by: <person / trial / measurement / unknown>
- Settled decisions not confirmed by the user (fresh subagent, or the user ended early)
- <decision>: <not asked yet / waits on 2 / reopened with 3 / not recorded: define-terms or record-choice not available>

**Questions for the user** (when nothing was asked, or the user ended early)
<the round, in the format in round.md>

**Recorded**
- <glossary entry or decision record written, with path>
```

A decision appears in one part only; a fact found by a lookup goes under Looked up, never Settled. Each settled line holds what the user said, not a summary of it. List last under Settled the decisions taken on a yes to a "preference" recommendation. A decision the user did not know stays under Open, with no answer beside it.
