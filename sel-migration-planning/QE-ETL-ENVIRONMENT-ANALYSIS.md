# QE-ETL Environment Setup Analysis

## Executive Summary

This document outlines the infrastructure changes required to establish a **qe-etl** environment for testing ETL processes that move data from application databases (Portal Oracle, TBill Postgres, Reporting Postgres) to the Redshift data warehouse (da-rw).

The environment will span multiple AWS accounts (**portal-qe1** and **rpt-qe1**) and leverage existing infrastructure patterns from the reporting repository while integrating with source databases from qe-tools and tbill repositories.

---

## Current Infrastructure Overview

### Repository Structure

#### 1. **reporting** (Rust-based, RPT-QE1 account)
- **Primary Purpose**: Data warehouse and ETL orchestration
- **Key Components**:
  - Redshift cluster (data-warehouse)
  - Step Functions for ETL workflows (step-functions)
  - Portal-specific ETL (portal-etl)
  - Data ingestion (data-etl)
  - DMS replication tasks (dms)
  - T+ database integration (tplus)
- **Stage Name**: `qa` (aligns with qe-qe1 environment)
- **Database Management**: Liquibase migrations in `/migrations/ra-dw/`

#### 2. **tbill** (Java/Spring Boot, PORTAL-QE1 account)
- **Primary Purpose**: Treasury Bill application and database
- **Key Components**:
  - PostgreSQL RDS (rds-tbill-postgres)
  - EKS deployment via ArgoCD
  - EventBridge/SQS for events
- **Stage Name**: `portal-qe1`
- **Database Management**: Liquibase in `/db/`

#### 3. **qe-tools** (Python-based, PORTAL-QE1 account)
- **Primary Purpose**: Oracle RDS provisioning and data management
- **Key Components**:
  - Oracle RDS instances (qe-oracle-rds)
  - S3 bucket and IAM roles for data operations
  - Liquibase-based data seeding via GitHub Actions
- **Database Management**: 
  - `/infrastructure/migrations/` - Data loading from S3 dumps
  - `/infrastructure/autorebuild/` - Database rebuild automation

---

## Required Infrastructure Changes

### 1. Reporting Repository (rpt-qe1 account)

#### A. **Data Warehouse Module** (`infrastructure/pulumi/data-warehouse`)

**Create New Stack**: `Pulumi.qe-etl.yaml`

```yaml
config:
  aws:region: us-east-1
  data-warehouse:account_id: "058264529872"  # rpt-qe1 account
  data-warehouse:cluster_type: single-node
  data-warehouse:node_type: dc2.large
  data-warehouse:number_of_nodes: "1"
  data-warehouse:data_pipe_secret_alias: redshift_ra_data_pipe
  data-warehouse:db_pw_rotate_trigger: V1
  data-warehouse:liquibase_username: liquibase
  data-warehouse:ra_data_pipe_username: ra_data_pipe
  data-warehouse:ra_fx_rates_username: ra_fx_rates
  data-warehouse:ra_report_api_username: ra_report_api
  data-warehouse:ra_schema: radw
  data-warehouse:redshift_subnet_ids:
    - subnet-0f743ce6ea186e98b  # Use rpt-qe1 VPC subnets
    - subnet-0fbb61c4c00950804
    - subnet-0e53faca3b0f9e7e8
  data-warehouse:security_group_ids:
    - sg-01d1d3aa0cb907cce  # Use rpt-qe1 security groups
    - sg-01816a59fa14faa60
    - sg-0ef024ce7f75e5054
    - sg-06a7ff3c2bc741f13
  data-warehouse:vpc_id: vpc-08359ed5d864fc889  # rpt-qe1 VPC
  snapshot_copy_enabled: false
secretsprovider: awskms://alias/sre?region=us-east-1
```

**Resources Created**:
- Redshift single-node cluster
- S3 buckets for Redshift data and deployments
- IAM roles for Redshift access
- Secrets Manager entries for database users
- Security groups and subnet groups

#### B. **Step Functions Module** (`infrastructure/pulumi/step-functions`)

**Create New Stack**: `Pulumi.qe-etl.yaml`

```yaml
config:
  aws:region: us-east-1
  account_id: "058264529872"
  database: icd
  schema: radw
  lambda_runtime: python3.12
  lambda_timeout: "300"
  sleep_time: "1.0"
  etl_workflow_state: ENABLED
  
  # Stored procedure versions (use same as qa)
  dim_institution_load_proc_version: "02"
  dim_institution_update_proc_version: '02'
  dim_institution_validate_proc_version: '01'
  dim_instrument_load_tplus_funds_proc_version: "01"
  dim_instrument_validate_proc_version: '01'
  dim_instrument_update_tplus_funds_proc_version: '01'
  dim_instrument_load_tplus_holdings_proc_version: "01"
  fact_holding_daily_load_proc_version: "01"
  fact_institution_daily_load_proc_version: "02"
  fact_institution_daily_validate_proc_version: "01"
  fact_instrument_daily_load_proc_version: "01"
  fact_instrument_daily_validate_proc_version: "01"
  stage_fact_holding_tplus_load_proc_version: "01"
  stage_fact_institution_tplus_load_proc_version: "02"
  stage_fact_institution_tplus_validate_proc_version: "01"
  stage_fact_instrument_tplus_load_proc_version: "01"
  stage_fact_instrument_validate_proc_version: "01"
  fact_holding_daily_by_sector_load_proc_version: "01"
  fact_holding_daily_by_sector_validate_proc_version: "01"
  stage_fact_holding_daily_by_sector_tplus_load_proc_version: "01"
secretsprovider: awskms://alias/sre?region=us-east-1
```

**Resources Created**:
- Step Functions state machine for ETL workflow
- Lambda functions for dimension and fact loading
- EventBridge rules for ETL triggering
- IAM roles for Lambda execution
- CloudWatch log groups

**Dependencies**: Requires `data-warehouse` and `dms` stacks

#### C. **Portal ETL Module** (`infrastructure/pulumi/portal-etl`)

**Create New Stack**: `Pulumi.qe-etl.yaml`

```yaml
config:
  lambda_runtime: "python3.12"
  lambda_timeout: 300
  vpc_id: vpc-08359ed5d864fc889
  security_group_ids:
    - sg-05f351e27e530cf97
    - sg-01816a59fa14faa60
    - sg-0ef024ce7f75e5054
    - sg-01d1d3aa0cb907cce
  subnet_ids:
    - subnet-0f200732d8bc223c1
    - subnet-01ed5ef4ff46ae908
    - subnet-0f743ce6ea186e98b
    - subnet-06b75a655b7a414a0
    - subnet-0e53faca3b0f9e7e8
    - subnet-0fbb61c4c00950804
  portal_etl_state: ENABLED
  portal_schema: "portal"
  
  # Feature flags for ETL loads
  include_customer_load: true
  include_customer_entity_load: true
  include_customer_account_load: true
  include_institution_load: true
  include_fund_query: true
  include_fund_identifier_load: false
  include_individual_portfolio_load: true
  include_fica_load: true
  include_other_load: true
  include_time_deposit_load: false
  include_demand_deposit_load: false
  include_fund_rate_load: false
  include_channel_closing_balance_load: false
  include_channel_accrual_load: false
  include_strike_price_load: true
  include_eod_price_load: true
secretsprovider: awskms://alias/sre?region=us-east-1
```

**Resources Created**:
- Step Functions state machine for Portal ETL
- Lambda functions for various Portal entity loads
- S3 bucket for ETL staging
- Lambda layer with dependencies
- EventBridge trigger chaining to step-functions ETL

**Dependencies**: Requires `portal-users` and `step-functions` stacks

**Cross-Account Considerations**: This module will need to access Portal Oracle database in portal-qe1 account

#### D. **Data ETL Module** (`infrastructure/pulumi/data-etl`)

**Create New Stack**: `Pulumi.qe-etl.yaml`

```yaml
config:
  data-etl:aws_region: us-east-1
  data-etl:vpc_id: vpc-08359ed5d864fc889
  data-etl:subnet_ids:
    - subnet-0f743ce6ea186e98b
    - subnet-0fbb61c4c00950804
    - subnet-0e53faca3b0f9e7e8
    - subnet-0f200732d8bc223c1
    - subnet-01ed5ef4ff46ae908
    - subnet-06b75a655b7a414a0
  data-etl:security_group_ids:
    - sg-01816a59fa14faa60
    - sg-04da042722097cacf
    - sg-0d84526d5cc835ffa
    - sg-0b4cbae002cae5277
  data-etl:cross_account_cidrs:
    - "10.182.10.0/24"  # portal-qe1 VPC CIDR
    - "10.182.11.0/24"
    - "10.184.0.0/16"
    - "10.206.0.0/16"
    - "10.197.0.0/16"
    - "10.192.12.0/22"
  data-etl:allowed_sns_subscriber_accounts:
    - "905418318418"  # portal-qe1 account
  data-etl:api_memory: "256"
  data-etl:api_timeout: "30"
  data-etl:ingest_pulumi_stack: qe-etl
  
  # Third-party ETL configurations (likely disabled for qe-etl)
  data-etl:refinitiv_etl_schedule_state: DISABLED
  data-etl:spratings_schedule_state: DISABLED
  data-etl:refinitiv_lambda_memory: "2048"
  data-etl:refinitiv_lambda_timeout: "900"
  data-etl:spratings_lambda_memory: "1024"
  data-etl:spratings_lambda_timeout: "300"
  
  # Database secrets for T+ and XpressFeed (if applicable)
  data-etl:tplus_loader_concurrency: "1"
  data-etl:tplus_loader_memory: "512"
  data-etl:tplus_loader_timeout: "300"
  data-etl:tplus_mssql_secret: tplus-ss-icdpostdaily  # May need new secret for qe-etl
  data-etl:tplus_pgsql_secret: byyf-qe-etl-loader-secret
  data-etl:xpressfeed_pgsql_secret: expressfeed-qe-etl-aurora-master-secret
  
  # Optional Slack notifications
  data-etl:slack_webhook_url:
    secure: <webhook_url_encrypted>
secretsprovider: awskms://alias/sre?region=us-east-1
```

**Resources Created**:
- Lambda functions for data ingestion
- API Gateway for data ingestion endpoints
- SNS topics for notifications
- SQS queues for event processing
- EventBridge scheduled rules

**Dependencies**: Requires `data-warehouse` stack

#### E. **DMS Module** (`infrastructure/pulumi/dms`)

**Create New Stack**: `Pulumi.qe-etl.yaml`

```yaml
config:
  dms:account_id: "058264529872"
  dms:region: us-east-1
  dms:vpc_id: vpc-08359ed5d864fc889
  dms:subnet_ids:
    - subnet-0f743ce6ea186e98b
    - subnet-0fbb61c4c00950804
  dms:vpc_security_group_ids:
    - sg-05f351e27e530cf97
    - sg-01d1d3aa0cb907cce
    - sg-01816a59fa14faa60
    - sg-0ef024ce7f75e5054
  dms:kms_key_arn: arn:aws:kms:us-east-1:471112979910:key/mrk-0aadb54f769c4f41ba7195adf329c292
  dms:replication_instance_class: dms.t3.medium
  dms:replication_allocated_storage: "100"
  dms:replication_engine_version: 3.5.2
  dms:publicly_accessible: "false"
  dms:allow_major_version_upgrade: "true"
  dms:replication_security_group_ids: []
  
  # T+ PostgreSQL to Redshift replication
  dms:apg_to_rs:
    migration_type: full-load
    name: task-tplus-pg2rs-icdpost-qe-etl
    source_database_name: icdpost
    source_engine_name: aurora-postgresql
    source_secret_name: tplus-qe-etl-aurora-master-secret
    table_mappings:
      rules:
        - object-locator:
            schema-name: dbo
            table-name: '%'
          rule-action: include
          rule-id: "1"
          rule-name: Selection Rule DBO
          rule-type: selection
        - object-locator:
            schema-name: dbo
          old-value: null
          rule-action: rename
          rule-id: "2"
          rule-name: Schema Rename Rule
          rule-target: schema
          rule-type: transformation
          value: tplus
        - object-locator:
            schema-name: dbo
            table-name: databasechangelog%
          rule-action: exclude
          rule-id: "3"
          rule-name: Liquibase Exclusion
          rule-type: selection
    target_database_name: icd
    target_engine_name: redshift
    target_secret_name: rsdw-qe-etl-data-pipe-secret
  
  # Replication trigger configuration
  dms:replicate_pg2rs_state: ENABLED
  dms:promote_icdpostdaily_schedule_expression: cron(45 23 * * ? *)
  dms:promote_icdpostdaily_schedule_state: DISABLED  # May not be needed for qe-etl
  
  # Additional DMS tasks can be added for TBill and other sources
secretsprovider: awskms://alias/sre?region=us-east-1
```

**Resources Created**:
- DMS replication instance
- DMS endpoints (source and target)
- DMS replication tasks
- EventBridge rules for task triggering
- IAM roles for DMS access to Secrets Manager

**Dependencies**: Requires `data-warehouse` and `tplus` (or equivalent source database) stacks

**Cross-Account Considerations**: Will need endpoints and networking to access databases in portal-qe1

#### F. **TBills Module** (`infrastructure/pulumi/tbills`)

**Action Required**: Create new stack if TBill-specific ETL to Redshift is needed

**Stack**: `Pulumi.qe-etl.yaml`

This module appears to handle TBill data ETL to Redshift. Review existing stacks to determine if needed for qe-etl environment.

#### G. **Account Roles Module** (`infrastructure/pulumi/account-roles`)

**Create New Stack**: `Pulumi.qe-etl.yaml`

```yaml
config:
  aws:region: us-east-1
  # Cross-account role configuration for portal-qe1 access
secretsprovider: awskms://alias/sre?region=us-east-1
```

This module sets up cross-account IAM roles and is a dependency for data-warehouse.

#### H. **Portal Users Module** (`infrastructure/pulumi/portal-users`)

**Create New Stack**: `Pulumi.qe-etl.yaml`

This module manages Portal user access and is a dependency for portal-etl.

#### I. **Database Migrations** (`migrations/ra-dw/`)

**Action Required**: Run Liquibase migrations to initialize the Redshift schema

```bash
# Initialize Redshift schema
./ra-dw-deploy.sh -s qe-etl -d init -l update -L

# Run migrations
./ra-dw-deploy.sh -s qe-etl -d migrate -l update -L
```

**Configuration Needed**: Add `qe-etl` stage to `ra-dw-deploy.config` with appropriate connection details

---

### 2. TBill Repository (portal-qe1 account)

#### A. **RDS TBill Postgres Module** (`infrastructure/pulumi/rds-tbill-postgres`)

**Create New Stack**: `Pulumi.portal-qe1-tbill-qe-etl.yaml`

```yaml
config:
  aws:region: us-east-1
  rds-tbill-postgres:aws_account_id: "905418318418"
  rds-tbill-postgres:awsadmin_role_name: AWSReservedSSO_AWSAdministratorAccess_611de0fc92bfa66a
  rds-tbill-postgres:namespace: tbill-qe-etl
  rds-tbill-postgres:pg_instance_class: db.r7g.large
  rds-tbill-postgres:pg_application_user_name: tbill_user
  rds-tbill-postgres:pg_application_user_password:
    secure: <encrypted_password>
  rds-tbill-postgres:pg_db_backup_period: "7"  # Longer retention for ETL testing
  rds-tbill-postgres:pg_db_name: tbill
  rds-tbill-postgres:pg_db_password:
    secure: <encrypted_password>
  rds-tbill-postgres:pg_db_user: icd
  rds-tbill-postgres:security_groups: sg-00d6ca48834c1f0ac,sg-0ecf2c2bb3231213d
  rds-tbill-postgres:stack_name: portal-qe1-tbill-qe-etl
  rds-tbill-postgres:vpc_id: vpc-071bd4ea9f77571b0
secretsprovider: awskms://alias/sre?region=us-east-1
```

**Resources Created**:
- PostgreSQL RDS instance
- Secrets Manager entries for DB credentials
- Security groups
- Subnet groups
- DB parameter groups

#### B. **ECR TBill Module** (`infrastructure/pulumi/ecr-tbill`)

**Action**: Verify existing `portal-qe1` stack is sufficient or create dedicated stack

#### C. **Event TBill Module** (`infrastructure/pulumi/event-tbill`)

**Action**: May need new stack if event-driven ETL is required

#### D. **Database Seeding** (`db/`)

**Action Required**: 
1. Run Liquibase migrations to initialize schema
2. Seed with test data appropriate for ETL testing
3. Create snapshots/backups for quick restore

```bash
# Via GitHub Actions workflow: liquibase_deploy.yaml
# Or manually with Liquibase
```

---

### 3. QE-Tools Repository (portal-qe1 account)

#### A. **QE Oracle RDS Module** (`infrastructure/pulumi/qe-oracle-rds`)

**Create New Stack**: `Pulumi.portal-qe1-portaldb-qe-etl.yaml`

```yaml
config:
  aws:region: us-east-1
  github:owner: icd-tech
  qe-oracle-rds:engine: oracle-se2
  qe-oracle-rds:engine_version: 19.0.0.0.ru-2024-10.rur-2024-10.r1
  qe-oracle-rds:product: qe-oracle-rds
  qe-oracle-rds:vpc_id: vpc-071bd4ea9f77571b0
  qe-oracle-rds:vpc_subnet_ids: '["subnet-06d6634e3a67c63eb", "subnet-0c5bd00234f8bbd2f", "subnet-08319bd8dfd1786d0", "subnet-06a3e4f639c39dd58", "subnet-027ee3ecc81c44eb4", "subnet-05de1776c5ebca678"]'
  qe-oracle-rds:availability_zone: us-east-1a
  qe-oracle-rds:additional_database_inbound_security_group_ids: '["sg-00d6ca48834c1f0ac", "sg-0ecf2c2bb3231213d"]'
  qe-oracle-rds:map-migrated-tag: mig12W4F5F536
  qe-oracle-rds:source_account: portal-dev1
  qe-oracle-rds:target_account: portal-qe1
secretsprovider: awskms://alias/sre?region=us-east-1
```

**Resources Created**:
- Oracle SE2 RDS instance
- Security groups
- Subnet groups
- Secrets Manager entries
- S3 bucket roles for data loading

#### B. **QE Oracle Bucket Role Module** (`infrastructure/pulumi/qe-oracle-bucket-role`)

**Create New Stack**: `Pulumi.portal-qe1.yaml` (if not exists) or verify existing

#### C. **Database Seeding** (`infrastructure/migrations/`)

**Action Required**:
1. Create fingerprint dump file for qe-etl environment
2. Upload to S3
3. Run data loading workflow

```bash
# Via GitHub Actions: manage-rds-data.yaml
# Workflow inputs:
#   environment: portal-qe1
#   database: portal-qe1-portaldb-qe-etl
#   fingerprint: fp_qe-etl_baseline
#   task: all
```

---

## Cross-Account Networking Requirements

### VPC Peering / Transit Gateway

**Required Connectivity**:
1. **rpt-qe1 ↔ portal-qe1**: 
   - Redshift needs to access Portal Oracle RDS and TBill Postgres
   - DMS replication tasks need network paths
   - Lambda functions in rpt-qe1 need to query portal-qe1 databases

**Action Items**:
- Verify VPC peering connection exists between:
  - `vpc-08359ed5d864fc889` (rpt-qe1)
  - `vpc-071bd4ea9f77571b0` (portal-qe1)
- Update route tables
- Configure security groups to allow cross-VPC traffic
- Update CIDR blocks in data-etl configuration

### Security Group Rules

**rpt-qe1 Security Groups**: Allow inbound from portal-qe1 CIDRs
```
10.182.10.0/24
10.182.11.0/24
```

**portal-qe1 Security Groups**: Allow inbound from rpt-qe1 CIDRs (add to existing)

### IAM Cross-Account Roles

**portal-qe1**: Create role for rpt-qe1 to assume for:
- Reading Secrets Manager entries
- Accessing RDS instances
- Reading from S3 buckets (if needed)

**rpt-qe1**: Create role for portal-qe1 to assume for:
- Accessing Redshift (if direct access needed)
- SNS subscriptions

---

## GitHub Workflows / CI/CD Updates

### Reporting Repository

#### 1. Update `pulumi_deploy.yaml`

Add qe-etl environment support:

```yaml
# Add to jobs matrix or create new workflow call
on:
  workflow_dispatch:
    inputs:
      environment:
        type: choice
        options:
          - rpt-dev1
          - rpt-qe1  # Existing
          - rpt-qe1-etl  # NEW
          - rpt-stage1
          - rpt-prod1
      stack:
        type: choice
        options:
          - dev
          - qa
          - qe-etl  # NEW
          - stage
          - prod
```

#### 2. Update `data_warehouse_liquibase.yaml`

Add qe-etl stage option:

```yaml
stage:
  description: 'Stage to deploy'
  type: choice
  options:
    - dev
    - qa
    - qe-etl  # NEW
    - stage
    - prod
```

#### 3. Create GitHub Environment

**Name**: `rpt-qe1-etl`

**Secrets/Variables**:
- `AWS_ROLE_ARN`: IAM role for rpt-qe1 account
- `AWS_REGION`: us-east-1
- `OVPN_CONF_DEV`: VPN config for accessing private resources
- `PULUMI_STATE_BUCKET`: s3://icd-pulumi-state-sre

### TBill Repository

#### 1. Update `pulumi_deploy.yaml`

Add qe-etl stack to portal-qe1 environment:

```yaml
stack:
  type: string
  options:
    - portal-dev1
    - portal-qe1  # Ensure this covers qe-etl variant
    - portal-qe1-qe-etl  # Or add specific stack
    - portal-stage1
```

#### 2. Update `liquibase_deploy.yaml`

Ensure qe-etl database stack is supported.

### QE-Tools Repository

#### 1. Update `provision-oracle-rds.yaml`

Add qe-etl stack option:

```yaml
stack:
  type: choice
  options:
    # ... existing stacks ...
    - portal-qe1-portaldb-qe-etl  # NEW
```

#### 2. Update `manage-rds-data.yaml`

Add qe-etl database option:

```yaml
database:
  type: choice
  options:
    # ... existing databases ...
    - portal-qe1-portaldb-qe-etl  # NEW
```

---

## Data Seeding and Restore Strategy

### Requirements
- Ability to quickly restore databases to a known good state
- Consistent test data across all source databases
- Automated snapshot creation and restoration

### Proposed Solution

#### 1. **Baseline Data Creation**

**Portal Oracle RDS** (qe-tools):
- Create baseline fingerprint: `fp_qe-etl_baseline`
- Export to S3 using existing infrastructure
- Document baseline in `/infrastructure/migrations/README.md`

**TBill Postgres**:
- Use Liquibase to seed baseline data
- Create RDS snapshot: `tbill-qe-etl-baseline-YYYYMMDD`
- Store SQL seed scripts in `/db/seeds/qe-etl/`

**Reporting Postgres** (if applicable):
- Similar approach to TBill

**Redshift**:
- Run Liquibase init and migrations
- Load dimension lookup data (countries, currencies, etc.)
- Create manual snapshot after initial setup

#### 2. **Automated Restore Workflows**

**Create New Workflow**: `.github/workflows/reset-qe-etl-environment.yaml`

```yaml
name: Reset QE-ETL Environment

on:
  workflow_dispatch:
    inputs:
      reset_portal:
        type: boolean
        default: true
      reset_tbill:
        type: boolean
        default: true
      reset_redshift:
        type: boolean
        default: false
      fingerprint:
        type: string
        default: fp_qe-etl_baseline

jobs:
  reset-portal-oracle:
    if: ${{ inputs.reset_portal }}
    uses: icd-tech/qe-tools/.github/workflows/manage-rds-data.yaml@main
    with:
      environment: portal-qe1
      database: portal-qe1-portaldb-qe-etl
      fingerprint: ${{ inputs.fingerprint }}
      task: all
  
  reset-tbill-postgres:
    if: ${{ inputs.reset_tbill }}
    # Restore from snapshot or re-run Liquibase with seed data
  
  reset-redshift:
    if: ${{ inputs.reset_redshift }}
    # Truncate fact tables, reload dimensions if needed
```

#### 3. **State Machine for ETL Testing**

Create orchestration workflow in reporting repo:

```yaml
name: Run ETL Test Cycle

jobs:
  reset-environment:
    uses: ./.github/workflows/reset-qe-etl-environment.yaml
  
  trigger-etl:
    needs: reset-environment
    # Trigger Step Functions ETL workflows
    # Monitor completion
  
  validate-results:
    needs: trigger-etl
    # Run data comparison queries
    # Report results
```

#### 4. **Snapshot Management**

- **Automated Snapshots**: Configure automated snapshots for all databases
- **Manual Snapshots**: Tag baseline snapshots with `baseline:qe-etl`
- **Retention**: 7 days for automated, indefinite for baseline
- **Naming Convention**: `{service}-qe-etl-{type}-{YYYYMMDD-HHMM}`

---

## Missing Infrastructure Components

### 1. **Network Infrastructure**

**Status**: Likely exists but needs verification

**Required**:
- VPC peering or Transit Gateway between rpt-qe1 and portal-qe1
- Route table entries
- Security group rules allowing cross-VPC traffic
- Network ACLs (if applicable)

**Action**: Audit existing network configuration and create/update as needed

### 2. **Secrets Management**

**Missing Secrets** (need to be created):

**rpt-qe1 account**:
- `rsdw-qe-etl-data-pipe-secret` (Redshift data pipe user)
- `rsdw-qe-etl-admin-secret` (Redshift admin/master user)
- `rsdw-qe-etl-liquibase-secret` (Redshift liquibase user)
- `tplus-qe-etl-aurora-master-secret` (if T+ is used)
- `byyf-qe-etl-loader-secret` (data-etl loader)

**portal-qe1 account**:
- `portal-qe1-portaldb-qe-etl-secret` (Oracle RDS master/admin)
- `portal-qe1-portaldb-qe-etl-app-secret` (Oracle RDS app user)
- `portal-qe1-tbill-qe-etl-db-secret` (TBill Postgres master)
- `portal-qe1-tbill-qe-etl-application-user-secret` (TBill app user)

**Action**: Create secrets via Pulumi or AWS Console, then reference in stack configs

### 3. **S3 Buckets**

**Missing Buckets**:

**rpt-qe1**:
- Redshift buckets (created by data-warehouse module)
- ETL staging buckets (created by portal-etl and data-etl modules)

**portal-qe1**:
- Oracle dump bucket (likely exists from qe-oracle-rds-shared)

**Action**: Most created automatically by Pulumi; verify naming and lifecycle policies

### 4. **Monitoring and Alerting**

**Missing Components**:
- CloudWatch dashboards for qe-etl environment
- CloudWatch alarms for:
  - ETL failures
  - Database connection issues
  - DMS replication lag
  - Lambda errors
- SNS topics for notifications
- Optional: Slack integration for alerts

**Action**: 
- Extend `infrastructure/pulumi/cloudwatch-alarms` module
- Create new stack `Pulumi.qe-etl.yaml`
- Configure alert routing

### 5. **Documentation**

**Missing Documentation**:
- ETL testing runbook for qe-etl environment
- Data seeding procedures
- Troubleshooting guide
- Architecture diagram
- Developer onboarding guide

**Action**: Create comprehensive documentation in reporting repo `/docs/qe-etl/`

### 6. **Testing Framework**

**Missing Components**:
- Automated ETL validation tests
- Data quality checks
- Performance benchmarks
- Regression test suite

**Suggested Additions**:
- `/reporting/acceptance_testing/qe-etl/` - Test suite
- Integration with existing data comparison workflows
- Extend `.github/workflows/data_comparison.yaml` to support qe-etl

### 7. **ArgoCD Configuration** (if needed)

**Status**: Reporting service may need ArgoCD deployment to qe-etl

**Action**: 
- Review `/infrastructure/argocd/`
- Create `qe-etl.yaml` if reporting service needs to run in qe-etl
- Update ArgoCD application manifests

### 8. **Kustomize Overlays** (if needed)

**Status**: Similar to ArgoCD consideration

**Action**:
- Review `/infrastructure/kustomize/overlays/`
- Create `qe-etl/` overlay if needed

---

## Deployment Sequence

### Phase 1: Foundation (rpt-qe1)

1. **Network Setup**
   - Verify/establish VPC peering
   - Configure security groups
   - Update route tables

2. **Account Roles**
   ```bash
   cd reporting/infrastructure/pulumi/account-roles
   pulumi stack init organization/account-roles/qe-etl
   pulumi up
   ```

3. **Data Warehouse**
   ```bash
   cd reporting/infrastructure/pulumi/data-warehouse
   pulumi stack init organization/data-warehouse/qe-etl
   pulumi up
   ```

4. **Redshift Schema Initialization**
   ```bash
   cd reporting/migrations/ra-dw
   ./ra-dw-deploy.sh -s qe-etl -d init -l update -L
   ./ra-dw-deploy.sh -s qe-etl -d migrate -l update -L
   ```

### Phase 2: Source Databases (portal-qe1)

5. **Oracle RDS (Portal)**
   ```bash
   cd qe-tools/infrastructure/pulumi/qe-oracle-rds
   pulumi stack init organization/qe-oracle-rds/portal-qe1-portaldb-qe-etl
   pulumi up
   ```

6. **Load Portal Data**
   - Use GitHub Actions: `provision-oracle-rds.yaml`
   - Or manually:
   ```bash
   cd qe-tools/infrastructure/migrations
   ./eph-deploy.sh -d portal-qe1-portaldb-qe-etl -t all -f fp_qe-etl_baseline
   ```

7. **TBill Postgres**
   ```bash
   cd tbill/infrastructure/pulumi/rds-tbill-postgres
   pulumi stack init organization/rds-tbill-postgres/portal-qe1-tbill-qe-etl
   pulumi up
   ```

8. **Load TBill Data**
   - Use GitHub Actions: `liquibase_deploy.yaml`
   - Seed with test data

### Phase 3: ETL Infrastructure (rpt-qe1)

9. **Data ETL**
   ```bash
   cd reporting/infrastructure/pulumi/data-etl
   pulumi stack init organization/data-etl/qe-etl
   pulumi up
   ```

10. **DMS** (if using)
    ```bash
    cd reporting/infrastructure/pulumi/dms
    pulumi stack init organization/dms/qe-etl
    pulumi up
    ```

11. **Step Functions**
    ```bash
    cd reporting/infrastructure/pulumi/step-functions
    pulumi stack init organization/step-functions/qe-etl
    pulumi up
    ```

12. **Portal Users**
    ```bash
    cd reporting/infrastructure/pulumi/portal-users
    pulumi stack init organization/portal-users/qe-etl
    pulumi up
    ```

13. **Portal ETL**
    ```bash
    cd reporting/infrastructure/pulumi/portal-etl
    pulumi stack init organization/portal-etl/qe-etl
    pulumi up
    ```

### Phase 4: Validation and Testing

14. **Trigger Test ETL**
    - Manually trigger Step Functions
    - Verify data flows

15. **Create Baseline Snapshots**
    - Snapshot all databases
    - Document snapshot IDs

16. **Test Reset Workflow**
    - Run reset workflow
    - Verify restoration

---

## Developer Usability Considerations

### Local Development

**Portal Oracle RDS**:
- ✅ Existing infrastructure supports ephemeral RDS instances
- ✅ Automated data loading via GitHub Actions
- ✅ VPN access via workflows

**TBill Postgres**:
- ✅ Can connect via VPN and DBeaver/psql
- ⚠️ May need improved local seeding scripts
- **Recommendation**: Add `/db/seeds/` directory with sample data SQL

**Redshift**:
- ✅ Existing connection documentation in README
- ✅ Liquibase for schema management
- ⚠️ Direct access requires VPN and credentials
- **Recommendation**: Add qe-etl specific connection info to README

### ETL Development and Testing

**Current State**:
- ✅ Lambda functions can be tested locally with appropriate credentials
- ✅ Step Functions can be triggered manually
- ⚠️ No local orchestration

**Recommendations**:
1. **Local ETL Runner**: Create script to run ETL lambdas locally
   ```python
   # reporting/scripts/run_local_etl.py
   # Allows running ETL steps individually for debugging
   ```

2. **ETL Test Suite**: 
   - Add unit tests for lambda functions
   - Add integration tests against qe-etl environment
   - Use existing `acceptance_testing/` framework

3. **Data Fixtures**:
   - Create small, consistent test datasets
   - Store in `/reporting/tests/fixtures/`

### Workflow Improvements

**Recommendations**:

1. **One-Click Environment Setup**
   - Create composite workflow that runs all deployment steps
   - `.github/workflows/deploy-qe-etl-full.yaml`

2. **One-Click Data Reset**
   - Already suggested above

3. **Developer Dashboard**
   - Consider creating simple web dashboard showing:
     - Environment status
     - Last ETL run time/status
     - Database sizes
     - Quick action buttons (reset, trigger ETL, etc.)

4. **Improved Logging**
   - Ensure all lambdas use structured logging
   - Aggregate logs in CloudWatch Log Insights
   - Create saved queries for common debugging scenarios

5. **Cost Tracking**
   - Tag all qe-etl resources with `Environment: qe-etl`
   - Set up cost allocation reports
   - Create budget alerts

---

## Configuration Files Summary

### New Files Required

#### Reporting Repository

```
infrastructure/pulumi/account-roles/stacks/Pulumi.qe-etl.yaml
infrastructure/pulumi/data-warehouse/stacks/Pulumi.qe-etl.yaml
infrastructure/pulumi/data-etl/stacks/Pulumi.qe-etl.yaml
infrastructure/pulumi/dms/stacks/Pulumi.qe-etl.yaml
infrastructure/pulumi/step-functions/stacks/Pulumi.qe-etl.yaml
infrastructure/pulumi/portal-users/stacks/Pulumi.qe-etl.yaml
infrastructure/pulumi/portal-etl/stacks/Pulumi.qe-etl.yaml
infrastructure/pulumi/cloudwatch-alarms/stacks/Pulumi.qe-etl.yaml (optional)
infrastructure/pulumi/tbills/stacks/Pulumi.qe-etl.yaml (if needed)

migrations/ra-dw/ra-dw-deploy.config (add qe-etl stage)

docs/qe-etl/README.md
docs/qe-etl/architecture.md
docs/qe-etl/runbook.md

.github/workflows/reset-qe-etl-environment.yaml
.github/workflows/deploy-qe-etl-full.yaml (optional)
```

#### TBill Repository

```
infrastructure/pulumi/rds-tbill-postgres/stacks/Pulumi.portal-qe1-tbill-qe-etl.yaml

db/seeds/qe-etl/baseline-data.sql

docs/qe-etl-database.md
```

#### QE-Tools Repository

```
infrastructure/pulumi/qe-oracle-rds/stacks/Pulumi.portal-qe1-portaldb-qe-etl.yaml

infrastructure/migrations/fingerprints/fp_qe-etl_baseline.dmp (binary)

docs/qe-etl-oracle-database.md
```

---

## Risks and Mitigations

### Risk 1: Cross-Account Networking Issues

**Impact**: High - ETL cannot function without database connectivity

**Mitigation**:
- Test VPC peering early in Phase 1
- Create comprehensive network diagram
- Document all security group rules
- Set up monitoring for network connectivity

### Risk 2: Secret Management Complexity

**Impact**: Medium - Deployment delays, security issues

**Mitigation**:
- Use Pulumi secret management consistently
- Document all secrets in a secure location
- Use AWS Secrets Manager rotation where applicable
- Implement least-privilege IAM policies

### Risk 3: Data Volume and ETL Performance

**Impact**: Medium - Slow ETL, high costs

**Mitigation**:
- Start with small, representative datasets
- Monitor Redshift query performance
- Tune DMS replication instance size
- Consider Redshift RA3 nodes for better performance (if needed)

### Risk 4: Environment Drift

**Impact**: Medium - Inconsistency with other environments

**Mitigation**:
- Use Pulumi stack references where possible
- Maintain consistent naming conventions
- Regular audits of configurations
- Infrastructure as Code for all resources

### Risk 5: Cost Overruns

**Impact**: Medium - Budget concerns

**Mitigation**:
- Use smaller instance sizes (dc2.large, dms.t3.medium)
- Implement auto-shutdown for non-critical times (if possible)
- Set up cost alerts
- Regular cost review meetings

### Risk 6: Insufficient Test Data

**Impact**: Low-Medium - Incomplete ETL testing

**Mitigation**:
- Work with QE team to define data requirements
- Create data generation scripts if needed
- Document data lineage and dependencies
- Maintain data dictionaries

### Risk 7: Developer Onboarding Friction

**Impact**: Low - Slower adoption

**Mitigation**:
- Comprehensive documentation
- Video walkthroughs
- Pair programming sessions
- Slack channel for qe-etl questions

---

## Timeline Estimate

### Conservative Estimate (Assuming Single Engineer)

**Phase 1: Foundation** - 3-5 days
- Network setup: 1 day
- Account roles & data warehouse: 1 day
- Redshift initialization: 1 day
- Testing and troubleshooting: 1-2 days

**Phase 2: Source Databases** - 3-5 days
- Oracle RDS setup: 1 day
- Portal data loading: 1 day
- TBill Postgres setup: 1 day
- Testing and troubleshooting: 1-2 days

**Phase 3: ETL Infrastructure** - 5-7 days
- Data ETL module: 1 day
- DMS module: 1-2 days
- Step Functions: 1 day
- Portal Users & Portal ETL: 1-2 days
- Testing and troubleshooting: 1-2 days

**Phase 4: Validation & Documentation** - 3-5 days
- End-to-end ETL testing: 1-2 days
- Baseline snapshots: 0.5 day
- Reset workflow creation and testing: 1 day
- Documentation: 1-2 days

**Total: 14-22 days**

### Optimistic Estimate (Assuming Team of 2-3)

**Total: 8-12 days** (with parallel workstreams)

---

## Success Criteria

### Minimum Viable Environment

- ✅ All three source databases (Oracle, TBill Postgres, Reporting Postgres) provisioned and accessible
- ✅ Redshift cluster provisioned with schema initialized
- ✅ At least one ETL workflow (e.g., Portal ETL or Step Functions) functional
- ✅ Data can flow from at least one source to Redshift
- ✅ Basic monitoring (CloudWatch logs) in place
- ✅ Manual trigger for ETL workflows available

### Fully Functional Environment

- ✅ All source databases populated with baseline test data
- ✅ All ETL workflows (Portal ETL, Step Functions, Data ETL) functional
- ✅ DMS replication tasks operational (if used)
- ✅ Automated reset workflow functional
- ✅ Comprehensive monitoring and alerting
- ✅ Documentation complete and accessible
- ✅ Developer access configured (VPN, credentials, tools)
- ✅ Cost tracking and budget alerts configured

### Production-Ready Testing Environment

- ✅ All success criteria from "Fully Functional Environment"
- ✅ Automated test suite integrated with CI/CD
- ✅ Performance benchmarks established
- ✅ Disaster recovery procedures documented and tested
- ✅ Regular snapshot schedule configured
- ✅ Team training completed
- ✅ Integration with existing QE testing workflows

---

## Next Steps

### Immediate Actions (Week 1)

1. **Stakeholder Alignment**
   - Review this analysis with team
   - Prioritize components (ruthlessly)
   - Identify any missing requirements
   - Assign ownership

2. **Network Assessment**
   - Verify VPC peering status
   - Test connectivity between accounts
   - Document current network topology

3. **Begin Phase 1: Foundation**
   - Create Pulumi stacks
   - Deploy data warehouse
   - Initialize Redshift schema

### Short-Term Actions (Weeks 2-3)

4. **Deploy Source Databases**
   - Provision Oracle RDS
   - Provision TBill Postgres
   - Create baseline data dumps

5. **Deploy ETL Infrastructure**
   - Follow deployment sequence
   - Test individual components

### Medium-Term Actions (Weeks 3-4)

6. **Integration Testing**
   - End-to-end ETL validation
   - Performance testing
   - Troubleshooting and tuning

7. **Automation and Documentation**
   - Create reset workflows
   - Write comprehensive docs
   - Train team members

### Ongoing

8. **Iterate and Improve**
   - Gather feedback from users
   - Optimize costs
   - Enhance monitoring
   - Expand test coverage

---

## Conclusion

Setting up the **qe-etl** environment is a substantial but achievable undertaking. The existing infrastructure provides a solid foundation, with most components already built and proven in other environments (dev, qa, stage, prod).

The primary challenges are:
1. **Cross-account networking and security** between portal-qe1 and rpt-qe1
2. **Secret management** across accounts
3. **Data seeding and restore mechanisms** for rapid testing iteration
4. **Developer experience** to ensure the environment is practical and usable

By following the phased approach outlined above, prioritizing ruthlessly, and building for the long term with sound development practices, the team can deliver a reliable, scalable, and maintainable qe-etl environment that meets the testing needs while adhering to the stated mantras.

The estimated timeline of **2-4 weeks** (depending on team size and discovered issues) provides a realistic path to a functional environment, with ongoing improvements and optimizations continuing beyond the initial launch.

---

**Document Version**: 1.0  
**Date**: 2025-11-04  
**Author**: AI Analysis based on repository review


