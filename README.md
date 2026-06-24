# Travelers Classroom Challenge: Renters Insurance

OPIM 3204 (Database Design and Management) project built for the Travelers Business Insights & Analytics Leadership Development Program (BI&A LDP) Classroom Challenge.

**Team:** Zhijie Cai, Vincent Chan, Abdulrahman Elrefaei  
**Course:** OPIM 3204 — Database Design and Management  
**Institution:** University of Connecticut School of Business, Fall 2025

## The Problem

Renters insurance retention is difficult due to customer mobility and life changes. Travelers needed a data-driven approach to understand why customers cancel, when they renew, and what drives long-term loyalty.

## Project Goals

- **Customer Behavior & Background** — Profile customer demographics, income levels, job security, and location patterns against policy outcomes
- **Customer Service Experience** — Analyze service interactions, satisfaction scores, and channel usage to identify retention levers
- **Loyalty & Incentive Program** — Identify renewal patterns and premium change sensitivity to inform incentive design

## Database Schema

Custom schema adapted from the Sakila database structure for a renters insurance domain. Key tables:

- `CUSTOMER` — Demographics, income level, job security, contact info
- `POLICY` — Coverage details, premium, policy type, customer status, cancellation reason
- `AGENT` — Agent assignments by department
- `RENTALPROPERTY` — Property details, lease dates, monthly rent
- `policy_property` — Many-to-many link between policies and properties
- `RENEWAL` — Renewal history, renewal status, premium change %, method, channel
- `PAYMENT` — Payment date, amount, method, status
- `CLAIM` — Claim date, amount, status, resolution time
- `customer_service` — Service type, channel, satisfaction score
- `DATATRAFFIC` — Web/app session behavior, time spent, actions performed

Relationships include One-to-Many (Customer → Policy, Policy → Renewal) and Many-to-Many (Policy ↔ RentalProperty).

## Files

- `sakila-schema.sql` — Full database schema (DDL)
- `sakila-data.sql` — Sample data (DML)
- `OPIM_3204_Group2_Report.pdf` — Final presentation deck
