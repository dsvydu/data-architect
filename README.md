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
