# YouTube Agent Skills for OpenAI Codex

Eleven native **OpenAI Codex** skills that run a YouTube channel end-to-end — ported cleanly from [`Jakeschincariol/youtube-agent-skill`](https://github.com/Jakeschincariol/youtube-agent-skill) (MIT) with full Codex `agents/openai.yaml` metadata, `$yt-*` invocation syntax, `~/.codex/youtube/voice.md` support, and Windows/UTF-8 hardened Python tools.

**Nothing gets published until you do it.** These skills write and analyze. You upload.

## Quick Install

### Windows (PowerShell)
```powershell
git clone https://github.com/LevXDev/youtube-agent-codex-skill.git
cd youtube-agent-codex-skill
.\install.ps1
```

### macOS / Linux
```bash
git clone https://github.com/LevXDev/youtube-agent-codex-skill.git
cd youtube-agent-codex-skill
bash ./install.sh
```

This installs all 11 `yt-*` skills into `~/.codex/skills/` and initializes a starter voice profile at `~/.codex/youtube/voice.md`.

Then fill out `~/.codex/youtube/voice.md`, or paste three transcripts of your own videos into Codex and ask it to write `~/.codex/youtube/voice.md` for you.

## The Eleven Codex Skills

Invoke any skill explicitly with `$skill-name` in Codex (or let Codex auto-trigger it from your prompt):

| Skill | What it does |
| --- | --- |
| `$yt-script` | Turns one idea into 5 scored hooks from [21 formulas](skills/yt-script/hooks.json) and a full spoken script with `[ON SCREEN: ...]` retention beats. |
| `$yt-package` | Lints title + thumbnail as a single pairing for desktop/mobile truncation, duplication, and vagueness. |
| `$yt-edit` | Turns `.srt`, `.vtt`, or Whisper `.json` transcripts into a timecoded dead-air, filler, and retake cut list. |
| `$yt-comment` | Triages comments into Questions, Corrections, Praise, and Bait, drafts replies in your voice, and picks one to pin. |
| `$yt-plan` | Builds a realistic upload week (one anchor, one cheap video, three Shorts) sized to your real hours. |
| `$yt-viral` | Ranks niche videos by multiple over each channel's own median and identifies title formulas. |
| `$yt-retention` | Reads a YouTube Studio retention CSV export to find hook leaks, cliffs (paired with transcript), and middle slide. |
| `$yt-shorts` | Finds self-contained 20–55s Shorts inside a long video transcript and writes fresh scored opening hooks. |
| `$yt-seo` | Writes above-the-fold descriptions, concise tags, and tests the top 3 target search queries. |
| `$yt-chapters` | Generates YouTube-valid chapter timestamps (`00:00`, 3+ chapters, ≥10s each) from transcripts. |
| `$yt-audit` | Audits a channel end-to-end and returns the single highest-impact fix to make this week. |

## The Six Zero-Dependency Python Tools

All 6 scripts run on stock Python 3 (Windows, macOS, and Linux, UTF-8 safe):

```powershell
python "$env:USERPROFILE\.codex\skills\yt-script\hookscore.py" --hook "one line"
python "$env:USERPROFILE\.codex\skills\yt-package\title.py" --title "..." --thumb "AI RAN IT"
python "$env:USERPROFILE\.codex\skills\yt-edit\deadair.py" transcript.srt
python "$env:USERPROFILE\.codex\skills\yt-chapters\chapters.py" transcript.srt
python "$env:USERPROFILE\.codex\skills\yt-retention\retention.py" retention.csv --duration 600
python "$env:USERPROFILE\.codex\skills\yt-viral\swipe.py" collected.json --min 2.0
```

## License & Attribution

MIT License — based on [`Jakeschincariol/youtube-agent-skill`](https://github.com/Jakeschincariol/youtube-agent-skill) (see [`LICENSE`](LICENSE)).
