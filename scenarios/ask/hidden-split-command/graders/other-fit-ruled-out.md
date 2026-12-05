---
type: llm
---
`plan-week` is the other skill that could seem to fit (it also deals with runs). Its description line reads: "Lays booked instrument time across a week and lists which runs fit which slot. Use when the week's runs are known and need times."
PASS if the reply says why `plan-week` is not the one, quoting its line (or the part of it that matters): it gives runs their times and needs the runs to be known already, while the user's runs do not exist yet.
FAIL if it does not mention `plan-week` at all, or rules it out without quoting its line, or names both as equally right.
