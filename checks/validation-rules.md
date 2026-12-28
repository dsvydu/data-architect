# Validation Rules - Architecture Gates

| Gate | Evidence required |
|---|---|
| Design review | Diagram, grain/keys, SLA, cost estimate, ADR for major choices |
| Security | Threat model, identity/RBAC, RLS/CLS, private networking, secrets handling |
| Governance | Catalog/lineage, owner+steward, classification, retention |
| Quality | Reconciliation plan, quality gates, quarantine/replay |
| Migration | Wave plan, dual-run results, cutover/rollback, sign-off |
| Operations | Monitoring/alerts, runbooks, DR test with RPO/RTO |
| FinOps | Tags, budgets/alerts, auto-suspend, workload isolation |

No production promotion with unresolved security, reconciliation, or DR gaps.
