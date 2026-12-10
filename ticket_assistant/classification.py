"""Ticket classification entry point owned by Arun."""

from .models import TicketAnalysis, TicketInput


def classify_ticket(ticket: TicketInput) -> TicketAnalysis:
    """Classify the ticket title and description and return a shared analysis.

    Report category, subcategory, confidence, affected service, symptoms,
    exact error codes, keywords, known impact, and whether work is blocked.
    Preserve the spelling of error codes. Leave unsupported details as None
    or empty lists, using the defaults on TicketAnalysis.
    """
    raise NotImplementedError("Ticket classification is pending.")
