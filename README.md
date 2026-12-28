# Data Architect Portfolio

Original synthetic samples by S. Vydyanadham Draksharam. Not employer/client code, data, or credentials.

## Focus
Enterprise data platform architecture on Microsoft Fabric, Azure, Snowflake, and Databricks: lakehouse/warehouse design, governance, migration, security, cost, and operating model.

## Reference architecture
- Ingestion: ADF/Fabric Data Factory, Event Hubs/Kafka streaming, APIs, CDC.
- Storage: OneLake/ADLS Gen2 Delta/Parquet, medallion Bronze/Silver/Gold, Snowflake warehouse where SQL-first.
- Compute: Fabric Warehouse/Spark, Databricks, Synapse, Snowflake virtual warehouses - separated by workload.
- Modeling: dimensional star schema, conformed dimensions, data vault where audit/history demands it, semantic models for BI.
- Governance: Purview/catalog, lineage, classification, retention, data contracts, stewardship.
- Security: Entra ID, managed identity, RBAC/ABAC, row/column-level security, private endpoints, Key Vault, audit.
- Ops: CI/CD, IaC (Bicep/Terraform), environments, observability, FinOps tagging and budgets.

## Architecture decisions to document
Workload pattern, latency/freshness SLA, volume/velocity, consistency, RPO/RTO, residency/compliance, build-vs-buy, migration waves, cutover and rollback, reconciliation sign-off.

## Contents
- `best-practices.md` - architecture principles and review checklist
- `scripts/architecture_checks.sql` - catalog/quality inventory queries (synthetic)
- `scripts/cost_model.py` - synthetic capacity/cost estimator
- `checks/validation-rules.md` - architecture validation gates

## Architecture data flow

```mermaid
flowchart LR
  S[Sources] --> I[Ingest ADF/Fabric/Event Hubs]
  I --> B[(Bronze OneLake/ADLS)]
  B --> C[Compute Spark/SQL/dbt]
  C --> SV[(Silver conformed)]
  SV --> G[(Gold star schema)]
  G --> SM[Semantic model]
  SM --> BI[BI / AI consumption]
  GOV[Governance Purview/UC, Entra ID] -.-> B
  GOV -.-> G
```

**Components:** Ingestion to Bronze, separated compute builds Silver/Gold, semantic model serves BI/AI. Governance/security plane (catalog, lineage, RBAC/RLS) spans all layers; FinOps/observability monitor cost and SLA.

## Artifacts

| Artifact | Description | Location | Owner | Lifecycle |
|---|---|---|---|---|
| Architecture diagrams/ADRs | Decisions, reference designs | Git/docs | Data Architect | Reviewed, versioned |
| Pipelines/notebooks/models | Ingest/transform | Fabric/Databricks/Git | Data Engineering | CI/CD |
| Lakehouse/warehouse tables | Bronze/Silver/Gold | OneLake/Snowflake | Data Platform | Retention, optimization |
| Semantic models/dashboards | BI consumption | Power BI | BI team | Certified |
| IaC templates | Infra provisioning | Bicep/Terraform Git | Platform Engineering | PR, env promotion |
| Governance catalog | Lineage/classification | Purview/Unity Catalog | Governance | Quarterly review |
