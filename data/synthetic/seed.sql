-- All people, incidents, resolutions, labels, scores and times below are fictional.

BEGIN;

INSERT INTO taxonomy (class_id, category, subcategory) VALUES
('VPN-PROFILE', 'Access', 'VPN client profile'),
('VPN-GATE', 'Connectivity', 'VPN gateway'),
('PRINT-QUEUE', 'Configuration', 'Print queue'),
('PRINT-FEED', 'Hardware', 'Paper feed'),
('MAIL-RULE', 'Application', 'Shared mailbox rules'),
('MAIL-DELAY', 'Connectivity', 'Mail delivery latency'),
('APP-ACCESS', 'Access', 'Application entitlement');

INSERT INTO sources (source_id, kind, status, title, description, symptoms, service, environment, assignment_group, access_group, class_id, priority, created_at, resolution_text) VALUES
('H-V01', 'ticket', 'resolved', 'VPN timeout after MFA', 'A remote user saw VPN-408 immediately after MFA. The client still listed the retired gateway.', 'VPN-408 after MFA; retired profile', 'Corporate VPN', 'production', 'Network operations', 'helpdesk', 'VPN-PROFILE', 'P3', '2026-10-01T09:00:00Z', 'Support provisioned the current managed VPN profile. The reporter reconnected and opened the intranet.'),
('H-V02', 'ticket', 'resolved', 'Gateway outage across two offices', 'Both offices lost VPN connectivity and gateway health checks failed.', 'multiple sites; gateway unavailable', 'Corporate VPN', 'production', 'Network operations', 'helpdesk', 'VPN-GATE', 'P2', '2026-10-02T09:00:00Z', 'Network operations restored the gateway and both offices verified VPN access.'),
('H-V03', 'ticket', 'open', 'VPN unavailable at West office', 'Several users at the West office cannot reach the gateway. Incident NET-414 is under investigation.', 'West office; NET-414', 'Corporate VPN', 'production', 'Network operations', 'helpdesk', 'VPN-GATE', 'P2', '2026-10-03T09:00:00Z', NULL),
('H-V04', 'ticket', 'resolved', 'Retired profile in staging', 'A staging laptop showed VPN-408 after a test migration.', 'staging; VPN-408', 'Corporate VPN', 'staging', 'Network operations', 'lab-only', 'VPN-PROFILE', 'P3', '2026-10-04T09:00:00Z', 'The test administrator updated the staging profile and verified the lab connection.'),
('H-P01', 'ticket', 'resolved', 'Jobs reach retired floor queue', 'The replacement floor printer passed its self-test but jobs accumulated in the old queue.', 'old queue; successful self-test', 'Office printing', 'production', 'Workplace IT', 'helpdesk', 'PRINT-QUEUE', 'P3', '2026-10-05T09:00:00Z', 'Selecting the replacement queue restored printing. The employee collected a test page.'),
('H-P02', 'ticket', 'resolved', 'Paper jam during printing', 'The printer displayed a rear-tray jam warning on every print job.', 'rear-tray jam warning', 'Office printing', 'production', 'Workplace IT', 'helpdesk', 'PRINT-FEED', 'P3', '2026-10-06T09:00:00Z', 'The operator followed the displayed jam-removal instructions and verified paper feed with a test page.'),
('H-P03', 'ticket', 'open', 'Several jobs waiting in print queue', 'Three jobs are waiting. Staff have not reported a printer warning or queue name.', 'jobs waiting', 'Office printing', 'production', 'Workplace IT', 'helpdesk', 'PRINT-QUEUE', 'P3', '2026-10-07T09:00:00Z', NULL),
('H-M01', 'ticket', 'resolved', 'New mail lands in Archive', 'New messages immediately appeared in Archive. A recently added shared-mailbox rule matched all messages.', 'archive; shared mailbox; new rule', 'Support mailbox', 'production', 'Messaging', 'helpdesk', 'MAIL-RULE', 'P3', '2026-10-08T09:00:00Z', 'The mailbox owner corrected the rule and confirmed a fresh test message remained in the inbox.'),
('H-M02', 'ticket', 'resolved', 'Delayed mail across shared and personal inboxes', 'Both personal and shared inboxes received messages late during a delivery backlog.', 'delayed delivery; multiple inboxes', 'Support mailbox', 'production', 'Messaging', 'helpdesk', 'MAIL-DELAY', 'P3', '2026-10-09T09:00:00Z', 'Messaging support cleared the delivery backlog and verified normal delivery with a new message.'),
('H-A01', 'ticket', 'resolved', 'Stock report denied after transfer', 'A transferred employee could sign in but lacked access to the stock report.', 'stock report; access denied', 'Inventory portal', 'production', 'Application support', 'helpdesk', 'APP-ACCESS', 'P3', '2026-10-10T09:00:00Z', 'The application owner reviewed the approved entitlement and restored report access. The employee opened the report.'),
('KB-PRINT', 'article', 'approved', 'Identify the active printer queue', 'Use for a replaced floor printer when its self-test passes and jobs are still routed to its retired queue.', 'replaced printer; retired queue', 'Office printing', 'production', 'Workplace IT', 'helpdesk', 'PRINT-QUEUE', 'P3', '2026-10-11T09:00:00Z', 'Check the posted replacement queue name, select it, and confirm the reporter receives a test page.'),
('KB-MAIL', 'article', 'approved', 'Check shared mailbox routing rules', 'Use when incoming messages arrive in Archive and an inbox rule has recently changed.', 'new inbox rule; archive', 'Support mailbox', 'production', 'Messaging', 'helpdesk', 'MAIL-RULE', 'P3', '2026-10-12T09:00:00Z', 'Ask the mailbox owner to review the changed rule and verify delivery with a test message.');

INSERT INTO tickets (ticket_id, title, description, created_at) VALUES
('A-001', 'VPN times out after MFA', 'VPN-408 appears after MFA. The gateway shown is retired. My internet works.', '2026-11-01T09:00:00Z'),
('M-001', 'VPN times out after MFA', 'My VPN lists the retired gateway and gives VPN-408 after MFA.', '2026-11-01T09:00:00Z'),
('A-002', 'New floor printer ignores jobs', 'I can print a self-test, but my job goes to the old floor queue.', '2026-11-02T09:00:00Z'),
('M-002', 'New floor printer ignores jobs', 'The replacement printer passes its self-test; the job list still shows the retired queue.', '2026-11-02T09:00:00Z'),
('A-003', 'Shared inbox appears empty', 'Fresh test messages appear in Archive immediately after a shared mailbox rule change.', '2026-11-03T09:00:00Z'),
('M-003', 'Shared inbox appears empty', 'A new rule was added; test mail now lands in Archive in our shared mailbox.', '2026-11-03T09:00:00Z'),
('A-004', 'Sign-in failed', 'I cannot log in this morning.', '2026-11-04T09:00:00Z'),
('M-004', 'Sign-in failed', 'The sign-in page will not open.', '2026-11-04T09:00:00Z');

INSERT INTO analyses (analysis_id, ticket_id, input_snapshot, analyzed_at, class_id, priority, confidence, classification_reason, disposition, fallback_reason) VALUES
('RUN-01', 'A-001', 'VPN times out after MFA — VPN-408 appears after MFA. The gateway shown is retired. My internet works.', '2026-11-01T09:01:00Z', 'VPN-PROFILE', 'P3', 0.9, 'VPN-408, MFA timing and the retired profile match.', 'recommend', NULL),
('RUN-02', 'A-002', 'New floor printer ignores jobs — I can print a self-test, but my job goes to the old floor queue.', '2026-11-02T09:01:00Z', 'PRINT-QUEUE', 'P3', 0.9, 'Both reports identify a retired queue and a successful self-test.', 'recommend', NULL),
('RUN-03', 'A-003', 'Shared inbox appears empty — Fresh test messages appear in Archive immediately after a shared mailbox rule change.', '2026-11-03T09:01:00Z', 'MAIL-RULE', 'P3', 0.9, 'Archive delivery after a rule change matches both reports.', 'recommend', NULL),
('RUN-04', 'A-004', 'Sign-in failed — I cannot log in this morning.', '2026-11-04T09:01:00Z', NULL, NULL, 0.15, 'Service and error are unspecified.', 'clarify', 'Which service failed and what message appeared? Escalate if the service remains unidentified.'),
('RUN-05', 'A-004', 'Sign-in failed — User later mentioned VPN, but the site and error remain unknown.', '2026-11-04T09:08:00Z', NULL, NULL, 0.35, 'VPN identified; diagnostic details are missing.', 'escalate', 'Request the site and error, then hand off to network support.');

INSERT INTO evidence (analysis_id, rank, source_id, similarity, excerpt, match_reason) VALUES
('RUN-01', 1, 'H-V01', 0.92, 'Support provisioned the current managed VPN profile. The reporter reconnected and opened the intranet.', 'VPN-408, MFA timing and the retired profile match.'),
('RUN-01', 2, 'H-V02', 0.61, 'Both offices lost VPN connectivity and gateway health checks failed.', 'The outage affected multiple offices; this report describes one client.'),
('RUN-02', 1, 'H-P01', 0.92, 'Selecting the replacement queue restored printing. The employee collected a test page.', 'Both reports identify a retired queue and a successful self-test.'),
('RUN-02', 2, 'KB-PRINT', 0.61, 'Use for a replaced floor printer when its self-test passes and jobs are still routed to its retired queue.', 'The article describes the same printer replacement conditions.'),
('RUN-03', 1, 'H-M01', 0.92, 'The mailbox owner corrected the rule and confirmed a fresh test message remained in the inbox.', 'Archive delivery after a rule change matches both reports.'),
('RUN-03', 2, 'H-M02', 0.61, 'Both personal and shared inboxes received messages late during a delivery backlog.', 'A backlog delays messages; the reporter sees immediate delivery to Archive.'),
('RUN-05', 1, 'H-V03', 0.31, 'Several users at the West office cannot reach the gateway. Incident NET-414 is under investigation.', 'Same service. Confirm the site and incident identifier before linking this case.');

INSERT INTO recommendations (analysis_id, recommendation_no, evidence_rank, action, recommended_at) VALUES
('RUN-01', 1, 1, 'Verify the profile is retired, then ask support to provision the current managed profile.', '2026-11-01T09:02:00Z'),
('RUN-02', 1, 1, 'Select the verified replacement queue and print a test page.', '2026-11-02T09:02:00Z'),
('RUN-03', 1, 1, 'Have the mailbox owner inspect the changed rule and verify a new message stays in the inbox.', '2026-11-03T09:02:00Z');

INSERT INTO feedback (analysis_id, evidence_rank, recommendation_no, rating, note, reviewed_at) VALUES
('RUN-01', NULL, 1, 'useful', 'The documented action applies to this ticket.', '2026-11-01T09:04:00Z'),
('RUN-02', NULL, 1, 'useful', 'The documented action applies to this ticket.', '2026-11-02T09:04:00Z'),
('RUN-03', NULL, 1, 'useful', 'The documented action applies to this ticket.', '2026-11-03T09:04:00Z'),
('RUN-01', 2, NULL, 'incorrect', 'The reporter described one client; the gateway outage case is a poor match.', '2026-11-01T09:05:00Z'),
('RUN-05', 1, NULL, 'unresolved', 'Possible open duplicate; site and incident ID are unknown.', '2026-11-04T09:09:00Z');

INSERT INTO trials (ticket_id, scenario, mode, resolved_at, verification_note) VALUES
('A-001', 'VPN profile', 'assisted', '2026-11-01T09:12:00Z', 'Reporter reopened the intranet through the VPN.'),
('M-001', 'VPN profile', 'manual', '2026-11-01T09:21:00Z', 'Reporter reopened the intranet through the VPN.'),
('A-002', 'Printer queue', 'assisted', '2026-11-02T09:09:00Z', 'Reporter collected a printed test page.'),
('M-002', 'Printer queue', 'manual', '2026-11-02T09:19:00Z', 'Reporter collected a printed test page.'),
('A-003', 'Mailbox rule', 'assisted', '2026-11-03T09:15:00Z', 'Reporter verified delivery to the shared inbox.'),
('M-003', 'Mailbox rule', 'manual', '2026-11-03T09:23:00Z', 'Reporter verified delivery to the shared inbox.'),
('A-004', 'Ambiguous login', 'assisted', NULL, NULL),
('M-004', 'Ambiguous login', 'manual', NULL, NULL);

COMMIT;
