# Personal Chess Academy

一个给自己用的国际象棋训练系统。

**这个仓库本身不包含棋类功能的代码。** 它的作用是把几个现成的开源项目装好、配好、一键跑起来。真正干活的程序是一个叫 blunder-trainer 的开源项目，以子模块的形式放在 `components/blunder-trainer` 里。

## 它能做什么

它解决一个具体问题：下棋总是重复犯同样的错误（比如没看到对方的威胁、把棋子白白送掉）。与其在网上做一堆和自己无关的随机战术题，不如直接拿自己下过的真实对局来练。

具体流程是：

1. 从 Lichess 或 Chess.com 自动下载你下过的对局
2. 用 Stockfish 引擎逐局分析，找出你走错的那几步
3. 把每个走错的局面变成一道题，让你从那个局面重新找正确着法
4. 答错的题按间隔重复的节奏安排复习
5. 一个统计页面告诉你：哪种错误最多、在开局还是残局犯得多、什么时间控制下最容易崩

全程在你自己的电脑上跑，数据不外传。

## 安装

需要先装好 git、Node.js、以及 uv（Python 包管理器）。然后：

```bash
git clone --recursive <repo-url>   # --recursive 很重要，会把子模块一起拉下来
cd chess-academy
./setup.sh                         # 自动装 Stockfish 引擎、Python 依赖、编译前端
```

## 使用

```bash
cp .env.example .env               # 打开 .env，填上你的 Lichess 或 Chess.com 用户名（至少一个）
./start.sh                         # 启动，然后浏览器打开 http://localhost:8000
```

第一次启动后，它会在后台下载并分析你的对局。这一步比较慢，页面会显示"正在分析"，题目随着分析完成陆续出现。进度可以在网页的 Management 页看。

## 用到的开源项目

| 名字 | 作用 | 怎么来的 |
|---|---|---|
| blunder-trainer | 整套系统的主体：下载对局、分析、出错题、间隔重复、统计 | 已作为子模块放进来 |
| Stockfish | 分析棋局用的引擎 | setup.sh 自动安装 |
| Lichess 开放题库 | 六百多万道战术题，想按主题额外练时用 | setup.sh 加 `--with-puzzles` 可下载 |
| en-croissant | 单独的桌面软件，做更深度的对局分析和开局库 | 想用的话自己去装，见 docs |
| Maia | 像人一样下棋的陪练引擎 | 可选，见 docs |

每个项目的出处、许可证、详细说明在 `docs/COMPONENTS.md`。整个系统是怎么搭起来的、各部分怎么配合，在 `docs/ARCHITECTURE.md`。

## 关于隐私

`.env`（里面有你的用户名）和 `data/`（里面是你的对局和分析结果）都写进了 `.gitignore`，不会被提交到 GitHub。所以仓库虽然是公开的，但你的对局记录和个人配置始终只留在本机。
