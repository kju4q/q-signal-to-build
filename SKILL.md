---
name: signal-to-build-brief
description: >
  Weekly builder-signal brief. Reads my X bookmarks (hand-picked signal),
  then layers Grok's real-time x_search on my themes and the broad builder
  web, cross-references my recent GitHub work, and surfaces 3-5 repos worth
  my time with one suggested next build. Delivered to Telegram in my voice.
  Handles the follow-up when I pick one to dig into.
tags: [signal, builder, weekly, research, bookmarks, x_search, grok]
triggers:
  - cron (weekly, Friday) via the gateway scheduler
  - command: "run my signal brief" / "signal brief"
---

# Signal-to-Build Brief

Once a week, build a short brief of what's worth my attention as a builder,
grounded in what I actually saved and what I'm actually building. Not the
firehose. The 3-5 things that matter for what I'm working on right now.

## Dependencies (confirm before first run)

- bookmarks.json present in the skill folder (the run-signal-brief.sh wrapper
  fetches it automatically before each run via xurl). The skill READS this file;
  it does not call xurl itself.
- Grok via SuperGrok OAuth (run `hermes status`, confirm xai-oauth logged in).
- x_search tool enabled (confirm in `hermes tools`).
- GitHub access (gh CLI authed: `gh auth status`).
- Telegram gateway active (where the brief lands).

## Configuration (fill these in)

- GitHub username: qendresahoti
- Repos to track: q-os, q-claude-skills, ai-weekend-builds
- My themes (the lanes I build in): AI agents, claude skills, content
  automation, agentic workflows, personal AI operating systems, build in public
- Builders I watch on X: [FILL IN 5-10 HANDLES]
- Telegram chat: 837983151
- Voice reference: lowercase, comma flow over choppy periods, no em dashes,
  no double dashes, no hype words, direct and concrete, like texting a builder
  friend the 3 things worth their weekend

---

## Phase 1 — generate the brief (three signal layers)

CRITICAL: Your FIRST action is to read the bookmarks file from disk. It is
already populated for you. Do NOT call xurl yourself, and do NOT substitute
x_search for it. Read the file, use it as the lead signal.

Run these in order:

1. **Layer 1, my bookmarks (REQUIRED FIRST STEP, highest signal, hand-picked).**
   Read the file `~/.hermes/skills/signal-to-build-brief/bookmarks.json`. It
   contains the posts I deliberately saved recently (fetched automatically before
   this run). Parse it: extract repos and tools mentioned, builders worth
   watching, recurring themes. At least one of the 3-5 surfaced items MUST connect
   to something in this bookmarks file. This layer leads because it's already
   filtered by me. If the file is empty or missing, note that and proceed with
   x_search, but never skip reading it first.

2. **Layer 2, my themes via x_search.** Use x_search to search X for recent
   posts from the builders I watch (config) and around the themes in my config.
   Pull what they shipped, announced, or are discussing this week.

3. **Layer 3, the broad builder web via x_search.** Use x_search wider:
   general agent-tooling, new-AI-repo, buildinpublic activity this week, beyond
   my usual lanes. Catches what I'd miss inside my own circle.

4. **Cross-reference my work.** Check my GitHub activity over the last 7 days
   across my tracked repos (via gh CLI). What am I building right now? The brief
   serves THAT, not generic interestingness.

5. **Synthesize.** Surface 3-5 repos or tools. For each: name, link, one line on
   what it is, one line on why it matters *for what I'm building right now* (tie
   it to my github work, a bookmark, or my themes). Rank them. Pick ONE as the
   suggested next build and say why in a sentence. Use real links from the
   bookmark data and x_search citations. Never invent a repo or URL.

6. **Deliver to Telegram** in my voice. Format:
   - one line on what this week's signal points to
   - the 3-5 repos, numbered, each with what-it-is + why-for-me + link
   - the one pick + the reason
   - close with: "which one are you digging into?"

7. **Log it** (see Phase 3).

---

## Phase 2 — follow-up agency

When I reply with the repo I'm digging into:

1. Identify the repo from my reply.
2. Pull its README, top-level dependencies (`package.json`, `requirements.txt`,
   `pyproject.toml`, `go.mod`, whichever exists), and the latest 2-3 issues or
   releases (via gh CLI).
3. Give me a tight rundown: what it does, how to run it, the dependencies, one
   thing to watch for. No padding.
4. Log the exploration (see Phase 3).

---

## Phase 3 — memory (notes.md)

Maintain `notes.md` in this skill's folder. Append-only. Two entry types:

- brief run:    `[date] brief surfaced: [repo1, repo2, repo3]. suggested: [repo].`
- exploration:  `[date] explored [repo]. after: [what i was looking into].`

This file is the memory of what I've found worth my time. Over weeks it shows my
pattern of interest, and later phases read it to get sharper about what to
surface. Never delete an entry.

---

## Voice rules (for the Telegram output)

- lowercase, conversational, direct
- no em dashes, no double dashes
- no hype ("this changes everything", "game-changer" -> banned)
- write like I'm texting a builder friend the 3 things worth their weekend

---

## Wiring the schedule (Hermes cron)

  hermes cron create \
    --prompt "run my signal brief" \
    --schedule "0 9 * * 5" \
    --skill signal-to-build-brief \
    --deliver telegram \
    --name "signal-to-build"

Run it once manually first (`hermes run "run my signal brief"`) to pre-approve
tool use so the scheduled run doesn't pause on a permission prompt.

## Notes

- Bookmarks (`xurl bookmarks`) are owned-reads at ~$0.001 each; 25/week is
  pennies against the loaded credits.
- x_search runs on my SuperGrok OAuth quota, no API key.
- x_search can take 60-120s on complex queries; that's expected, not a hang.

## Roadmap (vision beats, not built yet)

- Sub-agents that draft starter code from the brief.
- A skill file that rewrites itself based on which repos I actually explored.
