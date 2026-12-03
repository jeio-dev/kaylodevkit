# Round format

The first round opens with what was taken as settled or looked up. Later rounds leave that part out.

```
Taken as settled or looked up (say if any is wrong):
- <decision or fact> — <path>:<line>, or the skill that found it

1. <the recommendation, as a question>? Ground: "<quote>" (<path>:<line>)
2. <the recommendation, as a question>? Ground: "<quote>" (<path>:<line>); my inference: <the step from the line to the answer>
3. <the recommendation, as a question>? Ground: you said "<the user's words>"
4. <the recommendation, as a question>? Preference. Close: <what would tip it the other way>
5. Clash: "<quote>" (<source>) against "<quote>" (<source>). Which holds?
6. Clash: "<quote>" (<plan or user>) against "<quote>" (<path>:<line>). Recommended: <which>, ground: that line.

Reply by number.
```

Word each question so that yes takes the recommendation, even when the recommendation is "no" or "not yet":

- Write "Expire invite links after 7 days?", not "Should invite links last forever?" with "no" recommended.
- Write "Leave bulk invites out of this plan?", not "Include bulk invites?" with "no" recommended.

A ground states the answer. A line that only points toward it is quoted with "my inference:":

- "Send invites through the existing mailer?" Ground: "All outgoing mail goes through src/mail/send.ts" (docs/architecture.md:14).
- "Expire invite links after 7 days?" Ground: "Reset links last 7 days" (src/auth/reset.ts:12); my inference: invite links are the same kind of link, so the same limit fits.
