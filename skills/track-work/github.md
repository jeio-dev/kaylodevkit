# GitHub Issues

A Spec is one issue, and its Tickets are sub-issues of it, with blockers as native blocking links. A Survey is one issue the same way, and its Questions are its sub-issues. `gh` 2.104.0 makes both directly, with `--parent` and `--blocked-by` on `gh issue create`, and `--add-sub-issue` and `--add-blocked-by` on `gh issue edit`. Give `-R <owner>/<repo>` only when the checkout is not the project.

## Before the first write

- A GitHub remote exists, and `gh auth status` shows a logged-in account that `gh repo view` can use from inside the checkout. If not, stop and say which is missing.
- In a fork, `gh` may point at the parent repository. Check what `gh repo view --json nameWithOwner` names against what the tracker doc says before the first create of the run; if it is not the project's, return it as a question.
- The labels the statuses need (`clarify`, `delegate`, `hands-on`, or the names in `docs/agents/triage-labels.md`) exist in the repository. Create a missing one with `gh label create`, and say so. A Survey also needs `survey`, and its Questions `question` and one label for the kind (`talk-it-through`, `try-it`, `look-it-up`, `chore`). Make no other label.

## Operations

- **Read**: `gh issue view <n> --json number,title,body,state,stateReason,labels,assignees,author,blockedBy,parent,subIssues,url,updatedAt`, and the comments with `--json comments`. Each comment's author and URL come with it. Compare each author with the logged-in account (`gh api user -q .login`): any other is information, marked so in the result.
- **Save a Spec**: `gh issue create --title <title> --body-file <file> --label clarify`. **Publish**: set the label to `delegate` (`gh issue edit <n> --remove-label clarify --add-label delegate`) and the body to the full Spec. **Reopen**: the reverse, and `gh issue reopen` if it was closed.
- **Amend**: take the body fresh from `gh issue view`, change the part, add the dated entry under Amendments, and save it with `gh issue edit <n> --body-file <file>`. A Ticket's reason goes in its Build record.
- **Publish Tickets**: create the blockers first, so that real numbers exist; give each Ticket `--parent <spec>`, `--label delegate` or `hands-on`, and `--blocked-by <numbers>`. Write cross-references with real numbers, never placeholders. Search the Spec's sub-issues for the title before creating, so a rerun makes none twice.
- **List unblocked**: the Spec's `subIssues`, those open with the label `delegate` and no assignee, whose every `blockedBy` issue is closed as completed. Look up each blocker with `gh issue view <n> --json state,stateReason`; a list of open issues alone hides closed ones. A blocker closed as not planned still blocks.
- **Claim**: `gh issue edit <n> --add-assignee @me` as the first write, then the first Build record comment. An issue already assigned to someone else is not claimed.
- **Build record**: one comment on the Ticket, starting with the line `## Build record`. Find it among the comments and keep its id: the number after `issuecomment-` in its URL. Change it with `gh api -X PATCH repos/<owner>/<repo>/issues/comments/<id> -F body=@<file>`, the file holding the body fetched just now plus the new entry. `gh issue comment --edit-last` may hit another comment, so it is not used. When the body would grow past what a comment holds, start a second comment that begins `## Build record (continued)` and say so in the first.
- **Done or declined**: the pull request body says `Closes #<n>` for each finished Ticket, so a merge closes it as completed; check with `gh issue view <n> --json state,stateReason` and, if still open, close it as the caller asks. Closing an issue that is already closed drops the comment sent with it, so look at the state first: an open one takes `gh issue close <n> --reason completed --comment <text>` (`--reason "not planned"` for declined), a closed one takes the note with `gh issue comment <n>`. The Spec is closed after its last Ticket, and not because its Tickets were only published.
- **Create a Survey**: `gh issue create --title "Survey: <title>" --body-file <file> --label clarify --label survey`, the body being the Survey shape in [formats.md](formats.md). Search for a Survey with that title first and return it if there is one.
- **Add Questions**: search the Survey's sub-issues for the title first. Create each with `--parent <survey>`, `--label delegate` (or as given), `--label question` and its kind label; the body holds the Question shape without the `Kind:` line, since the label says it. First pass: no blockers, and "Rests on" with titles only. Second pass, once every number exists: `gh issue edit <n> --add-blocked-by <numbers>`, and the body's "Rests on" rewritten with `#<number>` links, taking the body fresh.
- **List the open Questions**: as for Tickets, from the Survey's `subIssues`: open, label `delegate`, no assignee, every `blockedBy` issue closed as completed. Look each blocker up; one closed as not planned still blocks. Sort by number.
- **Claim a Question**: `gh issue edit <n> --add-assignee @me` as the first write. Already assigned to someone else: not claimed.
- **Record an answer**: edit the Question's body, its Answer section, from the body taken fresh; close it as completed after looking at its state (the rule under Done or declined), read it back; then edit the Survey's body, adding the line under Fixed with `#<number>` as the link, taken fresh, and read the Survey back.
- **Mark a Fixed line replaced** and **Move a Question to Out of scope**: the same edits as in [formats.md](formats.md), on the Survey's body and the Question's, each taken fresh; a Question moved out of scope is closed as not planned.
- **List the unanswered Questions resting on a line**: the Survey's `subIssues` that are open, whose "Rests on" names the line's Question by `#<number>` or its gist.

## Read back

After each write, view the issue again with `gh issue view <n> --json body,title,labels,assignees,state,stateReason,blockedBy,parent`, and for a Build record, the comment fetched by its id. A recorded answer is two views, the Question and the Survey; blockers wired in the second pass are checked on each Question. Every other line under Fixed in the Survey stays word for word. Compare the changed part with what was meant, word for word; check the rest of the body and the earlier Build record entries against what was there before; check labels, assignee, state and links. Quote the changed text as read.

A failed `gh` call, or a call that failed partway (an issue made but a link not): put the text in a file outside the repository, such as in the system temp folder, and give its path. Name what exists on GitHub now, with links, and what is missing, and stop. The rerun looks for what exists before adding.

## The user's edits

The issue body may have been changed in the browser. Always take the body fresh just before saving, and apply only the Kit's part to that version; never save a body fetched earlier. If the user's text sits on the part to change, write nothing, show both texts, and ask which stands.
