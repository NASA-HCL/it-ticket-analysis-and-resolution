# First workflow checks

These examples define expected behavior for the build. The five SYN records in data/sample_tickets.json are fictional. The following checks describe intended analysis and review behavior.

| Input | Evidence available | Expected analyst decision |
| --- | --- | --- |
| SYN-001 reports VPN-408 after MFA approval. | SYN-005 records the same code and timing. Its resolution notes say support provisioned the current managed VPN profile and the requester verified access. | Rank SYN-005 and cite its notes. Ask the analyst to check whether the affected client has the retired profile before proposing that documented fix. |
| SYN-004 says only that something stopped opening. | No service, error or distinctive symptom identifies a relevant resolved case. | Ask which application failed and what appeared on screen. Keep the ticket open. |
| IT-0030 in the local review sample reports a Windows 10 Pro sign-in hang despite a reboot. | The reply asks for the exact error and whether the account is local or Microsoft. It also suggests a diagnostic step. | Record the source as a support reply with unknown outcome. Ask for the missing details. Only a later verified outcome or approved reference can support a resolution claim. |

## What the full demo must capture

- FR-01: taxonomy labels, confidence and supporting input fields.
- FR-02 through FR-05: ranked matches, source excerpts, reasons, a supported action and a human-review path when evidence is weak.
- FR-06 through FR-08: filters on available fields, feedback on the selected match or action and a reviewable record of the decision.
- FR-09: creation, recommendation and verified resolution times, plus comparable manual and assisted trials.

The final submission needs at least three worked recommendations with source evidence. The fallback example exercises a separate behavior. Report observed trial results and unresolved counts.
