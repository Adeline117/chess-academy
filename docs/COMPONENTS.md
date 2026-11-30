# Components

Each of these is a separate open-source project. They're only referenced here — none of their source is modified.

## blunder-trainer

The core. Pulls my Lichess / Chess.com games, analyzes them with Stockfish, turns the positions where I went wrong into puzzles I can redo, schedules the ones I miss for spaced-repetition review, and has a dashboard for seeing which mistakes I make most.

- Source: https://github.com/MrLokans/chess-blunder-trainer
- License: AGPL-3.0, written in Python, actively maintained
- Included as a submodule at components/blunder-trainer

## Stockfish

The engine. Everything that analyzes a game or position goes through it.

- Source: https://github.com/official-stockfish/Stockfish , GPL-3.0
- Install: brew install stockfish (ends up at /opt/homebrew/bin/stockfish)

## Lichess puzzle database (optional)

6M+ tactics puzzles with fields like FEN, Moves, Rating, Themes. CC0, free to use. Handy when I want to drill by theme or difficulty.

- Download: https://database.lichess.org/lichess_db_puzzle.csv.zst
- setup.sh --with-puzzles downloads it into data/

## en-croissant (install separately)

A desktop analysis app — importing games, batch Stockfish runs, evaluation graphs, an opening explorer. It covers the deeper analysis and opening-prep side, so I don't have to build that myself.

- Source: https://github.com/franciscoBSalgueiro/en-croissant , GPL-3.0
- Grab the macOS build from Releases

## Maia (optional)

An engine trained to play like a human, with 1100 / 1500 / 1900 levels. Makes for a more realistic sparring partner than Stockfish, and more useful for review. Needs lc0 and a weights file.

- Source: https://github.com/CSSLab/maia-chess , GPL-3.0

## Libraries for later, if I build my own UI

jhlywa/chess.js (rules), lichess-org/chessground (board), niklasf/python-chess (reading PGNs and talking to the engine on the backend), nmrugg/stockfish.js (running the engine in the browser). Not at that stage yet.
