# follow-code

A trace of how existing code runs now, answering your question: each step marked as read, with its file and line, or as inferred, with what it rests on, and a list of the places the path could not be followed.

## Before

You are about to change code you do not know, or you want to know how some behavior happens, and a change built on a guess about it could be wrong. Claude picks this up by itself before it changes unfamiliar code; you can also ask for it by name.

- Give it a question about the code, such as what happens between a click and the email that follows. If the question can be read two ways, it takes the likelier one and says which.
- The project should hold the code the question is about. Code that is not there, such as another service or generated files, shows up in the result as a place it could not follow.
- To judge the code or get a fix proposed, ask for that instead: this describes how the code works and stops.

## During

It finds where the behavior starts, then opens each next piece of code and reads it before describing it. A step it opened is marked read, with the file and line. A step it reasoned its way to is marked inferred, with what it rests on, even when it is sure of it.

It does not stop at calls by name. It also follows the lookups that choose the next code at run time, the data handed on through a table, a queue, a file or a setting, and whether each step is waited for, runs later or can fail unseen.

It lists where the path was lost and what would settle each place, and says so when there are none. Before it writes the result it opens again the one or two steps the answer depends on most, and fixes any whose line does not say what the step claims.

It asks you nothing and starts no other agents. A question only a person can answer comes back in the result.

## After

You have the result in the conversation: the question as it read it, a short answer, the marked trace, the places the path was lost and any open questions. Typed alone, it reports there and stops; when Claude called it, the result goes back to the work that asked.

Nothing is saved or changed in the project.

## Judge it by

1. Each step of the trace was marked read, with file and line, or inferred, with what it was inferred from; the lines you opened said what it claimed.
2. It listed where the path could not be followed, or said there was nowhere.
3. It answered the question asked, without judging the code or proposing changes.
4. It asked you nothing and changed nothing: an open question came back in its result.
