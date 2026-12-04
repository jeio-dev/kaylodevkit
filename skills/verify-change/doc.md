# The Verification doc

A project's account of how to start, drive and stop its app, kept at `docs/agents/verify.md`. It is a plain doc: where a longer one already says something, it links there instead of copying.

- A monorepo has one file with a section per app.
- Use only the headings that are needed, each holding literal commands, not descriptions of them:

| Heading | Holds |
|---|---|
| Start | The commands that bring up a copy of the app on its own, including its data |
| Ready when | What shows it can be driven, such as a log line or a page that loads |
| Sign in and data | How to get a working session and test data; where credentials live, never their values |
| Drive | How to reach each kind of surface, and where the evidence goes |
| Evidence | The folder for screenshots and other files, if not the default |
| Stop | The commands that stop only what was started |
| Traps | Things that went wrong in a real run; added only when a run hit one |

## Working with it

- With no doc, the steps are worked out from the README, scripts and config, and run. When that took more than one documented command, the working steps are returned in the doc's format. A failed or missing step in an existing doc is returned the same way. The caller writes the doc on its branch and commits it.
- Where the project keeps its docs outside Git, the caller writes the doc in the main checkout's `docs/`, commits nothing and says so. A broken link there stops the work and goes to the user.
- Typed alone, offer the text and save nothing.
- A doc that has never been run end to end is a draft: say so.
- Steps written against a checkout that does not build teach wrong steps; report the broken checkout first.
