"""Ticket evidence retrieval entry point owned by Nav."""

from typing import Literal

from pydantic import BaseModel

from .models import TicketAnalysis, TicketInput


class RetrievedEvidence(BaseModel):
    """A reference to an open or resolved ticket with supporting text."""

    source_id: str
    source_status: Literal["open", "resolved"]
    excerpt: str
    match_reason: str


def retrieve_evidence(
    ticket: TicketInput, analysis: TicketAnalysis
) -> list[RetrievedEvidence]:
    """Use ticket text and analysis, including exact error codes, to rank sources.

    Return possible open duplicates and relevant resolved cases in descending
    relevance. Exclude the input ticket and return an empty list if none match.
    """
    raise NotImplementedError("Ticket evidence retrieval is pending.")
