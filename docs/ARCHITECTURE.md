# How it's put together

## The basic idea

The things chess training needs — analyzing games, finding mistakes, making puzzles, scheduling reviews, a puzzle bank, a sparring partner — already exist as decent open-source projects. No point writing them from scratch. So the approach here is: pick a few projects that are still maintained, let each handle one part, and write a thin layer of scripts to install, configure, and launch them.

This repo is that scripts-and-notes layer. It has no chess logic of its own.

## How the parts fit

- blunder-trainer is the main app and runs the whole flow on its own: pull games from Lichess / Chess.com, call Stockfish to analyze, store the mistakes in a local SQLite database, and serve a web page where you solve puzzles and look at stats.
- Stockfish is the engine it calls.
- The Lichess puzzle database is a separate source of tactics puzzles, used when I want to drill by theme or difficulty. It's independent from the game-analysis flow above.
- en-croissant and Maia are standalone apps, not part of the automated flow — opened separately when needed.

Roughly, the data flows like this:

```
Games from Lichess / Chess.com
        │
        ▼
  blunder-trainer ──calls──► Stockfish
        │
        ▼
   Local SQLite (games, mistakes, analysis)
        │
        ▼
   Web UI (solve puzzles, view stats)
```

## Where it is right now

Game analysis and the "mistakes + spaced repetition" loop are both fully covered by blunder-trainer, so that part just works.

The further stuff — tagging mistakes to specific concepts, arranging those into a course, advancing by how well I've actually learned something — isn't built yet. I'll use this for a while first, collect some real data, see where I'm actually stuck, and then decide whether to write that layer myself on top of the existing libraries (chess.js, chessground, python-chess). No rush on it.
