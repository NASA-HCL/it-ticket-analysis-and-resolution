"""Create a new SQLite file containing only fictional IT support examples."""
import argparse
import os
import sqlite3
import tempfile
from contextlib import closing
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPTS = ROOT / "data/synthetic"


def create_database(destination):
    destination.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=destination.parent) as scratch:
        built = Path(scratch) / "demo.sqlite3"
        with closing(sqlite3.connect(built)) as db:
            db.executescript((SCRIPTS / "schema.sql").read_text(encoding="utf-8"))
            db.executescript((SCRIPTS / "seed.sql").read_text(encoding="utf-8"))
            if db.execute("PRAGMA integrity_check").fetchone() != ("ok",) or db.execute("PRAGMA foreign_key_check").fetchone():
                raise ValueError("Demo database failed integrity checks")
        # Publish the complete file atomically, refusing an existing destination.
        os.link(built, destination)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", nargs="?", type=Path, default=ROOT / "data/local/demo.sqlite3")
    args = parser.parse_args()
    try:
        create_database(args.output)
    except FileExistsError:
        parser.exit(1, f"A database already exists at {args.output}. Choose a fresh output path.\n")
    print(args.output)
