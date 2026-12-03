# prototype-idea

Throwaway code that answers one question by trying it, with a plain list of what it faked and what that leaves unanswered.

## Before

You have a question that arguing will not settle, such as whether a layout works with your real content, how long something takes, or whether an approach copes with an awkward input, and trying it would be quicker. Claude picks this up by itself when running something is faster than debating it; you can also ask for it by name.

- Type the question as you would ask a colleague. If you give several, it takes the first and lists the rest for later.
- A whole application is not a question. Narrow it to the one thing in doubt.
- To find out why existing code misbehaves, or to weigh designs on paper, ask for that instead. It is also no use once the design is agreed.
- Nothing needs to exist beforehand, but real content in the project (data, fields, screens) makes the answer worth more.

## During

It states your question in one sentence before writing any code, and says whether it is about how something looks or how it behaves.

It builds the smallest thing that can settle it: for a look, a single page you open by double-click with two or three options that differ in structure; for a behavior, a short script that prints what happened. The code goes in its own folder, every file is marked throwaway, and no existing file in your project is changed. It uses no tests or polish.

It does not take its own answer on trust. It runs the thing where it can and reports what it saw. Where it cannot run or view it, it says so and tells you what to open and what to look for, and the answer stays open. If another input or amount of data could flip the answer, it says which.

When the question is a matter of taste, it asks you nothing and does not pick for you. It shows what each option does and leaves the judging to you.

It calls no other skill.

## After

You get the result in the conversation: the question, where the files are and how to start them, what was tried and seen, and the answer, or what you are to judge. It then lists everything that was faked (data, services, timing, errors, scale) and, for each, what stays open because of it. Any further questions it found are listed, not built.

The only things left behind are the throwaway folder and the result. Delete the folder when you are done; nothing in your project depends on it.

## Judge it by

1. One question was stated before any code; a second question became a second prototype.
2. The code was marked throwaway and kept apart: nothing in the project was changed to use it.
3. The result listed what was faked and, for each, what stays open because of it.
4. When the answer was a matter of taste, it was left to you to judge.
