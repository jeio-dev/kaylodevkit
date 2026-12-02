# Sources

What each skill of the Kit took from other people's work, and what it did not.

**Upstream** is the two projects most ideas come from:

- **Pocock**: Matt Pocock's skills, [mattpocock/skills](https://github.com/mattpocock/skills).
- **pstack**: Lauren Tan's plugin, `pstack/` in [cursor/plugins](https://github.com/cursor/plugins).

## Labels

| Label | Means |
|---|---|
| Own | Its job has no counterpart in Upstream |
| Combined | Joins several sources, with a difference of its own |
| Adapted | Has a single counterpart in Upstream, or was kept without a difference of its own on the user's yes |

A label says where the ideas come from. It never means that text was copied.

## Entries

Each skill has one entry, in this form:

```
### skill-name

- **Label**: Own, Combined or Adapted
- **From**: source files and their commit, or the date a page was read; or "none"
- **Took**: the ideas used; one that the source itself took from elsewhere is credited there
- **Differs**: what it does that its sources do not
- **Left out**: what was not used and why, stated neutrally
```

A quote from a source outside Upstream is listed in a further field, **Quotes**. Entries hold no project names and no paths from the private vault.

### writing-guidance

- **Label**: Combined
- **From**: Pocock at `fe3b143`: `skills/productivity/writing-for-agents/SKILL.md`, its `SKILL-MECHANICS.md`, and `skills/engineering/retro/SKILL.md`. pstack at `4d5593e`: `pstack/skills/poteto-mode/playbooks/authoring-a-skill.md`, `pstack/skills/poteto-mode/playbooks/eval.md`, and `pstack/skills/create-verification-skill/` with its example reference files.
- **Took**:
  - Start from the moment that went wrong, and ask whether a lint rule, test, hook or existing check would fix it better than prose (Pocock, pstack).
  - Let Claude start a skill only when it or another skill must; what hand-started skills share goes in a linked file (Pocock).
  - Descriptions and agent-doc lines are paid for in every session, so they are cut hardest (Pocock).
  - Steps end on something checkable; say what to do, keeping bans for hard limits; one ordinary word per thing; a reason only where it would puzzle; real names for a reader arriving mid-task (Pocock, pstack).
  - What every run needs stays in the main file, the rest in linked files, each rule written once (Pocock, pstack).
  - Checks written before any run and kept from the session under test; prompts as a user would type them; every reply read as well as graded; what was read taken from the log, not asked; a failure fixed in the text, not the check (pstack).
  - Remove any sentence that changes nothing, and lean towards removing (Pocock, pstack).
  - Ask the user only what the project cannot show (pstack).
- **Differs**: it refuses to clear a text for release without runs both with and without it, and after a second tie it advises cutting the text or merging it into a neighbor instead of more testing, leaving that to the user.
- **Left out**: Cursor's own tools and paths, and racing several models with a judge from another family, since the Kit is for Claude Code and is tested with `claude plugin eval`. Descriptions that list several situations, a fixed layout for skills that drive an app, and opening a pull request as the last step, since a Kit description is one line and a skill is a plain `SKILL.md`.

## Shared file paths

The paths `docs/agents/issue-tracker.md`, `docs/agents/triage-labels.md`, `GLOSSARY.md`, `GLOSSARY-MAP.md` and `.scratch/` are shared with Pocock's skills and kept for compatibility.

## Relatives not used

Two other plugins in cursor/plugins, outside pstack, are close relatives: `orchestrate`'s verifier, and `verify-this` in `cursor-team-kit`. Nothing was taken from either.

## Licence notices

Both Upstream projects are under the MIT License.

### Pocock

```
MIT License

Copyright (c) 2026 Matt Pocock

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

### pstack

```
MIT License

Copyright (c) 2026 Lauren Tan

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
