# Mondo Startups topic researcher

Separate from `~/Desktop/AI Video Editing`. Read `memory.md` first, before anything else.

## Standing rules (every turn, without being asked)
1. **Log every turn in `memory.md`.** At the end of each turn, add an entry at the top of `## Log` (newest first, append-only; never rewrite old entries):
   ```
   ### YYYY-MM-DD HH:MM UTC — <headline>
   - Input: <what the user asked, short quote or summary>
   - Output: <what was done or answered, key numbers, files changed>
   - Verified vs assumed: <what was checked, what wasn't>
   ```
   Keep `## Current State` and `## Pending / Next` current, so any AI agent can pick up and continue from `memory.md` alone.
2. **Save to GitHub after every turn.** After logging, commit and push: `git add -A && git commit -m "<turn headline>" && git push origin main`. Remote: `github.com/qwazi12/mondo-startups-researcher` (PUBLIC by user choice: never push secrets or private details). Until that repo exists, commit locally and note "push pending" in the log.
   - Before committing, check `git status`: never commit downloaded research (`Research/`), the skill's own code (`.claude/skills/last30days/`), `Tools/last30days/.venv/`, secrets or `.env` files. `.gitignore` covers these; verify with `git ls-files`, not by reading `.gitignore`.
   - If a push fails, say so in the reply and in the log; don't retry silently.
3. **Chrome first** for all YouTube research and pulls. vidIQ only for what Chrome can't give; before spending vidIQ credits, say which data and why Chrome can't get it.
4. A last30days brief is a lead list, not proof.

## Tools
- last30days: `/last30days <topic>`, or `Tools/last30days/run.sh "<topic>" ... --plan -` (see `Tools/last30days/README.md`). Reinstall with `Tools/last30days/install.sh`.
