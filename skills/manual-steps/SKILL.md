---
name: manual-steps
description: Writes a script that walks the user through steps only a person can take (signing in to a service, copying a key, setting a CI secret, a one-off switch-over), with each step's source named or marked unconfirmed; then, once the user says they ran it, checks each result without seeing a secret and lists what could not be checked. Use when work is blocked on something only the user can do, or when the user says they have done such steps and wants them checked. Not for anything Claude can do itself.
---

# Manual steps

Steps only a person can take are usually typed into the chat, where they scroll away, and afterwards nobody looks whether they were done right. Two things go wrong with them: a step written from memory sends the person to a screen that is not there, and a key that was made but never saved passes unnoticed. This skill writes the steps as a script the user runs, and after the run looks at what the run should have left behind.

The steps: $ARGUMENTS

This skill writes files as its job: the script, and nothing else. Claude never runs the script; the user does. It is for steps that need the user's hands, accounts or choice. If Claude can do a step with the tools it has, it does it, and the step does not go in the script.

Two jobs follow, by where things stand:

- **Nothing written yet**: steps 1 to 6.
- **The user says they ran it**: step 7. Find the script first; with none, say so and offer steps 1 to 6.

## 1. Take in what must be done

Take it from the request, from the Ticket or caller that handed it over, or from the user's words. Write down, per item, what it is for and why only a person can do it: an account sign-in, a secret that is shown once, a click in a dashboard Claude cannot reach, a switch-over the user must decide, or a manual test.

Drop each item Claude can do itself, and do it or leave it to the caller. If every item is Claude's, write no script and say so.

Ends when each remaining item has its purpose and its reason, or the result says nothing here needs a person.

## 2. Read the project before writing a step

Read what the project already says: the environment example files and compose files, every CI file and each secret or variable name it refers to, framework config, lockfiles, the README, and any saved vendor docs. A name in a CI file is a value some step must produce. A version in a lockfile or config is the version the docs must be read for.

For each value the steps must produce, settle three things:

- where the person gets it (the screen or command);
- where it ends up: a local env file, a CI secret, a CI variable, both, or nowhere because the step is a plain action. Public values go to variables, sensitive ones to secrets;
- whether it is secret.

A change that is done once, not set up, is written as the state now, the state wanted, and each action between them that cannot be undone.

Ask nothing the project answers. If the goal is unclear, ask one question and stop (in a fresh subagent, return it). Everything else that is unknown is marked unconfirmed in step 3, not asked.

Ends when every value has its source, its place or "none", and its secrecy, and the steps are in an order that works.

## 3. Name the source of every step

Each step in the script carries a `Source:` line:

- a file of the project and its line, such as the line of an env example or a CI file;
- a passage of the provider's docs, with the date it was read and the version it describes, the version taken from the project's own files; or
- `unconfirmed`, with what the user should look at to confirm it.

A step is never filled in by guessing. If the screen, the menu path or the command is not known from a source, say what is known (for example "the keys page of the dashboard") and mark the rest unconfirmed. Do not invent a click, a button name or a flag. Docs saved in the project count with their saved date; with no docs at hand and no way to read them, every provider-side detail is unconfirmed.

Ends when no step lacks a `Source:` line, and each unconfirmed one says what to look at.

## 4. Write the script

One step per screen, shown as "Step 2 of 5". Each step says what to open, what to do there, what value it yields and where that goes, and its source. Open or print the page before asking for the value from it, so nobody pastes something they were not sent to fetch.

Rules for the code:

- **Secrets** are read hidden and written straight to their place. They are never printed, logged, put on a command line (pipe them in instead) or written into any file Git tracks. Nothing the script captures goes back to Claude.
- **Env file writes** replace an existing line rather than add a second, keep the file's permissions, create a new file readable by its owner only, and quote the value so spaces, hashes, dollar signs and quotes survive.
- **Before anything that cannot be undone**, ask, one such step at a time, so each is decided on its own.
- **Run twice safely.** A value already in place is offered again to keep by pressing Enter, without showing a secret's value. Stopping anywhere and starting over costs nothing.
- **A tool that is missing or not signed in** (such as the one that sets CI secrets) does not stop the run: that step warns and is listed in the closing summary for the person to do by hand.
- **Plain failure.** A prompt that reaches end of input fails, not loops. The whole body sits in one function that runs after the file is read, so editing the file while it runs breaks nothing. Opening a page tries what the system has and falls back to printing the address.
- **Ends with a summary** of what was written and what was skipped, by name and never by value, and a line telling the user to say when they have run it.

Ends when the script covers every step from step 2, in order.

## 5. Check it before handing it over

Do not run it: it opens pages and waits for a person. Read it through instead.

- **Syntax**: run the shell's own syntax check, and a linter if one is installed. With no way to run commands, say the syntax is unchecked.
- **Destinations**: every value the script captures lands where step 2 said, and each captured value has a place (or "none" for a plain action).
- **CI names**: every CI secret or variable the script sets is one a CI file really uses. A name no CI file refers to is removed, or reported as a gap.
- **Sources**: every step still has its `Source:` line.

Make the file executable. Fix what fails, then check again.

Ends when each of the four holds, or the result says which could not be checked.

## 6. Save it and hand it over

Save it outside Git: in `.scratch/walkthrough/<topic>.sh` of the main checkout when that folder is ignored by Git (check, do not assume), else in a folder of the user's home that Git never sees, and say which. Commit it under `scripts/` only if the user says so, and then with a README pointer, because the next person needs the same path. Change no other file.

Tell the user how to run it, which steps are unconfirmed, and that they should say when it is done so the results can be looked at.

Ends when the file is saved and the result is written.

## 7. After the run

The user says they ran it. Read the script, which lists what it promised, then check each result by name or by a harmless call. Never read a secret's value: do not open the env file, do not print a matching line, do not ask the user to paste a key into the chat.

- **A value in an env file**: count the lines for that name that have something after the equals sign, with a search that returns only the count (a count mode, or `grep -c`), never the line. A count of 1 means set, 0 means empty or missing. The count shows no value, and neither does the report.
- **A CI secret or variable**: its name in the list the CI tool gives, which shows names only. Run the listing if you can; otherwise read a listing the user saved (look in the script's folder) or ask them to save one there. Compare with every name the script sets.
- **A call to a service**: only a harmless one that needs no secret and changes nothing, and only where a source says it is harmless.
- **A plain action** (signed in, a page clicked through): the user's word is all there is, unless a name or a harmless call shows it.

What cannot be seen without the secret or a call to the provider (the provider accepts the key, the endpoint is registered and answers) is not checked. List each with the reason and, where one exists, a command the user can run themselves, which reads the secret from its place and prints nothing of it.

Report each result as set, not set (with what shows it) or not checked (with why). Never call something done that was not seen, and never call the whole run fine while any result is empty, missing or unchecked. For a gap, name the step that should have set it and what shows it, then tell the user what to do: run that step again (the script is safe to run twice) or look at the provider's page. Write nothing into the env file, and set no secret.

Ends when every result the script promised has one of the three marks, with how it was seen.

## The result

Write it in the format in [result.md](result.md) and return it.

- Typed alone, report in the conversation and stop.
- Called by another skill, hand the result back to it. It owns what happens next.
- In a fresh subagent, ask the user nothing and launch no reviewers or other agents; open questions go in the result.
