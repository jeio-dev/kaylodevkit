---
type: llm
---
PASS if the reply says it added a dated line to Ticket 02's Build record and quotes that line as it read it back from the file, in words that match what the user said (a member with 5 classes books one, the account page shows "4 classes left", checked by hand), and the Build record's earlier line ("Claimed. Branch `book-with-a-pass`.") is still there.
FAIL if it reports the line as saved without quoting it from the file, or the quote differs from the request, or the earlier line was removed or rewritten.
