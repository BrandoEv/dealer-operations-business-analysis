# User stories & acceptance criteria

Draft backlog; estimate and refine with delivery team.

## US01 / R01 — Structured intake
As a Advisor, I want to submit a structured request so I can avoid missing data.

**AC01:** Given Valid mandatory data, when I submit, then unique ID and Submitted status are created.

## US02 / R02 — Completeness validation
As a analyst, I want to flag missing evidence so I can prevent incomplete approval.

**AC02:** Given Missing authorization, when I submit, then Exception is set and approval is blocked.

## US03 / R03 — Duplicate detection
As a analyst, I want to flag potential duplicates so I can avoid duplicate requests.

**AC03:** Given Matching active reference and transfer type, when I submit, then flag duplicate and block approval until resolved.

## US04 / R04 — Exception ownership
As a analyst, I want to assign owner, reason, status and due date so I can track corrections.

**AC04:** Given Assigned exception, when I correct and resubmit, then owner and reason retained under original ID.

## US05 / R05 — Independent approval
As a reviewer, I want to enforce independent review so I can maintain controls.

**AC05:** Given Complete request, when I submitter attempts approval, then deny; separate authorized reviewer may approve.

## US06 / R06 — Audit trail
As a compliance reviewer, I want to append actor, UTC time, action, ID and reason so I can reconstruct actions.

**AC06:** Given Status change, when I save, then append immutable audit event; normal users cannot edit.

## US07 / R07 — Operational dashboard
As a manager, I want to view queue, aging, rework and SLA metrics so I can manage performance.

**AC07:** Given Synthetic baseline data, when I calculate metrics, then 100 cases, 5.13 days, 30% rework and 65% within SLA.

## US08 / R08 — Notification
As a exception owner, I want to receive masked assignment and due-date reminders so I can resolve exceptions promptly.

**AC08:** Given Assigned or due exception, when I trigger notification, then owner notified without sensitive identifiers.

## US09 / R09 — Access controls
As a privacy lead, I want to enforce role-based case access so I can protect client information.

**AC09:** Given Advisor A, when I opens unassigned Advisor B case, then access denied.

## US10 / R10 — Availability and recovery
As a advisor, I want to retry failed saves safely so I can avoid duplicate cases.

**AC10:** Given Failed save, when I retry with same submission token, then exactly one case exists.
