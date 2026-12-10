import os
import sqlite3
import tempfile
import unittest
from contextlib import closing
from pathlib import Path
from unittest.mock import patch

from scripts.create_demo_db import create_database
from ticket_assistant.intake import create_ticket, list_tickets


class DemoDatabaseTests(unittest.TestCase):
    def test_seed_and_intake_share_schema(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "demo.sqlite3"
            create_database(path)
            with self.assertRaises(FileExistsError):
                create_database(path)
            with patch.dict(os.environ, {"TICKET_DB_PATH": str(path)}):
                new = create_ticket("VPN timeout", "VPN-408 after MFA.")
                self.assertIn(new, list_tickets())

            with closing(sqlite3.connect(path)) as db:
                db.execute("PRAGMA foreign_keys=ON")
                self.assertEqual(db.execute("PRAGMA foreign_key_check").fetchall(), [])
                self.assertEqual(db.execute("SELECT * FROM mttr_by_mode ORDER BY mode").fetchall(),
                                 [("assisted", 4, 3, 12.0), ("manual", 4, 3, 21.0)])
                trace = db.execute("""
                    SELECT a.ticket_id, e.source_id, f.rating FROM recommendations r
                    JOIN analyses a USING (analysis_id)
                    JOIN evidence e ON (e.analysis_id,e.rank)=(r.analysis_id,r.evidence_rank)
                    JOIN feedback f USING (analysis_id,recommendation_no)
                    ORDER BY a.ticket_id
                """).fetchall()
                self.assertEqual(trace, [("A-001","H-V01","useful"), ("A-002","H-P01","useful"),
                                         ("A-003","H-M01","useful")])
                with self.assertRaises(sqlite3.IntegrityError):
                    db.execute("INSERT INTO recommendations VALUES ('RUN-05',1,1,'Use this fix','2026-11-04T09:10:00Z')")
                with self.assertRaises(sqlite3.IntegrityError):
                    db.execute("UPDATE trials SET resolved_at='2000-01-01',verification_note='ok' WHERE ticket_id='A-004'")
