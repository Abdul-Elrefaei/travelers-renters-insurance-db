# Travelers Classroom Challenge: Renters Insurance Retention

Relational database and SQL analysis developed for the Travelers Business Insights & Analytics Leadership Development Program Classroom Challenge in OPIM 3204 at the University of Connecticut School of Business.

**Team:** Zhijie Cai, Vincent Chan, and Abdulrahman Elrefaei<br>
**Course:** OPIM 3204 — Database Design and Management<br>
**Term:** Fall 2025<br>
**Technology:** MySQL-compatible SQL and DBeaver

> This academic project uses simulated data and is not affiliated with, endorsed by, or based on proprietary data from Travelers.

## Business Problem

Renters frequently move, experience income changes, or reconsider coverage as their circumstances change. The project examined how customer characteristics, policy activity, claims, payments, service interactions, and digital engagement could be organized and analyzed to better understand renewal and cancellation behavior.

The analysis focused on three questions:

1. Which customer and policy characteristics are associated with active, pending, cancelled, and expired policies?
2. How do claims frequency and claim severity relate to policy outcomes?
3. Which cancellation reasons suggest actionable retention opportunities?

## Database Design

The normalized relational model connects ten business entities:

- `CUSTOMER` — customer demographics, income range, job security, and location
- `POLICY` — policy dates, premiums, coverage, status, and cancellation reason
- `AGENT` — agent identity and department
- `RENTAL_PROPERTY` — insured property and lease information
- `POLICY_PROPERTY` — associative table linking policies and properties
- `RENEWAL` — renewal dates, status, and premium changes
- `PAYMENT` — payment amount, status, and method
- `CLAIM` — claim amount, status, and resolution time
- `CUSTOMER_SERVICE` — service channel, interaction type, and satisfaction
- `DATA_TRAFFIC` — website or application engagement activity

Primary keys, foreign keys, `NOT NULL`, `UNIQUE`, and `CHECK` constraints support referential integrity and data quality. See the [entity-relationship diagram](docs/entity_relationship_diagram.pdf) and [schema](sql/insurance_schema.sql).

## Analysis

The four documented SQL analyses combine customer, policy, and claims data through joins, aggregation, filtering, sorting, and a derived-table subquery. See [retention_analysis.sql](sql/retention_analysis.sql).

### 1. Policy status overview

Active policies represented the largest share of the simulated portfolio. Cancelled and expired policies had higher average premiums and coverage amounts than active policies, indicating segments for proactive outreach.

### 2. Claims activity by customer

Claims frequency and total claim cost varied across customers. High claim activity alone did not consistently correspond with cancellation, suggesting that the post-claim experience may matter alongside claim severity.

### 3. High-value claims and policy outcomes

The ten largest claims appeared across active, pending, cancelled, and expired policies. Large claims did not automatically result in churn.

### 4. Cancellation reasons

Among policies with a recorded cancellation reason, policy expiration and non-payment appeared most frequently. The findings support renewal reminders, payment flexibility, and targeted service after major claims.

## Repository Structure

```text
.
├── docs/
│   ├── entity_relationship_diagram.pdf
│   └── final_presentation.pdf
├── results/
│   ├── cancellation_reasons.csv
│   ├── claims_by_customer.csv
│   ├── high_value_claims.csv
│   └── policy_status_overview.csv
└── sql/
    ├── insurance_schema.sql
    └── retention_analysis.sql
```

## Reproducibility Note

The original database export was not retained with the submitted course files. The schema and analysis queries in this repository were reconstructed from the team's submitted ERD, final presentation, written query documentation, and preserved CSV outputs. The files in `results/` are the original course-project exports; the repository does not fabricate or substitute missing source records.
