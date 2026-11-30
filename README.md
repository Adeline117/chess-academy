# Personal Chess Academy

A chess training setup for personal use.

**This repository doesn't contain any chess functionality itself.** Its job is to install, configure, and launch a few existing open-source projects. The program that actually does the work is an open-source project called blunder-trainer, included here as a submodule under `components/blunder-trainer`.

## What it does

It tackles one specific problem: you keep making the same mistakes over and over (missing the opponent's threat, hanging a piece). Instead of grinding random tactics puzzles that have nothing to do with your own play, you train on your actual games.

The flow is:

1. Download your games automatically from Lichess or Chess.com
2. Analyze each game with the Stockfish engine and find the moves where you went wrong
3. Turn each of those positions into a puzzle, asking you to find the right move from that exact spot
4. Schedule the ones you got wrong for spaced-repetition review
5. Show stats on a dashboard: which mistakes are most common, whether they happen more in the opening or endgame, which time control trips you up most

Everything runs on your own machine. Nothing leaves it.

## Install

You'll need git, Node.js, and uv (a Python package manager) installed first. Then:

```bash
git clone --recursive <repo-url>   # --recursive matters: it pulls the submodule too
cd chess-academy
./setup.sh                         # installs Stockfish, Python deps, builds the frontend
```

## Usage

```bash
cp .env.example .env               # open .env and add your Lichess or Chess.com username (at least one)
./start.sh                         # start it, then open http://localhost:8000 in a browser
```

On first launch it downloads and analyzes your games in the background. This part is slow — the page shows an "analyzing" state and puzzles appear as the analysis finishes. You can watch progress on the Management page.

## What it's built from

| Name | Role | How it's included |
|---|---|---|
| blunder-trainer | The main app: downloads games, analyzes, generates puzzles, spaced repetition, stats | Already included as a submodule |
| Stockfish | The engine used to analyze positions | Installed by setup.sh |
| Lichess puzzle database | 6M+ tactics puzzles, for extra themed practice | Optional, `setup.sh --with-puzzles` downloads it |
| en-croissant | A separate desktop app for deeper game analysis and opening prep | Install it yourself if you want it, see docs |
| Maia | An engine that plays like a human, for practice games | Optional, see docs |

Each project's source, license, and details are in `docs/COMPONENTS.md`. How the whole thing fits together is in `docs/ARCHITECTURE.md`.

## Privacy

`.env` (which holds your username) and `data/` (your games and analysis results) are both in `.gitignore`, so they're never committed to GitHub. The repo is public, but your game history and personal config stay on your machine.
