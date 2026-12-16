# last30days (research skill)

Searches the last 30 days of Reddit, YouTube, Hacker News, GitHub and (with a key) TikTok/Instagram, ranks results by real engagement, and writes a brief.
Source: github mvanhorn/last30days-skill (MIT), pinned at 930df75 (v4.10.0, 2026-12-14).

## How it is installed here
- Skill: `.claude/skills/last30days/` (project-only; Claude Code picks it up as `/last30days` in this folder). Gitignored; `install.sh` rebuilds it at the pinned commit.
- Installed as a skill, not as the plugin, so its auto-running `Stop` hook is **not** installed.
- Browser cookies: **off** (`BROWSER_CONSENT=false`, `FROM_BROWSER=off` in `~/.config/last30days/.env`). No X/Twitter, no logged-in Reddit.
- yt-dlp: private copy in `Tools/last30days/.venv`. The shared yt-dlp is left alone because the live Scrapper worker uses it.
- YouTube fix: `run.sh` clears `LAST30DAYS_YT_PLAYER_CLIENT` (the skill's forced "android" client is refused by YouTube as of 2026-12-14).
- Not installed: the setup wizard's extra CLIs (Digg, arXiv, Techmeme, News RSS, Yahoo Finance via npx), and no API keys.

## Use
- In Claude Code: `/last30days <topic>`. When running the engine by hand, use `Tools/last30days/run.sh "<topic>" ... --plan - <<'PLAN_EOF' {json} PLAN_EOF` (the engine requires a query plan when run from an agent; see `references/research-runbook.md` Step 0.75).
- Briefs save to `Research/last30days/` (gitignored: they quote third-party posts).

## Where it fits in the project
- **#1 TikTok scouting:** find which creators/videos about a format are getting engagement this month, before deep studies. TikTok and Instagram need a ScrapeCreators API key (free tier 10,000 calls, then paid); not set up.
- **Section 6 comparisons:** spot candidate videos/creators for a cohort. Candidates still get frozen before checking performance, and vidIQ/YouTube figures stay the performance source.
- Evidence rule: a last30days brief is a lead list, not proof. Engagement counts are as shown on the platform at fetch time.

## Test (2026-12-14)
`"Claude Code video editing"`, quick depth: 4/4 core sources, Reddit 3 threads, YouTube 4 videos, ~70 s. Transcripts are skipped at quick depth.
