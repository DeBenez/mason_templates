"""Tests for lockstep Mason release validation."""

from pathlib import Path
import tempfile
import unittest

from prepare_release import BRICKS, build_release_notes


class PrepareReleaseTest(unittest.TestCase):
    def setUp(self) -> None:
        self.temp_dir = tempfile.TemporaryDirectory()
        self.root = Path(self.temp_dir.name)
        for brick in BRICKS:
            brick_dir = self.root / brick
            brick_dir.mkdir()
            (brick_dir / "brick.yaml").write_text("version: 1.2.3\n", encoding="utf-8")
            (brick_dir / "CHANGELOG.md").write_text(
                "# Changelog\n\n"
                "## 1.2.3\n\n"
                "- Add a starter capability.\n\n"
                "## 1.2.2\n\n"
                "- Earlier change.\n",
                encoding="utf-8",
            )

    def tearDown(self) -> None:
        self.temp_dir.cleanup()

    def test_builds_notes_from_both_changelog_sections(self) -> None:
        notes = build_release_notes("v1.2.3", self.root)

        self.assertIn(
            "## flutter_clean_architecture\n\n- Add a starter capability.",
            notes,
        )
        self.assertIn(
            "## flutter_clean_architecture_melos\n\n- Add a starter capability.",
            notes,
        )
        self.assertNotIn("Earlier change", notes)

    def test_rejects_tag_when_brick_version_differs(self) -> None:
        (self.root / BRICKS[1] / "brick.yaml").write_text(
            "version: 1.2.2\n",
            encoding="utf-8",
        )

        with self.assertRaisesRegex(ValueError, "tag requires 1.2.3"):
            build_release_notes("v1.2.3", self.root)

    def test_rejects_tag_without_semver_shape(self) -> None:
        with self.assertRaisesRegex(ValueError, "vMAJOR.MINOR.PATCH"):
            build_release_notes("1.2.3", self.root)

    def test_rejects_missing_changelog_section(self) -> None:
        (self.root / BRICKS[1] / "CHANGELOG.md").write_text(
            "# Changelog\n\n## 1.2.2\n\n- Earlier change.\n",
            encoding="utf-8",
        )

        with self.assertRaisesRegex(ValueError, "Missing ## 1.2.3 section"):
            build_release_notes("v1.2.3", self.root)


if __name__ == "__main__":
    unittest.main()
