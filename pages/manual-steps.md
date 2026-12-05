# manual-steps

A script that walks you through the steps only you can take, each one with its source or marked unconfirmed, and afterwards a check of what the run left behind, with a list of what could not be checked.

## Before

Work is blocked on something that needs your hands, your accounts or your choice: signing in to a service, copying a key that is shown once, setting a CI secret, a one-off switch-over. Claude picks this up by itself in that situation, and also when you say you have done such steps and want them checked; you can ask for it by name too.

- Say what must be done and why, or hand it a Ticket. It reads the project for the rest (env example files, CI files and the names they refer to, lockfiles, the README, saved vendor docs) and asks only when it cannot tell what you want done.
- It is for steps that only a person can take. Anything Claude can do itself, it does and leaves out of the script.
- To get facts from a provider's docs without writing steps, ask for that instead.

## During

It writes down what each step is for and why only you can do it, then reads the project to learn, for each value the steps must produce, where you get it, where it ends up (an env file, a CI secret, a CI variable, both, or nowhere for a plain action) and whether it is secret.

Each step carries a `Source:` line: a file of the project and its line, a docs passage with the date it was read and the version it describes, or `unconfirmed`, with what you should look at. It does not guess a screen, a menu path or a command; what it cannot source, it says it does not know.

The script shows one step per screen, with a count of steps. Secrets are typed hidden and go straight to their place, never printed or logged, and nothing it captures goes back to Claude. It asks before anything that cannot be undone, one such step at a time. Running it twice is safe: a value already in place is offered again to keep, without showing a secret. A missing or signed-out tool does not stop the run: that step is listed at the end for you to do by hand.

Before handing it over, Claude reads it through and gives it a syntax check, or says it could not. It checks that every value it captures has a place to go, and that every CI secret it sets is one a CI file uses. Claude never runs the script: you do.

When you say you have run it, Claude reads the script to see what it promised and checks each result by name or by a harmless call. It never reads a secret's value: an env file is checked by a count of lines that have something after the equals sign, and CI secrets by their names in a listing, one it runs or one you saved. What needs the secret or a call to the provider, such as whether the provider accepts the key, is not checked, and is listed with the reason. It does not call the run fine while a result is empty, missing or unchecked, and it never asks you to paste a key into the chat.

It calls no other skill.

## After

The script is saved outside Git, in the main checkout's `.scratch/walkthrough/` when Git ignores it, else in a folder of your home. The result tells you where it is and how to run it, which steps are unconfirmed, and what to do next: run it, then tell Claude. It is committed under `scripts/` only if you say so.

After your run you get a table of results, each marked set, not set (with what shows it) or not checked (with why), and what is left for you: repeat a step, or look at the provider's page. Claude writes nothing into your env files and sets no secret.

## Judge it by

1. Every step of the script says where it comes from (a file and line of the project, or a docs passage with its date or version) or is marked unconfirmed for you to check; no step was filled in by guessing.
2. Secrets are typed hidden and go straight to their place, never printed or sent back to Claude; the script asks before anything that cannot be undone, and running it twice is safe, offering again the values already written.
3. Before it was handed to you it had a syntax check, every value it produces had a place to go (or none, for a plain action), every CI secret it sets is one a CI file uses, and Claude did not run it.
4. After you said you had run it, each result was checked by name or by a harmless call, never by reading a secret's value; what could not be checked was listed with the reason, and nothing unseen was called done.
5. A step Claude could do itself was not handed to you, and the script was saved outside Git unless you said to commit it.
