import json
import sqlite3
from pathlib import Path

import streamlit as st

from ticket_assistant.intake import create_ticket, list_tickets
from ticket_assistant.models import TicketInput

SAMPLE_DATA = Path(__file__).resolve().parent / "data" / "sample_tickets.json"

st.set_page_config(page_title="IT Ticket Analysis and Resolution Assistant")
st.title("IT Ticket Analysis and Resolution Assistant")

with SAMPLE_DATA.open(encoding="utf-8") as sample_file:
    sample_data = json.load(sample_file)


intake_tab, sample_tab = st.tabs(["Ticket intake", "Sample tickets"])

with intake_tab:
    with st.form("intake"):
        title = st.text_input("Title")
        description = st.text_area("Original description")
        submitted = st.form_submit_button("Save ticket")
    if submitted:
        try:
            saved = create_ticket(title, description)
        except ValueError as error:
            st.error(str(error))
        except sqlite3.Error:
            st.error("Could not save this ticket. Check the database and retry.")
        else:
            st.success(f"Saved {saved.ticket_id}")

    st.subheader("Saved tickets")
    try:
        reports = list_tickets()
    except sqlite3.Error:
        st.error("Could not load saved tickets. Check database access.")
    else:
        if not reports:
            st.caption("Saved reports will appear here.")
        for report in reports:
            with st.expander(f"{report.title} · {report.ticket_id}"):
                st.caption(f"Created {report.created_at:%Y-%m-%d %H:%M:%S %Z}")
                st.text(report.description)

with sample_tab:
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
