# Setup

The signal-to-build brief is a Hermes skill. To run it on your machine you need Hermes, SuperGrok OAuth so Hermes can call `x_search` without an API key, xurl so Hermes can read your own X bookmarks, and a Telegram bot for delivery. Then you point a Friday cron at the wrapper.

## Prerequisites

- A computer Hermes can live on (laptop is fine; if you turn it off, no Friday brief)
- Telegram (you'll create a bot)
- An X account (any X subscription works; the OAuth path uses your existing login)
- A GitHub account (the brief cross-references your recent commits)

## Step 1: Hermes running

If you haven't set up Hermes yet, the easiest entry point is the episode 1 repo: [q-hermes-setup](https://github.com/kju4q/q-hermes-setup). It walks through install, Anthropic billing setup, the Telegram bot, the gateway, GitHub access, the cron, and the gotchas that aren't in the official Hermes docs.

By the end of that setup you should have:
- `hermes` on your PATH
- A Telegram chat you can talk to
- At least one skill (the Friday GitHub recap) running on a cron

If that's all working, you're ready for this one.

## Step 2: SuperGrok OAuth in Hermes

Hermes 0.14.0+ ships with `x_search` as a built-in tool that calls Grok via OAuth, using your existing X subscription. No API key, no extra billing.

```
hermes config grok login
```

Follow the OAuth flow in your browser. Approve. You should see "Grok account connected" in Hermes.

Test it:

```
hermes run "use x_search to find 3 recent posts about agent skills"
```

If that returns posts, the OAuth side is live.

## Step 3: xurl for X bookmarks

Bookmarks are the lead signal in this skill (your own curation, not an algorithm's). To read your bookmarks programmatically you need xurl plus an X developer app.

This is the one piece that does cost something. Heads up.

1. Go to [developer.x.com](https://developer.x.com) and create a project under "Pay-Per-Use." Free / Basic tiers cannot read bookmarks. Pay-Per-Use is the cheapest tier that can.
2. Load $25 in credits. **Turn auto-recharge OFF.** Bookmark reads are ~$0.001 each. $25 covers months of weekly briefs even if you read 100 bookmarks each Friday.
3. Inside the project create an app. Capture the API key, API secret, bearer token, access token, access token secret.
4. Install xurl: `brew install xurl` (or follow xurl's own install path).
5. Configure xurl with the credentials from step 3. xurl docs walk you through this.
6. Test: `xurl "/2/users/me/bookmarks"`. If you get JSON back with your bookmarks, you're good.

## Step 4: Drop the skill in

```
mkdir -p ~/.hermes/skills/signal-to-build-brief
cp SKILL.md ~/.hermes/skills/signal-to-build-brief/SKILL.md
cp run-signal-brief.sh ~/.hermes/skills/signal-to-build-brief/run-signal-brief.sh
chmod +x ~/.hermes/skills/signal-to-build-brief/run-signal-brief.sh
```

## Step 5: Tune the watch-list

Open `~/.hermes/skills/signal-to-build-brief/SKILL.md` and find the `watch_list` block. These are the X handles whose posts the broad-builder layer prioritises. Replace with handles that match what you're building. Mine are people building agents, infra, and the kind of weekend projects I'd actually try.

Tip: start with 5-7 handles. Add more as you see what the brief misses.

## Step 6: Wire the Friday cron

```
hermes schedule add signal-to-build-brief --cron "0 9 * * 5" --skill signal-to-build-brief
```

This fires every Friday at 9am local. Adjust the time to taste.

## Step 7: Test-fire

```
hermes run "run my signal brief"
```

You should get a Telegram message within 30-60 seconds with 3 or 4 repos, each with what it does, why it fits what you're building, and the one to start with.

If the voice is off, tune the prompt block in `SKILL.md`. If the repos feel random, tighten the watch-list or rebuild your bookmarks for a week.

## What happens next

Each Friday brief lands in Telegram. Reply with the one you want. The skill pulls the README + recent issues + top dependencies. It logs your pick to `notes.md`, so by next Friday it already knows what you reached for last time.

That loop is the point of the skill. It's not 80 lines of code, it's a system that compounds on itself.

## Gotchas

- **xurl credentials expire.** If your brief stops surfacing bookmarks, refresh the X dev app access tokens.
- **Grok OAuth re-auth.** If `x_search` calls start failing, run `hermes config grok login` again.
- **Cron silence is real.** If you don't get a Friday brief, check `hermes schedule list` and `hermes logs --skill signal-to-build-brief`.
- **The watch-list goes stale.** Rotate handles every month or two. Builders ship in waves; what you wanted to follow six weeks ago might not be the right signal now.
