#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""从「简体」列重新生成 spacemacs-shortcuts.txt 的「繁體」列。

为什么需要它：繁体列不是手写的，而是
    macOS 自带的简繁转换（CFStringTransform）+ 港台常用软件用词
生成出来的。以后往 txt 里只写了简体（或只写了简体+英文）时，跑一次本脚本，
整份文件的繁体列就会按同一套规则补齐，不会新旧风格不一致。

用法：
    ./regen-hant.py            # 重新生成繁体列并写回
    ./regen-hant.py --dry-run  # 只看会改哪些行，不写文件

格式（本脚本只认这三种行，其余原样保留）：
    [简体 | 繁體 | English]              分区
    按键 | 简体 | 繁體 | English          快捷键
    ! 简体 | 繁體 | English              黄条
字段不足时会自动补齐：繁體=新生成，English=沿用简体。
"""
import argparse
import pathlib
import re
import subprocess
import sys
import tempfile

# --- 台湾 / 香港常用的软件用词（在字符转换之后套用，长的先替换） -------------
TW_PHRASES = [
    ("反註釋", "取消註解"), ("註釋", "註解"),
    ("選單欄", "選單列"), ("菜單", "選單"),
    ("剪貼板", "剪貼簿"),
    ("快捷鍵", "快速鍵"),
    ("緩存", "快取"),
    ("默認程序", "預設程式"), ("默認", "預設"),
    ("設置", "設定"), ("配置", "設定"),
    ("保存", "儲存"), ("另存為", "另存新檔"),
    ("打開", "開啟"), ("關掉", "關閉"),
    ("文件", "檔案"),
    ("窗口", "視窗"),
    ("只讀", "唯讀"),
    ("粘貼", "貼上"), ("剪切", "剪下"),
    ("光標", "游標"), ("選中", "選取"),
    ("撤銷窗口佈局", "復原視窗佈局"), ("撤銷", "復原"),
    ("查找", "尋找"), ("搜索", "搜尋"),
    ("跳轉", "跳至"),
    ("項目", "專案"), ("倉庫", "儲存庫"),
    ("實現", "實作"), ("引用", "參照"),
    ("變量", "變數"), ("字體", "字型"),
    ("縮進", "縮排"), ("加載", "載入"),
    ("信息", "資訊"), ("全屏", "全螢幕"),
    ("屏幕", "螢幕"), ("界面", "介面"),
    ("程序", "程式"), ("命令行", "命令列"),
    ("字符", "字元"),
    ("半屏", "半頁"), ("一屏", "一頁"),
    ("導出", "匯出"), ("導入", "匯入"),
    ("重命名", "重新命名"), ("刷新", "重新整理"),
]

SWIFT = r'''
import Foundation
var out: [String] = []
while let line = readLine(strippingNewline: false) {
    let m = NSMutableString(string: line)
    CFStringTransform(m, nil, "Simplified-Traditional" as CFString, false)
    out.append(m as String)
}
print(out.joined(), terminator: "")
'''


def to_traditional(texts):
    """用 macOS 自带的转换做字符级简繁转换，再套港台用词。"""
    with tempfile.TemporaryDirectory() as d:
        src = pathlib.Path(d, "s2t.swift")
        src.write_text(SWIFT, encoding="utf-8")
        p = subprocess.run(["swift", str(src)], input="\n".join(texts) + "\n",
                           capture_output=True, text=True)
        if p.returncode != 0:
            sys.exit("调用 swift 做简繁转换失败（本脚本依赖 macOS 自带的 Foundation）：\n" + p.stderr[-800:])
        out = p.stdout.splitlines()
    if len(out) != len(texts):
        sys.exit(f"转换结果行数不对：{len(out)} != {len(texts)}")
    res = []
    for t in out:
        t = t.replace("里", "裡")
        for a, b in TW_PHRASES:
            t = t.replace(a, b)
        res.append(t)
    return res


def parse(line):
    """返回 (kind, fields)；kind ∈ S/B/R/None"""
    s = line.strip()
    if not s or (s.startswith("#") and not re.match(r"^#\s*\|", s)):
        return None, None
    if s.startswith("[") and s.endswith("]"):
        return "S", [x.strip() for x in s[1:-1].split("|")]
    if s.startswith("!"):
        return "B", [x.strip() for x in s[1:].split("|")]
    if "|" in s:
        return "R", [x.strip() for x in s.split("|")]
    return None, None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true", help="只显示改动，不写回文件")
    ap.add_argument("--file", default=str(pathlib.Path(__file__).with_name("spacemacs-shortcuts.txt")))
    args = ap.parse_args()

    path = pathlib.Path(args.file)
    lines = path.read_text(encoding="utf-8").splitlines()

    items, hans = [], []
    for i, line in enumerate(lines):
        kind, f = parse(line)
        if kind is None:
            continue
        items.append((i, kind, f))
        hans.append(f[0] if kind in ("S", "B") else (f[1] if len(f) > 1 else ""))

    tw = to_traditional(hans)

    changed = 0
    for (i, kind, f), t in zip(items, tw):
        if kind == "S":
            new = f"[{f[0]} | {t} | {f[2] if len(f) > 2 else f[0]}]"
        elif kind == "B":
            new = f"! {f[0]} | {t} | {f[2] if len(f) > 2 else f[0]}"
        else:
            key, h = f[0], (f[1] if len(f) > 1 else "")
            eng = f[3] if len(f) > 3 else (f[2] if len(f) > 2 else h)
            new = f"{key} | {h} | {t} | {eng}"
        if new != lines[i]:
            changed += 1
            if args.dry_run and changed <= 40:
                print(f"- {lines[i][:70]}\n+ {new[:70]}")
            lines[i] = new

    print(f"{'需要修改' if args.dry_run else '已更新'} {changed} / {len(items)} 条")
    if not args.dry_run:
        path.write_text("\n".join(lines) + "\n", encoding="utf-8")
        print("写回", path)


if __name__ == "__main__":
    main()
