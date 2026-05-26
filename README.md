# q-signal-to-build

The Hermes skill that filters my X bookmarks and Grok's real-time search against my GitHub, and sends me the 3 or 4 repos worth my time every Friday.

> AI can find anything now, so the bottleneck isn't access, it's filtering. I stopped consuming feeds and built my own signal. This is the skill file, the wrapper, and the setup.

## What's in this repo

| File | What it is |
|------|------------|
| [`SKILL.md`](SKILL.md) | The annotated Hermes skill. Three layers: bookmarks lead (via xurl), Grok x_search themes and broad builder web, GitHub cross-reference. Reads top to bottom. |
| [`run-signal-brief.sh`](run-signal-brief.sh) | The wrapper script the cron job calls every Friday. Delivers the brief to Telegram. |
| [`SETUP.md`](SETUP.md) | The full step-by-step setup. Hermes, SuperGrok OAuth, xurl for X bookmarks, Telegram delivery, the Friday cron. Includes the gotchas (X dev API Pay-Per-Use project, $25 credits, auto-recharge OFF). |

## What this is for

You watched the video where I connected Grok and Hermes into one tool and built a Friday brief that learns what's worth my time. You commented SIGNAL on the post. You got sent here. This is everything I'd need to share with a friend to build the same skill.

The interesting thing isn't the brief. It's the loop. The agent logs what I pick each week, so by next Friday it already knows what I reached for last time. Read `SKILL.md` and you'll see how that loop works in 80 lines.

## How to use this

1. Get Hermes running on your machine. Setup steps and gotchas live in [`SETUP.md`](SETUP.md). Reference repo: [NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent).
2. Add SuperGrok OAuth so Hermes can call `x_search` without an API key.
3. Set up xurl with an X developer app on the Pay-Per-Use project so you can read your own bookmarks.
4. Drop `SKILL.md` into `~/.hermes/skills/signal-to-build-brief/`. Drop `run-signal-brief.sh` next to it.
5. Wire the Friday cron to call the wrapper.
6. Tune the watch-list in `SKILL.md` to the handles that match what you're building.

## Who built this

[@qendresahhoti](https://instagram.com/qendresahhoti) on Instagram, [@qbuilder](https://tiktok.com/@qbuilder) on TikTok.

If you build something on top of this, send me a DM. I read them all.

## What Hermes is

Open-source AI agent framework from Nous Research. Lives on your machine, talks to you in Telegram (or Discord, Slack, Signal, WhatsApp, email), runs scheduled jobs, remembers across sessions, can spawn subagents. Repo: [github.com/NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent).

This is episode 2 of the Hermes build-in-public series. Episode 1 is the setup repo: [q-hermes-setup](https://github.com/kju4q/q-hermes-setup).

## License

MIT. Use, modify, share. Credit appreciated, not required.
