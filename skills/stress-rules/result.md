# Result format

Keep the parts in this order. Leave out a part with nothing in it, except the table and the counts.

```
**Rules:** <n> found, from <where>, or none found (searched <places>)
**States:** <list> (<which are not in the request>)
**Events:** <list> (<which are not in the request>)

**Table**

| state \ event | <event 1> | <event 2> |
|---|---|---|
| <state 1> | <outcome> — rule <n> (<where agreed>); <path>:<line> | nobody decided (<catch-all path>:<line>, or no line) |
| <state 2> | <outcome> — code only, no rule; <path>:<line> | <rule outcome>; <path>:<line> / <code outcome>; <path>:<line> — disagree |

**Disagreements**
- <state> and <event>: rule <n> (<where agreed>) says <outcome>; <path>:<line> does <outcome>

**Questions**
1. <state> and <event>: <what should happen?>
2. <state> and <event>: which is right, rule <n> or <path>:<line>?
3. <word>: <what does it mean here?>

**Counts:** <cells> cells; <n> agree, <n> rule only, <n> code only, <n> disagree, <n> nobody decided
```

Write each cell in one line. A line of code is cited as `path:line`, and marked inferred when follow-code did not read it. The counts add up to the number of cells, which is the number of states times the number of events.
