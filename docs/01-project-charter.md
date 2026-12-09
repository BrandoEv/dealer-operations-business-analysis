# Project charter | proposed, not approved
**Problem:** A fictional Canadian investment dealer accepts transfer instructions by email and manual forms. Operations analysts spend time correcting incomplete requests and have limited visibility into the queue.

**Objective:** Improve the internal intake-to-ready-for-dispatch stage without weakening authorization or review controls.

**In scope:** Advisor submission; completeness and duplicate validation; exception routing; role-based review; status tracking; audit events; operational reporting; UAT and rollout planning.

**Out of scope:** Executing securities transfers, settlement, money movement, customer-facing portal, legal/regulatory certification, live system integrations.

**Success measures (proposed pilot targets):** mean internal readiness ≤3.5 business days; rework ≤10%; ≥90% ready within five business days. Compare like-for-like completed cases; monitor backlog separately.

**Delivery plan (illustrative):** Week 1 discovery and baseline; Week 2 workflow and requirements; Week 3 solution design and estimation; Weeks 4–5 build/configure; Week 6 UAT and training; Week 7 pilot; Week 8 review. Technology team to confirm estimates.

**Decision gates:** Ops manager validates scope and KPIs; compliance/privacy validate controls; technology confirms feasibility; QA and Ops sign off UAT; sponsor approves pilot.
