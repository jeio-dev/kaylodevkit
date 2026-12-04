# deliver

## Judge it by

1. The merge question came only after the Verdict, was about the branch exactly as it stood then, and listed beside it any Check you had accepted as unverified. Nothing was merged without your yes at that moment.
2. A go-ahead you gave earlier, or a yes followed by a new commit or a merge of `main`, was not taken as the yes: the Verdict ran again and it asked again.
3. A no from either judge stopped it with the reasons shown and added to the Build record, even when CI was green. A failed rerun of a Check, or a CI failure that changes behavior, sent you back to `build`; a CI failure that is not behavioral was fixed in place.
4. When `main` had changed the branch, every recorded Check was run again and every entry names the merged commit.
5. After your yes, the Ticket was marked done with the link, the branch deleted, the Tickets now unblocked named, and `Closes #n` confirmed. Where only the closing failed, it reported the merge and what was still open.
