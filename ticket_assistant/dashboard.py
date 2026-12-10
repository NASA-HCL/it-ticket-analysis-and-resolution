"""Analyst review entry point owned by Aravind."""

from collections.abc import Sequence

from .models import TicketAnalysis, TicketInput
from .priority import PriorityResult
from .retrieval import RetrievedEvidence


def render_analyst_dashboard(
    ticket: TicketInput,
    analysis: TicketAnalysis,
    priority: PriorityResult,
    evidence: Sequence[RetrievedEvidence],
) -> None:
    """Render the ticket, analysis, priority rationale, and ranked evidence.

    Show the suggested next step beside its supporting sources in the analyst
    review area. Put feedback and outcome controls below that review. This
    entry point writes to the Streamlit page and returns no value.
    """
    raise NotImplementedError("The analyst dashboard is pending.")
