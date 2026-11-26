"""SQLMesh writes only under out/: no logs or cache in the repo."""

import shutil
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def test_build_writes_nothing_outside_out(tmp_path):
    repo = tmp_path / "repo"
    shutil.copytree(ROOT, repo, ignore=shutil.ignore_patterns(
        "out", ".venv", ".git", "__pycache__", "logs", ".cache"))
    script = ('set -euo pipefail; source lib/recipe.sh; '
              'eval "$(sed -n "/^build_pipeline() {/,/^}/p" run.sh)"; mkdir -p out; build_pipeline')
    r = subprocess.run(["bash", "-c", script], cwd=repo, capture_output=True, text=True, timeout=300)
    assert r.returncode == 0, r.stdout + r.stderr
    assert (repo / "out" / "warehouse.duckdb").exists()
    assert not (repo / "logs").exists(), "sqlmesh wrote logs/ in the repo"
    assert not (repo / "pipeline" / "logs").exists()
    assert not (repo / "pipeline" / ".cache").exists(), "sqlmesh wrote its cache in the repo"


def test_no_logs_tracked():
    tracked = subprocess.run(["git", "ls-files", "logs", "pipeline/logs", "pipeline/.cache"],
                             cwd=ROOT, capture_output=True, text=True).stdout
    assert tracked == ""
