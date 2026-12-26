"""Smoke tests that run without a display, admin rights, or PySide6."""

import json
import re
import subprocess
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))

from shmcontrol import __app_name__, __version__  # noqa: E402


class VersionTests(unittest.TestCase):
    def test_version_is_semver(self):
        self.assertRegex(__version__, r"^\d+\.\d+\.\d+$")
        self.assertEqual(__app_name__, "Sh.M Control")

    def test_version_consistent_everywhere(self):
        for rel in (
            "shmcontrol/config/constants.py",
            "shmcontrol/config/settings.py",
            "installer/control.iss",
        ):
            text = (ROOT / rel).read_text(encoding="utf-8")
            self.assertIn(__version__, text, rel)

    def test_main_version_flag_exits_without_gui(self):
        proc = subprocess.run(
            [sys.executable, str(ROOT / "main.py"), "--version"],
            capture_output=True,
            text=True,
            timeout=60,
        )
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertIn(f"Sh.M Control {__version__}", proc.stdout)


class DataTests(unittest.TestCase):
    def test_dns_seed_json_is_valid(self):
        data = json.loads((ROOT / "data" / "dns_servers.json").read_text(encoding="utf-8"))
        self.assertIsInstance(data, list)
        self.assertGreater(len(data), 0)

    def test_installer_files_exist(self):
        for rel in (
            "installer/control.spec",
            "installer/control.iss",
            "installer/LICENSE-FA-EN.txt",
            "installer/INFO-FA-EN.txt",
            "installer/build-linux.sh",
            "installer/build-macos.sh",
            "installer/shm-control.desktop",
            "resources/icons/app_icon.ico",
            "resources/icons/app_icon_256.png",
        ):
            self.assertTrue((ROOT / rel).exists(), rel)

    def test_gui_is_no_console(self):
        spec = (ROOT / "installer" / "control.spec").read_text(encoding="utf-8")
        self.assertRegex(spec, re.compile(r"console=False"))


if __name__ == "__main__":
    unittest.main()
