# Spacemacs 快捷键参考页

一个像 macOS 帮助面板那样的深色快捷键卡片页：深灰底、黄绿色的按键、白色的描述、
分区标题居中，一栏一栏排下去。数据来自一个纯文本文件，随时可以自己加。
**支持 简体 / 繁體 / English 三种语言**，页面右上角切换。

```
shortcuts/
├── spacemacs-shortcuts.txt   # ★ 唯一要改的文件：快捷键 + 三种语言的描述
├── index.html                # 页面（样式 + 解析都在里面，双击即可打开）
├── shortcuts-data.js         # 自动生成的快照，不要手改
├── build.sh                  # 改完 txt 后跑一次，重新生成上面的快照
├── regen-hant.py             # 只写了简体时，用它把「繁體」整列重算一遍
└── README.md
```

## 三种打开方式

| 方式 | 命令 | 改完 txt 后 |
| --- | --- | --- |
| 直接双击 `index.html` | — | 要跑一次 `./build.sh` 再刷新 |
| 本地服务器（推荐） | `cd shortcuts && python3 -m http.server 8000` 然后打开 <http://localhost:8000/> | 直接刷新，实时读 txt |
| 任意静态服务器 | 把整个 `shortcuts/` 目录丢上去 | 直接刷新 |

> 在 `file://` 下 Chrome / Safari / Firefox 都禁止网页读取本地 `.txt`，所以双击打开时
> 页面会退回到 `shortcuts-data.js` 这份快照。页面底部会写明当前用的是哪一种数据源。

## 语言切换

右上角 **简体 / 繁體 / English** 三个按钮：

- 选择会记在浏览器的 `localStorage` 里，下次打开还是这个语言；
- 也可以用网址参数直接指定，方便收藏：
  - <http://localhost:8000/?lang=en>
  - <http://localhost:8000/?lang=zh-Hant&q=magit>（顺便搜索 `magit`）
- 搜索框会同时匹配三种语言：在英文界面里输入「窗口」也能搜到。

繁体的生成方式 = macOS 自带的简繁转换 + 港台常用软件用词
（檔案 / 視窗 / 預設 / 設定 / 搜尋 / 快速鍵 / 貼上 / 游標 …）。
**翻译是写死在 txt 里的**，哪一条不顺眼直接在文件里改那一格就行。

新加的条目如果只写了简体（或只写了简体 + 英文），跑一次就能把整份文件的繁體列
按同一套规则补齐，风格不会新旧不一致：

```bash
./regen-hant.py --dry-run   # 先看会改哪些行
./regen-hant.py             # 确认后写回
```

## 怎么加一条快捷键

打开 `spacemacs-shortcuts.txt`，照着格式加行（三种语言用 `|` 分隔）：

```
[简体分区名 | 繁體分區名 | Section EN]
SPC + f + f | 查找并打开文件 | 尋找並開啟檔案 | Find and open a file
! 简体提示 | 繁體提示 | Tip in English
# 注释                                ← 不显示
```

- **按键永远在最左边**，三种语言的描述跟在后面。
- 只想写一种语言也行，后面的省略或留空会自动回退到简体：
  ```
  SPC + f + f | 查找并打开文件
  ```
- 按键的写法随意：`SPC + f + f`、`SPC f f`、`C-x C-f` 都行，页面原样显示。
- 描述里不要出现 `|`（它是分隔符）。
- `#` 开头是注释；但 `#` 后面直接跟 `|` 时（写作 `# | 向上搜索…`）算一条按键为 `#` 的快捷键。
- 分区顺序就是文件里的顺序，页面按多栏自动排版（窗口越窄栏数越少）。
- 搜索框会忽略空格和 `+`，所以输入 `ff` 也能搜到 `SPC + f + f`；按 `Esc` 清空。

## 内容来源

- `~/.emacs.d` 里 Spacemacs（develop）的默认键位；
- 本仓库 `./.spacemacs` 里的自定义键位（`SPC o e` 邮件 / Gnus、`SPC o j` Jira、
  `SPC o c` Claude Code、`SPC o m` magit 菜单、`SPC g B/I/o/O` blamer、`SPC b K`、
  `SPC t B` 等）；
- **Gnus 邮件标记符号**（摘要行 `O` / `A` / `!` / `.` / `*` / `#`、组列表 `K` / `Z` /
  `U` 等符号的含义，共四个分区）；
- **vim / evil 按键**（`Evil 入门`、`Evil 移动`、`Evil 删除 / 修改`、`Evil 文本对象`、
  `Evil 可视模式`、`Evil 搜索 / 替换`、`Evil 寄存器 / 宏 / 跳转`、`Evil 窗口`、
  `Evil Ex 命令`、`Evil 附加按键` 十个分区）；
- **Python 代码导航**（`]]` / `M + e` / `SPC j i` / `v ai` 那套，见下面 `ai` / `ii` 文本对象）。

其中几条是 Spacemacs 改过默认行为、或者容易记错的地方：

| 按键 | 说明 |
| --- | --- |
| `fd` | 连按 f、d 从插入模式回到 normal 模式（evil-escape），比按 Esc 顺手 |
| `gc` | 注释操作符（`gcc` 注释整行、`gc ap` 注释整段），**不是** leader 里的 `SPC g c`（那是 magit clone） |
| 可视模式下的 `s` | Spacemacs 改成了加包围符号（evil-surround），替换选区要用 `S` |
| `ai` / `ii` | evil-indent-plus 的缩进文本对象：`v ai` 选中整个函数（含 `def` 行），`ii` 只选函数体；`d ai` / `y ai` / `c ai` 直接删除 / 复制 / 修改整个函数 |
| `*` / `#` | 整词搜索光标所在的词，`n` / `N` 继续跳；不要词边界用 `g*` / `g#`；`:nohl` 取消高亮 |
| `SPC j i` | imenu（列出文件里所有函数 / 类）——**不是** `SPC m i` |
| `%` | 跳配对括号 / 引号（evil 内置的 evil-jump-item）。evil-matchit 只是被装上，没有全局启用 |
| `]]` / `[[` | 跳到下 / 上一个 `def`、`class`。走的是 Emacs 的 defun 导航，**不需要**函数之间有空行 |

另外 `gs` 开头是 evil-easymotion（`gs w` 跳单词、`gs j` 跳行），
`[` / `]` 开头是 evil-unimpaired（`] e` 下移当前行、`] SPC` 下方插空行、`] b` 下一个 buffer）。

快捷键会随 Spacemacs 版本和 layer 配置变化，最权威的永远是 Emacs 里的
`SPC h k`（which-key）和 `SPC ?`。

## 打印

页面对打印做过适配：`Cmd + P` 会输出浅色双栏版（语言按钮和搜索框不会打印），
适合打印成纸质速查表。
