# Data Architecture Best Practices

Synthetic examples only.

## Principles
- Business outcomes first: decisions, SLA, cost, risk - then technology.
- Separate storage and compute; open formats (Delta/Parquet/Iceberg) to avoid lock-in.
- Medallion layers with clear contracts; conformed dimensions; single definition per metric.
- Security and governance by design, not after go-live.
- Design for migration: inventory, profiling, waves, dual-run, reconciliation, cutover/rollback.

## Review checklist
- [ ] Grain, keys, history (SCD), late data, deletes documented
- [ ] Freshness/volume SLAs and failure/replay behavior
- [ ] PII classification, masking, retention, residency, audit
- [ ] Identity: managed identity, least privilege, RLS/CLS, private networking
- [ ] Environments, CI/CD, IaC, versioned data contracts
- [ ] Observability: lineage, quality scorecard, alerts, runbooks
- [ ] FinOps: workload isolation, auto-suspend/scale, tagging, budgets, chargeback
- [ ] DR: backup, RPO/RTO tested, not just documented

## Platform notes
- Fabric: OneLake, Lakehouse/Warehouse choice, Direct Lake semantic models, capacity sizing.
- Azure: ADLS Gen2, ADF, Synapse, Purview, Key Vault, private endpoints.
- Databricks: Unity Catalog, Delta, job clusters, Photon, cluster policies.
- Snowflake: warehouse sizing/multi-cluster, clustering, time travel, data sharing, resource monitors.

## Anti-patterns
- Copying source schemas into Gold, metric logic in every report, shared admin accounts, no owner/steward, lift-and-shift without reconciliation.

## Architecture data flow

```mermaid
flowchart LR
  S[Sources] --> I[Ingest] --> B[(Bronze)] --> SV[(Silver)] --> G[(Gold)] --> BI[BI/AI]
  GOV[Governance/Security/FinOps] -.-> B
  GOV -.-> G
```

**Components:** Layered medallion flow with governance, security, and FinOps as cross-cutting planes. See README for the detailed diagram.

## Artifacts

| Artifact | Description | Location | Owner | Lifecycle |
|---|---|---|---|---|
| ADRs/diagrams | Architecture decisions | Git/docs | Data Architect | Reviewed/versioned |
| IaC + pipelines | Provisioning/orchestration | Git, cloud workspaces | Platform/Data Eng | CI/CD env promotion |
| Tables/models/dashboards | Gold + BI | Lakehouse/warehouse, Power BI | Analytics/BI | Certified, SLA |
