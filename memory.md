# MEMORY — Mondo Startups topic researcher

Separate from `~/Desktop/AI Video Editing`. Has its own copy of the last30days skill.

## Rules
- **Every turn:** log input and output at the top of `## Log`, then commit and push (details in `CLAUDE.md`; `AGENTS.md` points other agents there).
- **Chrome first** for all YouTube research and pulls (search, channel pages, video pages, view counts, comments, transcripts).
- **vidIQ only for what Chrome can't give** (for example click-through rate, impressions, outlier scores, view history). Before spending vidIQ credits, say which data is needed and why Chrome can't get it.
- A last30days brief is a lead list, not proof. Numbers are as shown on the platform at fetch time.

## Research loop (from the Researcher chat)
1. **Scan for breakouts**: videos on the topic doing far above their channel's normal views.
2. **Demand**: is there real, current interest (search, views, comments, last30days activity)?
3. **Supply**: who has already covered it, how well, how recently.
4. **Transcript breakdown**: pull the winners' transcripts and break down how they are built.
5. **Gap and point**: what nobody has said yet, and the one point our video makes.
6. **Value check**: what the viewer walks away with; is it worth their time?

## Script scorecard (score every script)
| Field | What to record |
|---|---|
| Hook type | e.g. question, shock stat, story cold-open, contrarian claim |
| Time to the main question | seconds until the video's central question is stated |
| One-sentence point | the video's point in one sentence |
| Named sources | number of named sources (people, companies, documents) |
| What the viewer gets | the takeaway / payoff |
| Length | runtime (or word count for drafts) |
| Ending type | e.g. verdict, open question, callback, prediction |

## Current State
- last30days installed at `.claude/skills/last30days` (pinned v4.10.0, 930df75), private yt-dlp in `Tools/last30days/.venv`. `run.sh` clears yt-dlp's forced android client. No browser cookies, no API keys.
- Briefs save to `Research/last30days/`.

## Pending / Next
- Compare Mondo's low-click thumbnails with the market winners for **Adobe, Binance and Peloton** (Chrome first).

## Findings so far
- Mondo's flops are mostly **packaging failures on hot topics**, not script problems. Click-through rates: Adobe 3.1%, Binance 1.7%, AI cameras 2.1%, Peloton 3.0%.

## Log (append-only, newest first)
### 2026-12-16 01:12 UTC — Repo stays public
- Input: "No need to make private it's fine as is for now".
- Output: recorded the decision in Current State; removed the make-private item from Pending.
### 2026-12-16 01:12 UTC — First push to GitHub
- Input: user created github.com/qwazi12/mondo-startups-researcher and said "Push" after being told it is public.
- Output: merged GitHub's one-line README (unrelated history), pushed main (5ae5f55) and set tracking. Tracked files: .gitignore, AGENTS.md, CLAUDE.md, README.md, memory.md, Tools/last30days/{README.md,install.sh,run.sh}.
- Verified vs assumed: repo page loads without sign-in (HTTP 200), so it is public. Research/, the skill's code and its .venv are not tracked (git ls-files).
### 2026-12-16 01:10 UTC — Passive GitHub save + turn log rules
- Input: user asked (via another session) that this project save to GitHub passively and keep a memory.md log of inputs and outputs so any AI agent can continue.
- Output: added `CLAUDE.md` (standing rules: log each turn, commit + push each turn, Chrome first) and `AGENTS.md` (points other agents to it). Turn-based rule, no background hook.
- Verified vs assumed: committed locally; push still pending because the GitHub repo doesn't exist yet.
### 2026-12-16 00:55 UTC — Private GitHub repo (blocked)
- Input: create a private GitHub repo and push.
- Output: blocked (connector token rejected, gh not installed, browser not signed in). Remote set to qwazi12/mondo-startups-researcher.
### 2026-12-15 — Folder set up
- Created this folder; copied last30days (skill + Tools, incl. run.sh fix) from AI Video Editing and reinstalled with `Tools/last30days/install.sh`.
- Wrote research loop, scorecard and Chrome-first rule.
- Install note: the skill copy into this folder stalled once on rsync (Desktop folder; likely iCloud sync), killed and reran; second run finished in ~3 min. yt-dlp 2026.12.12.
- Test: `Tools/last30days/run.sh "Adobe subscription backlash" --quick` with a 2-subquery plan (subreddits Adobe, photoshop, graphic_design, editors, Design): ~65 s, Reddit 2 threads (49 pts, 66 comments, both r/Adobe), YouTube 2 videos (14 views, 0/2 transcripts at quick depth), Web unreachable (no key, expected). YouTube works, so the run.sh fix is in effect. Results are thin at quick depth: use default depth for real research.
- Git: local repo only, no remote yet (nothing pushed).
- Remote `origin` = github.com/qwazi12/mondo-startups-researcher (PUBLIC, by user's choice 2026-12-16: "fine as is for now"), branch `main`, tracking set. Everything pushed here is public: keep secrets and private details out.
