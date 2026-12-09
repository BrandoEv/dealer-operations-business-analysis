# Business requirements document | v0.1 draft
Business need: reduce intake rework and improve visibility while maintaining authorization, independent review and evidence. Requirements are proposed; owners must validate them.

| ID | Requirement | Specification | Priority | Owner | Acceptance |
|---|---|---|---|---|---|
| R01 | Structured intake | submit a structured request; unique ID and Submitted status are created. | Must | Advisor / Ops | AC01 |
| R02 | Completeness validation | flag missing evidence; Exception is set and approval is blocked. | Must | Ops / Compliance | AC02 |
| R03 | Duplicate detection | flag potential duplicates; flag duplicate and block approval until resolved. | Must | Ops | AC03 |
| R04 | Exception ownership | assign owner, reason, status and due date; owner and reason retained under original ID. | Must | Ops | AC04 |
| R05 | Independent approval | enforce independent review; deny; separate authorized reviewer may approve. | Must | Compliance | AC05 |
| R06 | Audit trail | append actor, UTC time, action, ID and reason; append immutable audit event; normal users cannot edit. | Must | Compliance / IT | AC06 |
| R07 | Operational dashboard | view queue, aging, rework and SLA metrics; 100 cases, 5.13 days, 30% rework and 65% within SLA. | Should | Ops manager | AC07 |
| R08 | Notification | receive masked assignment and due-date reminders; owner notified without sensitive identifiers. | Should | Ops | AC08 |
| R09 | Access controls | enforce role-based case access; access denied. | Must | Privacy / IT | AC09 |
| R10 | Availability and recovery | retry failed saves safely; exactly one case exists. | Must | IT | AC10 |

## Business rules
- BR01: Unique request ID; corrections retain ID. Drafts do not count.
- BR02: Missing authorization, account details or unresolved duplicates prevent approval. Evidence presence alone is not legal validation.
- BR03: Enforce reviewer role and separation of duties in the system.
- BR04: Clock starts at first submission and stops at readiness approval; count approved business days without pausing during correction.
- BR05: Rework denominator is completed ready cases; report open aging and duplicate closures separately.
- BR06: Mask identifiers, restrict evidence storage, validate retention and privacy controls.

Mandatory intake fields: account type, masked account reference, transfer type and authorization reference. Status model: Draft → Submitted → Under review → Ready for dispatch → Dispatched. Submitted/Under review → Exception → Submitted. Confirmed duplicate → Closed duplicate.

| Option | Benefit | Trade-off | Recommendation |
|---|---|---|---|
| Improved spreadsheet | Low setup | Weak audit and workflow | Interim only |
| Configured centralized workflow | Validation, roles, reporting | Configuration, testing, adoption | Recommended MVP |
| Custom platform | Flexibility | Higher delivery risk | Defer |

MVP: R01–R06, R09–R10; R07/R08 if feasible or agreed interim controls. No live integration.
