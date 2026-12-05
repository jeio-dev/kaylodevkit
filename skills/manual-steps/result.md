# Result format

Two forms. Leave out a part with nothing in it.

## After writing the script

```
**Script:** <path>, saved outside Git (<why that place>). Run it yourself: <command>. Claude has not run it.
**Steps**
1. <what to open and do> -> <value> -> <where it goes, or "no place: plain action"> (secret | public)
   Source: <file and line | docs passage, date read, version | unconfirmed: what to look at>

**Checked before handing over**
- Syntax: <how> | not checked: <why>
- Every value has a place: yes | <gap>
- Every CI name is used by a CI file: yes | <name that is not>

**Unconfirmed:** <each step marked so, and what to look at>
**Left to Claude, not in the script:** <steps Claude did or will do> | none
**Questions:** <only what the project could not answer>

When you have run it, say so and the results get checked.
```

## After the user's run

```
**Ran:** <script path>, as the user said: "<their words>"

**Results**
| Result | Where | Seen how | Mark |
|---|---|---|---|
| <what the step should leave> | <env file name, CI secret, page> | <count of lines, name in a listing, harmless call> | set / not set / not checked |

**Not checked, and why**
- <result>: <the reason, such as "needs a call to the provider with the key">. To check it yourself: <command that prints nothing secret> | none

**Left for you:** <what to repeat or look at, per gap> | nothing
```

No value of a secret appears anywhere in either form, whole or in part.
