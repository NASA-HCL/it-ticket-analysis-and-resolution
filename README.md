# IT Ticket Analysis and Resolution Assistant

This is the shared Python starter for the HCLTech hackathon project. The Streamlit app captures incoming reports in SQLite and displays synthetic cases for development. It needs no credentials or external services.

## Set up Python 3.11

Install Python 3.11 and open a terminal in the repository root. On Windows, if you use the [Python install manager](https://docs.python.org/3/using/windows.html#python-install-manager), run `py install 3.11`. On macOS or Linux, install Python 3.11 from [python.org](https://www.python.org/downloads/) or through your package manager. Make sure your installation includes the `venv` module.

### Windows PowerShell

```powershell
py -3.11 --version
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
streamlit run app.py
```

If your PowerShell execution policy blocks activation, run these commands after creating the environment.

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m streamlit run app.py
```

### macOS and Linux

```bash
python3.11 --version
python3.11 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
streamlit run app.py
```

Open the local URL shown by Streamlit, usually `http://localhost:8501`. You should see VPN, application access, and email tickets, plus a report with missing details and a resolved historical example with resolution notes. Press Ctrl+C in the terminal to stop the server.

## Shared files

- `app.py` provides the live intake form, saved reports and synthetic sample tickets.
- `ticket_assistant/models.py` defines the shared ticket input and analysis models.
- `data/sample_tickets.json` contains fictional ticket data for local development.
- `.env.example` lists settings for future LLM integration.

## Team Development

Start each feature branch from the shared starter once it is available to the team. Ticket intake is implemented. Classification, priority, retrieval and analyst review have starter interfaces for subsequent milestones.

| Owner | Files | Recommended branch |
| --- | --- | --- |
| Sreehari | `ticket_assistant/intake.py` | `feature/ticket-intake` |
| Arun | `ticket_assistant/classification.py` | `feature/ticket-classification` |
| Nav | `ticket_assistant/priority.py`, `ticket_assistant/retrieval.py` | `feature/priority-and-retrieval` |
| Aravind | `ticket_assistant/dashboard.py` | `feature/analyst-dashboard` |

### Shared example with SYN-001

Use the existing **VPN sign-in times out** ticket in `data/sample_tickets.json` as the shared input. A new report will enter through `create_ticket(title, description)`. Use the existing `SYN-001` ID when testing with the fixture.

1. Pass `SYN-001` to `classify_ticket(ticket)`. **Expected output:** `TicketAnalysis.error_codes` contains the exact string `VPN-408`, and `known_impact` records that the requester cannot reach internal tools from home. The ticket leaves the wider scope of the impact unknown.
2. Pass the same `TicketAnalysis` to `assign_priority(analysis)` and `retrieve_evidence(ticket, analysis)`. **Expected retrieval output:** a ranked result referencing resolved ticket `SYN-005`, with the excerpt “A remote worker saw VPN-408 after approving MFA.” and a match reason citing the exact `VPN-408` code and the timing after MFA approval.
3. Pass the ticket, analysis, priority result, and ranked evidence to `render_analyst_dashboard(ticket, analysis, priority, evidence)`. **Expected dashboard output:** the review area shows the suggested next step alongside the `SYN-005` reference, excerpt, and match reason. The analyst can record feedback or an outcome below the review.

## Build milestones

The [workflow checks](docs/acceptance.md) define an evidence-backed VPN example, a clarification case and an example from the supplied dataset. The [evaluation plan](evaluation/README.md) keeps unseen inputs independent of searchable cases.

## Try the intake milestone

From the repository root, launch Streamlit using the setup instructions above. Open **Ticket intake**, enter a title and description and choose **Save ticket**. Expand the report in **Saved tickets**, refresh the page and reopen it. The same ticket ID, original wording and UTC creation time should appear. The **Sample tickets** tab retains the fictional examples.

For a concrete walkthrough, adapt the Windows 10 sign-in case IT-0030 from the supplied sample. Enter “Windows 10 Pro hangs during sign-in” and describe the reboot already attempted. The app gives this incoming report its own TKT identifier. IT-0030 remains the reference to the historical support reply. Later analysis can use both IDs to explain a match.

SQLite defaults to data/local/tickets.sqlite3. Set TICKET_DB_PATH to choose another file. This milestone is intended for a local single-team demo. The saved time starts the ticket clock. Recommendation and verified resolution events belong to later milestones.

| Folder | Contents |
| --- | --- |
| ticket_assistant/ | Shared models, working intake and the starter interfaces for classification, priority, retrieval and review |
| scripts/ and data/ | Reproducible sample selection, data provenance and synthetic fixtures; see the [data guide](data/README.md) |
| evaluation/ | Held-out inputs, source labels and the evaluation plan |
| docs/ | Expected analyst behavior and acceptance examples |
| tests/ | Intake persistence and Streamlit submission checks |

Run the checks with the project environment active.

    python -m unittest discover -s tests -v

## Synthetic database

Build an eight-table SQLite demo with three evidence-backed recommendations, a fallback case and paired manual and assisted timing examples. See the [schema, setup and worked query](data/synthetic/README.md).

    python scripts/create_demo_db.py data/local/demo.sqlite3
