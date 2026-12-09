# Process mapping | hypothetical current vs proposed future
## AS-IS
```mermaid
flowchart TD
 A[Advisor emails form] --> B[Operations manually logs request]
 B --> C{Complete and authorized?}
 C -->|No| D[Email advisor for corrections]
 D --> B
 C -->|Yes| E[Reviewer checks request]
 E --> F[Ready for manual dispatch]
 F --> G[Update spreadsheet]
```
Pain points: re-entry, unclear ownership, repeated follow-up, fragmented evidence and limited queue visibility.

## TO-BE
```mermaid
flowchart TD
 A[Advisor submits structured form] --> B[System creates request and audit event]
 B --> C{Mandatory fields and authorization present?}
 C -->|No| D[Route exception to owner]
 D --> E[Advisor corrects same request]
 E --> C
 C -->|Yes| H{Possible duplicate?}
 H -->|Yes| I[Operations investigates duplicate]
 I -->|Resolved as unique| J[Independent reviewer checks evidence]
 I -->|Confirmed duplicate| K[Close as duplicate with audit reason]
 H -->|No| J
 J -->|Reject| D
 J -->|Approve| L[Ready for manual dispatch]
 L --> M[Record dispatch and report status]
```
Only an authorized independent reviewer approves readiness. Exceptions never bypass review. Duplicate closures are reported separately. All changes produce auditable events.

Root-cause hypotheses: unstructured forms lead to missing fields; manual matching leads to duplicate or mismatched details; disconnected queues lead to unclear ownership. Validate with real stakeholders before implementation.
