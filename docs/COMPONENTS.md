# 用到的组件

每个都是独立的开源项目，这里只是引用，没改它们的源码。

## blunder-trainer

核心。拉我的 Lichess / Chess.com 对局，用 Stockfish 分析，把我走错的局面做成能反复练的题，练过的按间隔重复安排复习，还有个仪表盘看自己哪种错最多。

- 出处：https://github.com/MrLokans/chess-blunder-trainer
- 许可：AGPL-3.0，Python 写的，一直在更新
- 以子模块形式放在 components/blunder-trainer

## Stockfish

引擎，分析对局和局面都靠它。

- 出处：https://github.com/official-stockfish/Stockfish ，GPL-3.0
- 装法：brew install stockfish，装完在 /opt/homebrew/bin/stockfish

## Lichess 开放题库（可选）

六百多万道战术题，字段有 FEN、Moves、Rating、Themes 等，CC0 协议随便用。想按主题或难度练的时候用得上。

- 下载：https://database.lichess.org/lichess_db_puzzle.csv.zst
- setup.sh 加 --with-puzzles 会下到 data/ 下

## en-croissant（单独装）

一个桌面分析软件，导入对局、Stockfish 批量跑、评估曲线、开局浏览器这些都有，算是把深度分析和开局库这块现成做好了，不用自己写。

- 出处：https://github.com/franciscoBSalgueiro/en-croissant ，GPL-3.0
- 到 Releases 下 macOS 安装包

## Maia（可选）

训练出来像人一样下棋的引擎，有 1100 / 1500 / 1900 几档。拿来当陪练比 Stockfish 更贴近实战，复盘也更有参考意义。需要配 lc0 和权重文件。

- 出处：https://github.com/CSSLab/maia-chess ，GPL-3.0

## 以后自己写界面时会用到的库

jhlywa/chess.js（规则）、lichess-org/chessground（棋盘）、niklasf/python-chess（后端读 PGN、调引擎）、nmrugg/stockfish.js（浏览器里跑引擎）。现在还没到这一步。
