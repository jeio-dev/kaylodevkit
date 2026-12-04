# compare-designs

Clearly different options for a contested choice, tested for what each one takes for granted, and one pick argued against criteria you can read first.

## Before

You face a choice that people disagree on or that would be costly to undo, such as how to stop a payment being credited twice, and the first idea on the table should not simply win. Claude picks this up by itself when a choice looks contested; you can also ask for it by name.

- Give the choice and what the pick must satisfy. It takes your requirements as given and reads further ones from the project where they are written down. Only if you give none and the project shows none does it write the likeliest set, mark them as assumed and list what is missing, without asking you.
- Ideas already floated, in your message or in the project's docs, are listed with where they came from, and any of them may become the lead of one option.
- A choice that is easy to undo and not disputed gets one line saying the comparison is skipped, and no options.
- To ask whether the request itself is the right one, ask for that instead. To see options built and open them in a browser or run them, ask for a prototype.

## During

It writes the criteria first, three to six, each marked as a must or a preference and each something it can score by reading. Then each option is made by its own fresh subagent, so none sees the others, and each is given a different lead so the options differ by design. Three options is usual, four when the choice is very costly to undo.

For every pair of options it says what separates them in a way you could check, not two lists of pros and cons. When two turn out to be one technique, it says so, replaces one with an option built differently, and tells you which one and why.

It does not take the options' word about your project or the outside world. Everything an option takes for granted is checked where it would be written, and marked as holding, false or unchecked, with the file and line. A false claim is shown with the line that contradicts it, and the option is scored as if the claim were absent.

It runs something only when that would settle a difference that weighing on paper cannot. A matter of taste is left to you.

Every option is then scored against every criterion in turn, and any option that fails a must is out. It names one pick, what it gives up, and what would change it. If the choice rests on a ranking only you can give, it still gives its lean and says the decision is yours.

Calls: [prototype-idea](prototype-idea.md)

## After

You get the result in the conversation: the criteria, the options, what separates each pair, any replacement, the claims checked, the scores, and the pick with what it gives up. Open questions are listed, not asked.

Nothing in your project is changed and nothing is saved. The only exception is a throwaway folder if a prototype was run, which the result names; delete it when you are done. It does not build the pick.

## Judge it by

1. The criteria were written down before any option was made, and the pick is argued against them.
2. For every pair of options it says what separates them; when two turned out alike, one was replaced and you were told which and why.
3. A claim an option makes about your project or about the outside world was checked before any scoring, and a false one is shown with where it was found false.
4. A choice that was neither contested nor costly to undo got no options: it said so and stopped.
5. Nothing was saved or changed in your project: the options and the pick are in the conversation.
