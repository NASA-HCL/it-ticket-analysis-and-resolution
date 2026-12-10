"""Create and reopen incoming tickets in the local SQLite store."""

import os
import sqlite3
from contextlib import closing
from datetime import datetime, timezone
from pathlib import Path
from uuid import uuid4

from .models import TicketInput

DEFAULT_DATABASE = Path(__file__).resolve().parents[1] / "data/local/tickets.sqlite3"


def _connect():
    path = Path(os.environ.get("TICKET_DB_PATH", DEFAULT_DATABASE))
    path.parent.mkdir(parents=True, exist_ok=True)
    connection = sqlite3.connect(path, timeout=10)
    connection.row_factory = sqlite3.Row
    connection.execute("""
        CREATE TABLE IF NOT EXISTS tickets (
            ticket_id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            description TEXT NOT NULL,
            created_at TEXT NOT NULL
        )
    """)
    return connection


def create_ticket(title: str, description: str) -> TicketInput:
    """Store the original input before returning the ticket to the analyst."""
    if not title.strip() or not description.strip():
        raise ValueError("Enter both a title and a description.")
    ticket = TicketInput(
        ticket_id=f"TKT-{uuid4().hex}",
        title=title,
        description=description,
        created_at=datetime.now(timezone.utc),
    )
    with closing(_connect()) as connection, connection:
        connection.execute(
            "INSERT INTO tickets (ticket_id, title, description, created_at) VALUES (?, ?, ?, ?)",
            (ticket.ticket_id, ticket.title, ticket.description, ticket.created_at.isoformat()),
        )
    return ticket


def list_tickets() -> list[TicketInput]:
    """Load persisted reports in descending creation order."""
    with closing(_connect()) as connection:
        rows = connection.execute(
            "SELECT ticket_id, title, description, created_at FROM tickets ORDER BY created_at DESC, ticket_id"
        )
        return [TicketInput.model_validate(dict(row)) for row in rows]
