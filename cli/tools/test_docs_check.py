# cli/tools/docs_check.py 的单测：snug dev check 会跑
#   python3 -B -m unittest discover -s cli/tools -p 'test_docs_check.py'
# 文档样本照仓库里的写法造：中文标题、HTML 标题、徽章、代码块里的示例链接、GitHub 网页上的相对路径
import os
import tempfile
import unittest

import docs_check


def wheres(findings):
    return [f.where for f in findings]


class SlugTests(unittest.TestCase):
    def test_github_rules(self):
        self.assertEqual(docs_check.slug("连接判定"), "连接判定")
        self.assertEqual(docs_check.slug("Build & Run"), "build--run")
        self.assertEqual(docs_check.slug("手势（单指、双指）"), "手势单指双指")
        self.assertEqual(docs_check.slug("`snug dev check` 门禁"), "snug-dev-check-门禁")
        self.assertEqual(docs_check.slug("看 [接入指南](docs/remotes) 🚀"), "看-接入指南-")

    def test_duplicates_numbered(self):
        text = "# 安装\n\n## 安装\n\n<h2>安装</h2>\n"
        self.assertEqual(docs_check.anchors(text), {"安装", "安装-1", "安装-2"})

    def test_explicit_ids(self):
        self.assertIn("faq", docs_check.anchors('<a id="faq"></a>\n'))


class LinkTests(unittest.TestCase):
    def setUp(self):
        self.root = tempfile.mkdtemp()
        for path, text in {
            "README.md": "# Snug\n\n## 安装\n",
            "docs/guide/limitations.md": "# 已知限制\n\n## 桌面模式\n",
            "docs/remotes/README.md": "# 接入\n",
            "Assets/AppIcon/AppIcon-1024.png": "",
        }.items():
            full = os.path.join(self.root, path)
            os.makedirs(os.path.dirname(full), exist_ok=True)
            with open(full, "w", encoding="utf-8") as f:
                f.write(text)

    def check(self, path, text):
        return docs_check.check_links(self.root, path, text)

    def test_good_links(self):
        text = "\n".join([
            "[限制](docs/guide/limitations.md#桌面模式)、[接入](docs/remotes/)、[本页](#安装)",
            '<img src="Assets/AppIcon/AppIcon-1024.png" width="96">',
            "[![图标](Assets/AppIcon/AppIcon-1024.png)](README.md)",
            "[限制]: docs/guide/limitations.md",
            "[发布页](../../releases/latest)、[外链](https://example.com/x.md)、[信](mailto:a@b.c)",
            "[编码](docs/guide/limitations.md#%E6%A1%8C%E9%9D%A2%E6%A8%A1%E5%BC%8F)",
        ])
        self.assertEqual(self.check("README.md", "# Snug\n\n## 安装\n" + text), [])

    def test_relative_to_file(self):
        self.assertEqual(self.check("docs/guide/x.md", "[上一级](../remotes/README.md)、[根](/README.md#安装)\n"), [])

    def test_missing_file(self):
        found = self.check("README.md", "第一行\n[旧路径](docs/remote/README.md)\n")
        self.assertEqual(wheres(found), ["README.md:2"])

    def test_missing_anchor(self):
        found = self.check("README.md", "[限制](docs/guide/limitations.md#触摸模式)\n[本页](#没有)\n")
        self.assertEqual(wheres(found), ["README.md:1", "README.md:2"])

    def test_code_ignored(self):
        text = "```\n[示例](no/such.md)\n```\n\n用 `[x](no/such.md)` 写链接\n<!-- [注释](no/such.md) -->\n"
        self.assertEqual(self.check("README.md", text), [])


class TranslationTests(unittest.TestCase):
    def test_same_structure(self):
        docs = {"README.md": "# Snug\n## 安装\n<h3>从源码</h3>\n",
                "README.en.md": "# Snug\n## Install\n<h3>From source</h3>\n"}
        self.assertEqual(docs_check.check_translations(docs), [])

    def test_mismatch_reported_at_first_difference(self):
        docs = {"README.md": "# Snug\n## 安装\n### 从源码\n## 致谢\n",
                "README.ja.md": "# Snug\n## インストール\n## 謝辞\n"}
        found = docs_check.check_translations(docs)
        self.assertEqual(wheres(found), ["README.ja.md:3"])
        self.assertIn("从源码", found[0].message)

    def test_missing_original(self):
        found = docs_check.check_translations({"docs/a.en.md": "# A\n"})
        self.assertEqual(wheres(found), ["docs/a.en.md"])


MEMORY = """---
name: project-cli
description: 命令行
metadata:
  type: project
---

正文
"""


class MemoryTests(unittest.TestCase):
    def test_consistent(self):
        files = {"project-cli.md": MEMORY}
        index = "- [命令行](project-cli.md) — snug <分组> <命令>\n"
        self.assertEqual(docs_check.check_memory(index, files), [])

    def test_index_and_files_out_of_sync(self):
        files = {"project-cli.md": MEMORY, "project-new.md": MEMORY.replace("project-cli", "project-new")}
        index = "- [命令行](project-cli.md) — 说明\n- [旧的](project-old.md) — 说明\n随手写的一行\n"
        found = docs_check.check_memory(index, files)
        self.assertEqual(sorted(wheres(found)), [".memory/MEMORY.md:2", ".memory/MEMORY.md:3", ".memory/project-new.md"])

    def test_frontmatter(self):
        files = {"a.md": "正文\n",
                 "b.md": MEMORY.replace("project-cli", "b").replace("  type: project", "  type: idea"),
                 "c.md": MEMORY.replace("project-cli", "c").replace("description: 命令行\n", "")}
        index = "".join(f"- [{n}]({n}) — 说明\n" for n in files)
        self.assertEqual(sorted(wheres(docs_check.check_memory(index, files))),
                         [".memory/a.md", ".memory/b.md", ".memory/c.md"])

    def test_duplicate_names(self):
        files = {"a.md": MEMORY, "b.md": MEMORY}
        index = "- [a](a.md) — 说明\n- [b](b.md) — 说明\n"
        self.assertEqual(wheres(docs_check.check_memory(index, files)), [".memory/b.md"])


if __name__ == "__main__":
    unittest.main()
