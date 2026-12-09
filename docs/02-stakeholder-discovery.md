# Stakeholder analysis & simulated discovery
No interviews were conducted. These are proposed roles, hypotheses and a workshop plan.

| Stakeholder | Interest | Engagement | Accountability |
|---|---|---|---|
| Operations manager | Backlog, cycle time, controls | Weekly decisions | Scope and pilot |
| Advisor / assistant | Submission, status | Discovery and prototype | Consulted |
| Operations analyst | Exception ownership | Workflow walkthrough, UAT | Business validation |
| Compliance / privacy | Authorization, access, audit | Control review | Control approval |
| Technology lead | Feasibility, security | Refinement | Technical design |
| QA lead | Traceability and negative tests | Test planning | Test strategy |
| Change lead | Adoption, training | Rollout planning | Readiness |

## 45-minute workshop
- 0–5: confirm objectives and boundaries.
- 5–15: walk through an example request and timestamps.
- 15–25: identify exception types and causes.
- 25–35: prioritize needs and define readiness.
- 35–45: confirm open questions, owners, dates and playback plan.

## Interview prompts
1. What information is mandatory by account type? Who validates it?
2. Where does rework occur, and how is its reason recorded?
3. Can submitters approve their own requests?
4. How are duplicates, outages and overdue items handled?
5. How are business days, pauses and reporting denominators defined?
6. What retention, access and privacy controls are needed?

| Decision | Hypothesis | Owner | Status |
|---|---|---|---|
| D01 | Five business days internal SLA | Ops | Proposed |
| D02 | Authorization and complete fields required | Compliance | Validate |
| D03 | Independent approval | Compliance | Validate |
| D04 | Approved holiday calendar, no pauses | Ops / IT | Validate |
| D05 | Manual dispatch remains in pilot | Ops / IT | Proposed |
