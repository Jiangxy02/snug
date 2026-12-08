# cli/tools/redlines.py 的单测：snug dev check 会跑
#   python3 -B -m unittest discover -s cli/tools -p 'test_*.py'
# 样本照真实写法造：别家 AI 工具的尾注、合并外部 PR 时给人署名的尾注、日志里的路径和版本号
import unittest

import redlines


def wheres(findings):
    return [f.where for f in findings]


class TextTests(unittest.TestCase):
    def scan(self, text, path="docs/x.md"):
        return redlines.scan_text(path, text)

    def test_clean(self):
        text = "# 标题\n\n连接 `127.0.0.1:21116`，示例服务器 203.0.113.5、198.51.100.7。\n"
        self.assertEqual(self.scan(text), [])

    def test_ai_trailer(self):
        found = self.scan("说明\n\nCo-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>\n")
        self.assertEqual(wheres(found), ["docs/x.md:3"])

    def test_human_trailer_allowed(self):
        """合并外部 PR 时给作者署名（#57、#61）不是 AI 标识"""
        self.assertEqual(self.scan("合并 PR #57\n\nCo-authored-by: rangerTao <someone@example.com>\n"), [])

    def test_generated_footer(self):
        found = self.scan("正文\n\n\U0001F916 Generated with [Claude Code](https://claude.com/claude-code)\n")
        self.assertEqual(wheres(found), ["docs/x.md:3"])

    def test_generated_in_prose_allowed(self):
        """规则本身写着这几个词（AGENTS.md 红线 1），不在行首的不算尾注"""
        self.assertEqual(self.scan('1. **禁止出现 AI 标识**：不得出现 `Co-Authored-By`、"Generated with" 类尾注\n'), [])

    def test_robot_emoji(self):
        self.assertEqual(wheres(self.scan("好了 \U0001F916\n")), ["docs/x.md:1"])

    def test_local_paths(self):
        text = "\n".join([
            "日志在 /Users/alice/Library/Logs/Snug.log",
            "草稿 /private/tmp/claude-501/x",
            "临时 /var/folders/ab/cd/T/x",
            "服务器上 /home/bob/rustdesk",
        ])
        self.assertEqual(wheres(self.scan(text)), ["docs/x.md:1", "docs/x.md:2", "docs/x.md:3", "docs/x.md:4"])

    def test_placeholder_paths_allowed(self):
        text = "样本 /Users/someone/x、/Users/Shared/y、~/Library/Logs、/tmp/out、/private/var/db、https://a.com/Users/b"
        self.assertEqual(self.scan(text), [])

    def test_public_ip(self):
        found = self.scan("服务器 8.8.4.4:21116，局域网 192.168.1.5，代理 198.18.0.1，回环 127.0.0.1。\n")
        self.assertEqual(len(found), 1)
        self.assertIn("8.8.4.4", found[0].message)

    def test_ip_at_sentence_end(self):
        self.assertEqual(len(self.scan("地址是 8.8.4.4。\n地址是 8.8.4.4.\n")), 2)

    def test_version_like_allowed(self):
        """四段版本号长得像 IP：登记过的放过，五段的不是 IP"""
        self.assertEqual(self.scan("安卓端 4.3.9.2，样本 2.0.1.4，构建 1.7.8.2026.1201，越界 300.1.1.1\n"), [])

    def test_key_shapes(self):
        text = "\n".join([
            "-----BEGIN PUBLIC KEY-----",
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGq server",
            "key=Ab3dEfGhIjKlMnOpQrStUvWxYz0123456789AbCdEfG=",  # gitleaks:allow（编的样本）
        ])
        self.assertEqual(wheres(self.scan(text)), ["docs/x.md:1", "docs/x.md:2", "docs/x.md:3"])

    def test_base64_needs_mixed_case_and_digits(self):
        """43 个字母加等号的长标识符不当成公钥"""
        self.assertEqual(self.scan("abcdefghijklmnopqrstuvwxyzabcdefghijklmnopq=\n"), [])

    def test_rule_files_skipped(self):
        self.assertEqual(redlines.scan_text("cli/tools/test_redlines.py", "Co-Authored-By: Claude\n"), [])


class SizeTests(unittest.TestCase):
    def test_footage_and_large(self):
        found = redlines.scan_sizes([
            ("footage/raw/a.mov", 10),
            ("Assets/AppIcon/AppIcon.icns", 1_310_830),
            ("docs/demo.gif", 5 * 1024 * 1024),
        ])
        self.assertEqual(wheres(found), ["footage/raw/a.mov", "docs/demo.gif"])


class CommitTests(unittest.TestCase):
    def test_ai_marks(self):
        found = redlines.scan_commit("1a2b3c4", "修复撤屏\n\n说明\n\nCo-Authored-By: Claude <noreply@anthropic.com>\n")
        self.assertEqual(len(found), 1)
        self.assertIn("1a2b3c4", found[0].where)
        self.assertIn("修复撤屏", found[0].where)

    def test_other_tools(self):
        for trailer in ["Co-authored-by: Copilot <copilot@github.com>",
                        "Co-authored-by: Cursor Agent <cursoragent@cursor.com>",
                        "Co-authored-by: OpenAI Codex <codex@openai.com>"]:
            with self.subTest(trailer):
                self.assertEqual(len(redlines.scan_commit("abc", f"改动\n\n{trailer}\n")), 1)

    def test_human_coauthor(self):
        self.assertEqual(redlines.scan_commit("abc", "合并 PR #61\n\nCo-authored-by: rangerTao <someone@example.com>\n"), [])

    def test_parse_log(self):
        log = "aaa1111\x1f第一\n\n正文\n\x1e\nbbb2222\x1f第二\n\x1e\n"
        self.assertEqual(redlines.parse_log(log), [("aaa1111", "第一\n\n正文\n"), ("bbb2222", "第二\n")])


if __name__ == "__main__":
    unittest.main()
