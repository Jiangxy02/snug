# 文档的机器检查（只由 cli/lib/gate.zsh 调；只用标准库）：
#   链接   仓库里 Markdown 的相对链接（含图片）指向的文件在、大小写一致（GitHub 区分大小写，APFS 默认不区分），
#          带锚点的锚点也在（按 GitHub 生成锚点的规则算）
#   三语   X.en.md、X.ja.md 和 X.md 的标题层级一一对应：只改了一种语言，标题就对不上
#   记忆   .memory/MEMORY.md 的索引和记忆文件一一对应，每条记忆的头信息齐全
# 每条问题打一行「位置: 说明」，有问题以 1 退出。Vendor/ 是第三方的副本，不查
from __future__ import annotations  # macOS 自带的 python3 是 3.9，不认 X | None 的写法

import html
import os
import re
import subprocess
import sys
from dataclasses import dataclass
from urllib.parse import unquote

FENCE = re.compile(r"^\s*(```|~~~)")
COMMENT = re.compile(r"<!--.*?-->", re.S)
INLINE_CODE = re.compile(r"(`+)(.+?)\1")

ATX = re.compile(r"^ {0,3}(#{1,6})[ \t]+(.*?)(?:[ \t]+#+)?[ \t]*$")
HTML_HEADING = re.compile(r"<h([1-6])\b[^>]*>(.*?)</h\1\s*>", re.I | re.S)
EXPLICIT_ID = re.compile(r"\b(?:id|name)\s*=\s*[\"']([^\"']+)[\"']")

INLINE_LINK = re.compile(r"\]\(\s*<?([^)\s>]+)>?(?:\s+(?:\"[^\"]*\"|'[^']*'))?\s*\)")
REFERENCE = re.compile(r"^ {0,3}\[[^\]]+\]:\s*<?([^\s>]+)>?")
HTML_LINK = re.compile(r"\b(?:href|src)\s*=\s*[\"']([^\"']+)[\"']", re.I)
SCHEME = re.compile(r"^[A-Za-z][A-Za-z0-9+.-]*:")

TRANSLATION = re.compile(r"^(.*)\.(en|ja)\.md$")
INDEX_LINE = re.compile(r"^- \[[^\]]+\]\(([^)\s]+\.md)\) — \S")
MEMORY_TYPES = ("user", "feedback", "project", "reference")


@dataclass(frozen=True)
class Finding:
    where: str
    message: str

    def __str__(self) -> str:
        return f"{self.where}: {self.message}"


@dataclass(frozen=True)
class Heading:
    line: int
    level: int
    title: str


def outside_fences(text: str) -> list[str]:
    """代码块和 HTML 注释换成空行，行号不变"""
    text = COMMENT.sub(lambda m: "\n" * m.group(0).count("\n"), text)
    lines, fence = [], None
    for line in text.split("\n"):
        mark = FENCE.match(line)
        if fence:
            if mark and mark.group(1) == fence:
                fence = None
            lines.append("")
        elif mark:
            fence = mark.group(1)
            lines.append("")
        else:
            lines.append(line)
    return lines


def text_of(markdown: str) -> str:
    """标题渲染出来的文字：图片没有文字，链接留文字，代码留内容，去掉标签、强调记号"""
    text = re.sub(r"!\[[^\]]*\]\([^)]*\)", "", markdown)
    text = re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", text)
    text = INLINE_CODE.sub(r"\2", text)
    text = re.sub(r"<[^>]+>", "", text)
    text = re.sub(r"\*+|~~|(?<!\w)_+|_+(?!\w)", "", text)
    return html.unescape(text).strip()


def slug(markdown: str) -> str:
    """GitHub 的锚点：小写，去掉字母、数字、下划线、连字符、空格以外的字符，空格换成连字符"""
    text = re.sub(r"[^\w\- ]", "", text_of(markdown).lower())
    return text.replace(" ", "-")


def headings(text: str) -> list[Heading]:
    lines = outside_fences(text)
    found = [Heading(number, len(m.group(1)), m.group(2))
             for number, line in enumerate(lines, 1) if (m := ATX.match(line))]
    joined = "\n".join(lines)
    found += [Heading(joined.count("\n", 0, m.start()) + 1, int(m.group(1)), m.group(2))
              for m in HTML_HEADING.finditer(joined)]
    return sorted(found, key=lambda h: h.line)


def anchors(text: str) -> set[str]:
    seen: dict[str, int] = {}
    result = set()
    for heading in headings(text):
        base = slug(heading.title)
        anchor = base if base not in seen else f"{base}-{seen[base]}"
        seen[base] = seen.get(base, 0) + 1
        result.add(anchor)
    result.update(EXPLICIT_ID.findall("\n".join(outside_fences(text))))
    return result


def link_targets(line: str) -> list[str]:
    line = INLINE_CODE.sub("", line)
    return INLINE_LINK.findall(line) + REFERENCE.findall(line) + HTML_LINK.findall(line)


def exists_exact(root: str, relative: str) -> bool:
    """逐级核对名字，大小写也要一致"""
    current = root
    for part in relative.split("/"):
        if part in ("", "."):
            continue
        if not os.path.isdir(current) or part not in os.listdir(current):
            return False
        current = os.path.join(current, part)
    return True


def read(path: str) -> str:
    with open(path, encoding="utf-8", errors="replace") as f:
        return f.read()


def check_target(root: str, path: str, text: str, target: str) -> str | None:
    if SCHEME.match(target) or target.startswith("//"):
        return None
    file_part, _, anchor = target.partition("#")
    file_part, anchor = unquote(file_part.split("?", 1)[0]), unquote(anchor)
    document = text
    if file_part:
        joined = os.path.normpath(file_part.lstrip("/") if file_part.startswith("/")
                                  else os.path.join(os.path.dirname(path), file_part))
        if joined == ".." or joined.startswith("../"):
            return None  # GitHub 网页上的路径（../../releases、../../issues）
        if not exists_exact(root, joined):
            return f"链接的文件不存在（或大小写不对）：{target}"
        full = os.path.join(root, joined)
        if not anchor or not joined.endswith(".md") or os.path.isdir(full):
            return None
        document = read(full)
    if anchor and not {anchor, anchor.lower()} & anchors(document):
        return f"锚点不存在：{target}"
    return None


def check_links(root: str, path: str, text: str) -> list[Finding]:
    return [Finding(f"{path}:{number}", problem)
            for number, line in enumerate(outside_fences(text), 1)
            for target in link_targets(line)
            if (problem := check_target(root, path, text, target))]


def describe(heading: Heading | None) -> str:
    return f"「{'#' * heading.level} {text_of(heading.title)}」" if heading else "（没有）"


def check_translations(docs: dict[str, str]) -> list[Finding]:
    found = []
    for path in sorted(docs):
        match = TRANSLATION.match(path)
        if not match:
            continue
        original = match.group(1) + ".md"
        if original not in docs:
            found.append(Finding(path, f"没有对应的原文 {original}"))
            continue
        ours, theirs = headings(docs[path]), headings(docs[original])
        for index in range(max(len(ours), len(theirs))):
            mine = ours[index] if index < len(ours) else None
            source = theirs[index] if index < len(theirs) else None
            if mine and source and mine.level == source.level:
                continue
            where = f"{path}:{mine.line}" if mine else path
            at = f"（{original}:{source.line}）" if source else ""
            found.append(Finding(where, f"标题结构和 {original} 对不上：第 {index + 1} 个标题这里是{describe(mine)}，"
                                        f"{original} 是{describe(source)}{at}"))
            break
    return found


def frontmatter(text: str) -> dict[str, str] | None:
    """记忆的头信息：顶层的 name、description，metadata 下的 type"""
    if not text.startswith("---\n"):
        return None
    end = text.find("\n---", 3)
    if end < 0:
        return None
    meta, section = {}, None
    for line in text[4:end].splitlines():
        match = re.match(r"^(\s*)([\w-]+):\s*(.*)$", line)
        if not match:
            continue
        indent, key, value = match.groups()
        value = value.strip().strip("'\"")
        if not indent:
            section = key
            meta[key] = value
        elif section == "metadata":
            meta[f"metadata.{key}"] = value
    return meta


def check_memory(index: str, files: dict[str, str]) -> list[Finding]:
    found, indexed = [], {}
    for number, line in enumerate(index.splitlines(), 1):
        if not line.strip():
            continue
        where = f".memory/MEMORY.md:{number}"
        match = INDEX_LINE.match(line)
        if not match:
            found.append(Finding(where, "索引行的格式应为「- [标题](文件.md) — 说明」"))
        elif match.group(1) not in files:
            found.append(Finding(where, f"索引指向的记忆不存在：{match.group(1)}"))
        elif match.group(1) in indexed:
            found.append(Finding(where, f"{match.group(1)} 在索引里出现了两次（第 {indexed[match.group(1)]} 行）"))
        else:
            indexed[match.group(1)] = number
    names: dict[str, str] = {}
    for name in sorted(files):
        where = f".memory/{name}"
        if name not in indexed:
            found.append(Finding(where, "没写进 .memory/MEMORY.md 的索引"))
        meta = frontmatter(files[name])
        if meta is None:
            found.append(Finding(where, "缺头信息（--- 包起来的 name、description、metadata.type）"))
            continue
        for key in ("name", "description"):
            if not meta.get(key):
                found.append(Finding(where, f"头信息缺 {key}"))
        kind = meta.get("metadata.type", "")
        if kind not in MEMORY_TYPES:
            found.append(Finding(where, f"metadata.type 应为 {'、'.join(MEMORY_TYPES)} 之一（现在：{kind or '没有'}）"))
        title = meta.get("name")
        if title and title in names:
            found.append(Finding(where, f"name「{title}」和 .memory/{names[title]} 重名"))
        elif title:
            names[title] = name
    return found


def markdown_files() -> list[str]:
    listed = subprocess.run(["git", "ls-files", "-z", "--cached", "--others", "--exclude-standard", "--", "*.md"],
                            check=True, capture_output=True, text=True).stdout.split("\0")
    return sorted(p for p in listed if p and not p.startswith("Vendor/") and os.path.isfile(p))


def main() -> int:
    docs = {path: read(path) for path in markdown_files()}
    found = [f for path, text in docs.items() for f in check_links(".", path, text)]
    found += check_translations(docs)
    if os.path.isfile(".memory/MEMORY.md"):
        memories = {name: read(os.path.join(".memory", name)) for name in os.listdir(".memory")
                    if name.endswith(".md") and name != "MEMORY.md"}
        found += check_memory(read(".memory/MEMORY.md"), memories)
    for finding in found:
        print(finding)
    return 1 if found else 0


if __name__ == "__main__":
    sys.exit(main())
