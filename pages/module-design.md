# module-design

A proposed interface for one part of your project, with every real caller rewritten against it in the reply, what each caller must still know, and the places where checks can meet the part without reaching inside.

## Before

The shape of one part's interface is in question: everything that uses it repeats the same handful of calls, or the checks around it break whenever it changes, and you want that settled before anyone changes code. Claude picks this up by itself when an interface's shape is in question; you can also ask for it by name.

- Name the part. If you name several, or a whole system, it takes the one whose interface is in question and says which it left; if it cannot tell, it returns that as an open question.
- Callers are found in your project's files. Something a roadmap, a plan or a note says will use the part later is listed as planned and not counted.
- If nothing uses the part yet, it says so and takes the callers from your Spec or, failing that, from your request. If neither names one, it makes none up: it shapes the part from its own job, rewrites nothing and lists the missing callers as an open question.
- To decide which parts should exist, or who owns which data, ask for that instead: this shapes the interface of one part.

## During

It finds every real caller, looking beyond calls by name: names built at run time, scripts run by hand, jobs, other tools that read what the part writes, and code further down the line that relies on its timing. Each is given a file and line.

For each caller it writes what that caller has to do or know today: the pieces it calls and in what order, what it sets up and keeps between calls, how it handles failure, and what it reads that the part wrote. From these it notes what every caller repeats and where callers differ.

It then writes the proposed interface out: names, arguments, what comes back, rules of order, how it fails and what must be configured. It judges the shape by what a caller must learn for what it gets, not by how big the inside is. If two or more shapes would fit and the callers' needs pull them apart, it asks for a comparison once and carries on from its pick; when one shape clearly wins it does not.

Every real caller is rewritten against the proposal, in the reply and not in your code, with its failure handling and anything it keeps carried over. Under each is what that caller must still know about the part's insides, or "nothing" with the reason. A caller it does not rewrite is named with the reason. If a caller still needs much, it goes back and reshapes once.

It names the seams, which are the places where a check can meet the part without reaching inside it. For each it says what stands behind it in a check, what a check there catches and what it misses. Stand-ins go only at the outer edge: outside services, the clock, randomness, and sometimes the database or file system. For each existing check that reaches inside, it says what becomes of it. It does not edit those checks.

It asks you nothing: an open question comes back in its result.

Calls: [compare-designs](compare-designs.md)

## After

You get the result in the conversation: the callers found and the planned ones left uncounted, what callers must know today, the proposed interface, each caller rewritten with what it must still know, the callers left out, which of today's pieces would go afterwards, the seams, and any open questions. Typed alone, it reports there and stops; when Claude called it, the result goes back to the work that asked.

Nothing in your project is created, changed or saved, and the change itself is not made.

## Judge it by

1. The proposed interface is written out concretely, and the callers need fewer steps than they do now.
2. Every real caller was found in your project and rewritten against the proposal in the reply; one left out is named with the reason, and no caller was made up from a plan or a guess.
3. For each rewritten caller it says what that caller must still know about the part's insides.
4. It names where checks can meet the part without reaching inside it.
5. Nothing in your code was changed; with no caller yet, it said so and took callers from your request.
