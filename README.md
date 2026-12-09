# Dealer Operations | Investment Account Transfer Intake & Exception Management

**Independent business analysis portfolio case study — fictional dealer, synthetic data, proposed solution.** Not affiliated with Canada Life. No real stakeholder interviews, internal data, implementation or realized business results.

## Executive summary
A fictional Canadian investment dealer receives transfer requests through email and manual forms. Missing information, authorization evidence and account mismatches create rework. A centralized case workflow with validation, exception ownership, independent approval, audit history and operational reporting is recommended. Scope ends at readiness for manual dispatch, not settlement.

## Baseline and proposed pilot targets
| KPI | Synthetic baseline (100 cases) | Proposed target |
|---|---:|---:|
| Mean readiness time (business days) | 5.13 | ≤3.5 |
| Rework rate | 30% | ≤10% |
| Ready within five business days | 65% | ≥90% |

Missing authorization accounts for 12 of 30 rework cases (40%). Targets are hypotheses, not achieved improvements. Five days is a fictional internal SLA, not a regulatory deadline.

## Proposed process
```mermaid
flowchart TD
 A[Advisor submits structured form] --> B[Create case and audit event]
 B --> C{Complete and authorized?}
 C -->|No| D[Assign exception owner]
 D --> E[Correct and resubmit]
 E --> C
 C -->|Yes| H{Possible duplicate?}
 H -->|Yes| I[Investigate duplicate]
 I -->|Unique| J[Independent reviewer]
 I -->|Confirmed duplicate| K[Close with audit reason]
 H -->|No| J
 J -->|Reject| D
 J -->|Approve| L[Ready for manual dispatch]
 L --> M[Record dispatch and status]
```

## Portfolio deliverables
| Deliverable | File |
|---|---|
| Scope, objectives, delivery gates | [Project charter](docs/01-project-charter.md) |
| Stakeholder matrix, workshop and questions | [Stakeholder discovery](docs/02-stakeholder-discovery.md) |
| Current and future workflows | [Process maps](docs/03-process-maps.md) |
| Requirements, rules, options and prioritization | [BRD](docs/04-business-requirements.md) |
| Agile stories and acceptance criteria | [User stories](docs/05-user-stories.md) |
| UAT scenarios and traceability | [Test cases](docs/06-uat-test-cases.csv) · [RTM](docs/07-traceability-matrix.csv) |
| Risks and delivery monitoring | [RAID log](docs/08-raid-and-delivery.md) |
| Training, pilot and change management | [Change plan](docs/09-change-and-implementation.md) |
| Synthetic dataset and definitions | [CSV](data/transfer_requests.csv) · [Data dictionary](docs/10-data-dictionary.md) |
| Operational KPI analysis | [SQL](sql/analysis.sql) · [Results](sql/results.txt) · [KPI summary](data/kpi_summary.csv) · [Excel KPI workbook](data/dealer_operations_kpis.xlsx) |

## Reproduce the analysis
Run `python3 sql/run_analysis.py` from the repository root. Python standard library only. UAT cases are designed but not executed against a deployed system.

## Domain context
- [CIRO](https://www.ciro.ca/) — Canadian investment dealer and mutual fund dealer regulatory context.
- [Canada Life](https://www.canadalife.com/) — Canadian financial services context.

Validate actual rules, policies, authorization, privacy and calendars with qualified stakeholders before implementation. This is a learning exercise, not legal or regulatory advice.
