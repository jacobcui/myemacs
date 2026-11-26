#!/usr/bin/env bash
#
# 把 spacemacs-shortcuts.txt 打包成 shortcuts-data.js。
#
# 为什么需要它：直接双击 index.html 时（file:// 协议），浏览器不允许页面读取
# 本地的 .txt 文件，所以用这份快照兜底。改完 txt 后跑一次本脚本即可。
# 如果用 `python3 -m http.server` 打开页面，则不需要本脚本（直接读 txt）。
#
# 用法：  ./build.sh
#
set -euo pipefail

cd "$(dirname "$0")"

if [[ ! -f spacemacs-shortcuts.txt ]]; then
  echo "找不到 spacemacs-shortcuts.txt" >&2
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "需要 python3 来生成快照。也可以跳过快照，改用：" >&2
  echo "    python3 -m http.server 8000    # 然后在浏览器打开 http://localhost:8000/" >&2
  exit 1
fi

python3 - <<'PY'
import json
import pathlib

src = pathlib.Path("spacemacs-shortcuts.txt")
out = pathlib.Path("shortcuts-data.js")
text = src.read_text(encoding="utf-8")

header = (
    "/* 自动生成，请勿手改。\n"
    " * 来源：spacemacs-shortcuts.txt（改完请运行 ./build.sh 重新生成）。\n"
    " * 用途：双击 index.html（file:// 协议）时浏览器读不到本地 txt，用这份快照兜底。\n"
    " */\n"
)
out.write_text(
    header + "window.__SHORTCUTS_TEXT__ = " + json.dumps(text, ensure_ascii=False) + ";\n",
    encoding="utf-8",
)
print(f"已生成 {out}（{out.stat().st_size} 字节，来自 {src}）")
PY
