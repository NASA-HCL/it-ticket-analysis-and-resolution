PRAGMA foreign_keys = ON;

-- The four intake columns match ticket_assistant.intake.create_ticket.
CREATE TABLE tickets (
    ticket_id TEXT PRIMARY KEY NOT NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    created_at TEXT NOT NULL CHECK (julianday(created_at) IS NOT NULL)
);

CREATE TABLE taxonomy (
    class_id TEXT PRIMARY KEY NOT NULL,
    category TEXT NOT NULL,
    subcategory TEXT NOT NULL,
    UNIQUE (category, subcategory)
);

-- Both historical tickets and approved articles can carry attributable evidence.
CREATE TABLE sources (
    source_id TEXT PRIMARY KEY NOT NULL,
    kind TEXT NOT NULL CHECK (kind IN ('ticket', 'article')),
    status TEXT NOT NULL,
    title TEXT NOT NULL,
    description TEXT NOT NULL,
    symptoms TEXT NOT NULL,
    service TEXT NOT NULL,
    environment TEXT NOT NULL,
    assignment_group TEXT NOT NULL,
    access_group TEXT NOT NULL,
    class_id TEXT NOT NULL REFERENCES taxonomy,
    priority TEXT NOT NULL CHECK (priority IN ('P1','P2','P3','P4')),
    created_at TEXT NOT NULL CHECK (julianday(created_at) IS NOT NULL),
    resolution_text TEXT,
    CHECK ((kind='ticket' AND status IN ('open','resolved')) OR
           (kind='article' AND status='approved')),
    CHECK ((status='open' AND resolution_text IS NULL) OR
           (status!='open' AND length(trim(resolution_text))>0 AND resolution_text IS NOT NULL))
);

CREATE TABLE analyses (
    analysis_id TEXT PRIMARY KEY NOT NULL,
    ticket_id TEXT NOT NULL REFERENCES tickets,
    input_snapshot TEXT NOT NULL,
    analyzed_at TEXT NOT NULL CHECK (julianday(analyzed_at) IS NOT NULL),
    class_id TEXT REFERENCES taxonomy,
    priority TEXT CHECK (priority IN ('P1','P2','P3','P4')),
    confidence REAL NOT NULL CHECK (confidence BETWEEN 0 AND 1),
    classification_reason TEXT NOT NULL,
    disposition TEXT NOT NULL CHECK (disposition IN ('recommend','clarify','escalate')),
    fallback_reason TEXT,
    CHECK (disposition='recommend' OR (fallback_reason IS NOT NULL AND length(trim(fallback_reason))>0))
);

CREATE TABLE evidence (
    analysis_id TEXT NOT NULL REFERENCES analyses,
    rank INTEGER NOT NULL CHECK (rank>=1),
    source_id TEXT NOT NULL REFERENCES sources,
    similarity REAL NOT NULL CHECK (similarity BETWEEN 0 AND 1),
    excerpt TEXT NOT NULL,
    match_reason TEXT NOT NULL,
    PRIMARY KEY (analysis_id, rank),
    UNIQUE (analysis_id, source_id)
);

CREATE TABLE recommendations (
    analysis_id TEXT NOT NULL,
    recommendation_no INTEGER NOT NULL CHECK (recommendation_no>=1),
    evidence_rank INTEGER NOT NULL,
    action TEXT NOT NULL,
    recommended_at TEXT NOT NULL CHECK (julianday(recommended_at) IS NOT NULL),
    PRIMARY KEY (analysis_id, recommendation_no),
    FOREIGN KEY (analysis_id,evidence_rank) REFERENCES evidence(analysis_id,rank)
);

CREATE TRIGGER validate_recommendation BEFORE INSERT ON recommendations
BEGIN
    SELECT CASE WHEN NOT EXISTS (
        SELECT 1 FROM evidence e JOIN sources s USING(source_id) JOIN analyses a USING(analysis_id)
        WHERE e.analysis_id=NEW.analysis_id AND e.rank=NEW.evidence_rank
          AND s.status IN ('approved','resolved') AND a.disposition='recommend'
          AND julianday(NEW.recommended_at)>=julianday(a.analyzed_at)
    ) THEN RAISE(ABORT,'Recommendation requires eligible evidence and analysis time') END;
END;

CREATE TABLE feedback (
    feedback_id INTEGER PRIMARY KEY,
    analysis_id TEXT NOT NULL REFERENCES analyses,
    evidence_rank INTEGER,
    recommendation_no INTEGER,
    rating TEXT NOT NULL CHECK (rating IN ('useful','incorrect','unresolved')),
    note TEXT NOT NULL,
    reviewed_at TEXT NOT NULL CHECK (julianday(reviewed_at) IS NOT NULL),
    CHECK ((evidence_rank IS NULL) != (recommendation_no IS NULL)),
    FOREIGN KEY (analysis_id,evidence_rank) REFERENCES evidence(analysis_id,rank),
    FOREIGN KEY (analysis_id,recommendation_no) REFERENCES recommendations(analysis_id,recommendation_no)
);

-- A ticket enters this table only when it is included in a timing trial.
CREATE TABLE trials (
    ticket_id TEXT PRIMARY KEY NOT NULL REFERENCES tickets,
    scenario TEXT NOT NULL,
    mode TEXT NOT NULL CHECK (mode IN ('manual','assisted')),
    resolved_at TEXT CHECK (resolved_at IS NULL OR julianday(resolved_at) IS NOT NULL),
    verification_note TEXT,
    CHECK (resolved_at IS NULL OR (verification_note IS NOT NULL AND length(trim(verification_note))>0))
);

CREATE VIEW mttr_by_mode AS
SELECT mode, count(*) AS attempted, count(resolved_at) AS resolved,
       round(avg((julianday(resolved_at)-julianday(created_at))*1440),2) AS mean_minutes
FROM trials JOIN tickets USING(ticket_id) GROUP BY mode;

CREATE INDEX source_filters ON sources(access_group,service,status);
CREATE INDEX analysis_history ON analyses(ticket_id,analyzed_at);

-- Historical analysis records are append-only; corrections become new attempts.
CREATE TRIGGER keep_recommendation_snapshot BEFORE UPDATE ON recommendations
BEGIN
    SELECT RAISE(ABORT,'Append a new recommendation or analysis attempt');
END;

CREATE TRIGGER trial_start_before_resolution BEFORE INSERT ON trials
WHEN julianday(NEW.resolved_at) < (SELECT julianday(created_at) FROM tickets WHERE ticket_id=NEW.ticket_id)
BEGIN
    SELECT RAISE(ABORT,'Resolution cannot precede ticket creation');
END;

CREATE TRIGGER trial_update_start_before_resolution BEFORE UPDATE ON trials
WHEN julianday(NEW.resolved_at) < (SELECT julianday(created_at) FROM tickets WHERE ticket_id=NEW.ticket_id)
BEGIN
    SELECT RAISE(ABORT,'Resolution cannot precede ticket creation');
END;
