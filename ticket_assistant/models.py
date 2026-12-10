from datetime import datetime

from pydantic import BaseModel, Field


class TicketInput(BaseModel):
    ticket_id: str
    title: str
    description: str
    created_at: datetime


class TicketAnalysis(BaseModel):
    category: str | None = None
    subcategory: str | None = None
    classification_confidence: float | None = Field(default=None, ge=0, le=1)
    affected_service: str | None = None
    symptoms: list[str] = Field(default_factory=list)
    error_codes: list[str] = Field(default_factory=list)
    keywords: list[str] = Field(default_factory=list)
    known_impact: str | None = None
    work_blocked: bool | None = None
