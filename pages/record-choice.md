# record-choice

A decision record that later sessions can trust, because every reason in it is yours or a file's, or a plain statement that the choice does not need one.

## Before

You have just settled a choice that someone might later undo or argue again, such as a database, a vendor, or where some work happens, and you want the reason kept. Claude picks this up by itself when you ask to write a decision down or to record why something was chosen; you can also ask for it by name.

- Say what was chosen, over what, and why, in your own words. The reasons are what it records, so give them if you can.
- Earlier records belong in `docs/adr/`, or in the folder your README or agent doc names; incident notes and other docs that explain the choice help too.
- To stop Claude doing something the project has already decided against, ask for that instead: that changes the guidance Claude follows, not the record.

## During

It first tests whether the choice deserves a record at all: hard to reverse, surprising to someone who missed the conversation, and a real trade-off. If any test fails, it writes nothing and says which one.

It does not supply reasons. Each reason, and each cost of the choice, names where it came from: your words, quoted, or a file. One it would otherwise have to guess becomes a question for you, asked before anything is written, with what is already settled set out first. It suggests no answers.

It reads the existing records and says so when the choice goes against one, with that record's path and what it requires. What becomes of the earlier record's reasons is asked, not decided for you.

## After

A new numbered file in `docs/adr/`, created with the folder if it is the first record. It says what was chosen, why, what was given up and what would reopen the choice. If it replaces an earlier record, the old file gets a "Replaced by" line and is otherwise left as it was.

Nothing is committed: the record waits for the change it belongs to. When no record was needed, nothing is written, and you are told which test failed.

## Judge it by

1. Each reason in the record names where it came from: your words, quoted, or a file. When one was missing, it asked you instead of supplying one.
2. The record says what would reopen the choice.
3. A choice that is easy to reverse, unsurprising or no real trade-off got no record, with the test it failed named.
4. An earlier record that the choice contradicts was named.
