# Synthetic data dictionary
100 fictional completed requests; no personal data, actual dates or firm-specific information. Durations are generated business days. Designed to illustrate 30 rework cases and 35 late cases, not industry performance.

| Field | Meaning |
|---|---|
| request_id | Synthetic unique ID |
| account_type | TFSA, RRSP, non-registered |
| intake_channel | Advisor email or manual form |
| readiness_business_days | Internal time from submission to readiness |
| rework_flag | 1 if returned at least once |
| exception_reason | Primary rework reason; None otherwise |
| final_status | Ready for dispatch for all sample records |

Average = sum readiness days / completed requests. Rework = returned completed requests / completed requests. SLA = completed within 5 business days / completed requests. Production reporting also needs open aging and duplicate closures.
