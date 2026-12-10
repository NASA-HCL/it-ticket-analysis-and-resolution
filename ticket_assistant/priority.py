"""Ticket priority entry point owned by Nav."""

from pydantic import BaseModel

from .models import TicketAnalysis


class PriorityResult(BaseModel):
    """Assigned priority and the impact-and-urgency rationale."""

    priority: str
    rationale: str


def assign_priority(analysis: TicketAnalysis) -> PriorityResult:
    """Use the ticket analysis to return a priority and explain impact and urgency."""
    raise NotImplementedError("Ticket priority assignment is pending.")
