# Synthetic analyst database

Create a fresh database from the repository root with Python 3.11 or later. The builder runs two SQL files using the standard library and checks database integrity and foreign keys. Pick a new filename to make another copy.

    python scripts/create_demo_db.py data/local/demo.sqlite3

To inspect a copy in the existing Streamlit intake screen, set TICKET_DB_PATH to its path before launching the app. The full evidence and evaluation tables can be explored in DB Browser for SQLite. For scripts that write to SQLite, enable foreign key enforcement on each connection with `PRAGMA foreign_keys=ON`.

| Table | What one row represents |
| --- | --- |
| tickets | Original incoming title, description and UTC creation time |
| taxonomy | One allowed category/subcategory pair |
| sources | A historical ticket or approved knowledge article with symptoms, service, date, status, environment, assignment group, access group and source text |
| analyses | One analysis attempt, including input snapshot, prediction, priority, confidence, rationale and fallback decision |
| evidence | One ranked source for an attempt, its excerpt, similarity and match reason |
| recommendations | One suggested action, the evidence rank supporting it and the time it was shown |
| feedback | A review of one specific match or recommendation, with rating, note and review time |
| trials | Manual or assisted handling of a ticket, scenario, verification note and resolution time |

The source library is separate from incoming tickets. Filter access_group before searching or displaying sources. The lab-only staging example exercises this filter. The column records the intended scope; the application must enforce it. Scores and timestamps are illustrative fixtures.

## Inspect a worked example

    SELECT a.ticket_id, a.priority, e.source_id, e.excerpt, e.match_reason,
           r.action, r.recommended_at, f.rating, t.resolved_at
    FROM analyses a
    JOIN recommendations r USING (analysis_id)
    JOIN evidence e ON (e.analysis_id,e.rank)=(r.analysis_id,r.evidence_rank)
    LEFT JOIN feedback f ON (f.analysis_id,f.recommendation_no)=(r.analysis_id,r.recommendation_no)
    LEFT JOIN trials t USING (ticket_id)
    WHERE a.ticket_id='A-001';

A-001 reports VPN-408 after MFA and a retired profile. Its first match H-V01 documents a verified profile replacement. The second match H-V02 describes a gateway outage affecting multiple offices. The analyst rates the first recommendation useful and the second match incorrect. The later verified intranet connection ends the trial. A-004 exercises clarification and escalation, including a possible open duplicate with unresolved feedback.

## Timing

    SELECT * FROM mttr_by_mode ORDER BY mode;

The view calculates mean minutes from creation to verified resolution and includes attempted and resolved counts. Each mode has four fictional trials, three resolved. Replace the fictional times with observations from a separate trial database for the final evaluation. This seed contains no uploaded support records.
