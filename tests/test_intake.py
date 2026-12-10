import os
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from streamlit.testing.v1 import AppTest

from ticket_assistant.intake import create_ticket, list_tickets


class IntakeTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.enterContext(patch.dict(os.environ, {"TICKET_DB_PATH": str(Path(tmp.name) / "tickets.db")}))

    def test_invalid_input_and_distinct_ids(self):
        with self.assertRaises(ValueError):
            create_ticket("  ", "description")
        self.assertEqual([], list_tickets())
        one = create_ticket("Login", "  Windows won't open.\nAlready rebooted.  ")
        two = create_ticket("Login", "Second report")
        self.assertNotEqual(one.ticket_id, two.ticket_id)
        self.assertEqual(list_tickets(), [two, one])
        self.assertEqual(one.created_at.utcoffset().total_seconds(), 0)

    def test_ui_submission_survives_new_session(self):
        app_path = str(Path(__file__).resolve().parents[1] / "app.py")
        app = AppTest.from_file(app_path).run()
        app.text_input[0].set_value("Windows login")
        app.text_area[0].set_value("Windows 10 Pro hangs during sign-in after reboot.")
        app.button[0].click().run()
        self.assertFalse(app.exception)
        self.assertIn(list_tickets()[0].ticket_id, app.success[0].value)
        reopened = AppTest.from_file(app_path).run()
        self.assertFalse(reopened.exception)
        self.assertEqual(reopened.text[0].value, list_tickets()[0].description)
        self.assertEqual(len(list_tickets()), 1)
