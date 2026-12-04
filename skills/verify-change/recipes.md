# Recipes by kind of app

Each recipe says how to reach the surface and what to keep. A project's own harness or script is used before any of these.

| Kind of app | Drive it with | Keep |
|---|---|---|
| Web page or app | A real browser if one is available; else plain HTTP requests for the page and its forms. Find elements by label, data attribute or route, not by position on screen | The route taken, the state after each step, and a description of what is on screen |
| Service or endpoint | HTTP requests from the command line | Request, status, the body (trimmed), and what the service stored |
| Command line tool | The actual command, with its real arguments, in a fresh shell | The command, its exit status, its output |
| Text interface | A terminal session that can send keys and read the screen, such as a detached `tmux` session | The keys sent and the screen read back |
| Library | A short script that imports it the way a user's project does, by its public entry point | The script and what it printed |
| Background job or queue | Trigger it the way production would, then read its effect from the place the effect lands | The trigger, and the effect read from a second place |
| Migration or parser | Feed it a stored input, then read the result back and compare it with what was expected | Input, output, and the difference, if any |
| Storage | Write through the surface, then read through another route | Both the write and the read |
| Speed | Run each side several times, alternating them, on the same data | The median and the range for each side; a gap smaller than the spread between runs counts as no gap |
| Desktop or mobile app | The device or simulator the Verification doc names | If none is available, the Check could not run, with the steps to run |
| Kit skill | `scripts/scenarios <skill>`, not this skill | Not applicable here |

## Habits that hold for all of them

- Start from a blank data folder, so that what a new user meets is what is run.
- Stable handles beat screen coordinates.
- A missing, irrelevant file that blocks start-up may be made as clearly marked scaffolding and removed afterwards.
- Mocks are acceptable only where the production system already isolates the outside party.
- If you keep writing the same throwaway click-through script, say so in the result: the project may want a small repeatable tool, with seeded data and one command to bring the environment up.
