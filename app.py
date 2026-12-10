import json
from pathlib import Path

import streamlit as st

from ticket_assistant.models import TicketInput

SAMPLE_DATA = Path(__file__).resolve().parent / "data" / "sample_tickets.json"

st.set_page_config(page_title="IT Ticket Analysis and Resolution Assistant")
st.title("IT Ticket Analysis and Resolution Assistant")

with SAMPLE_DATA.open(encoding="utf-8") as sample_file:
    sample_data = json.load(sample_file)

st.header("Synthetic sample tickets")
st.caption(sample_data["notice"])

for sample in sample_data["tickets"]:
    ticket = TicketInput.model_validate(sample)
    with st.container(border=True):
        st.subheader(f"{ticket.ticket_id} · {ticket.title}")
        st.caption(f"{ticket.created_at:%Y-%m-%d %H:%M %Z} · {sample['status']}")
        st.write(ticket.description)
        if resolution_notes := sample.get("resolution_notes"):
            st.markdown("**Resolution notes**")
            st.write(resolution_notes)
