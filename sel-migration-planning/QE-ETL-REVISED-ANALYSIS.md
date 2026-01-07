# QE-ETL Environment - Revised Analysis Based on Actual Infrastructure

## Executive Summary

After thorough examination of the existing Pulumi stacks and configurations, **the qe-etl environment has already been substantially created and configured**. The scope of remaining work is **significantly smaller** than initially estimated.

### Key Finding: **Infrastructure Reuse Strategy**

The qe-etl environment is **NOT creating separate databases** for each source system. Instead, it **reuses existing QA infrastructure** and databases:

- **Portal Oracle**: Uses existing `qa2-db1.icdt.net` (same as QA)
- **TBill Postgres**: Uses existing `portal-qe1-tbill01` (same as QA)  
- **T+ Aurora**: Creates dedicated Aurora cluster in rpt-qe1 account
- **Redshift**: Creates dedicated cluster in rpt-qe1 account

This approach dramatically reduces deployment time, complexity, and ongoing maintenance costs.

---

## Infrastructure Analysis

### Accounts and VPCs

| Account | Account ID | VPC ID | Purpose |
|---------|-----------|--------|---------|
| **rpt-qe1** | 058264529872 | vpc-08359ed5d864fc889 | ETL infrastructure, Redshift, T+ Aurora |
| **portal-qe1** | 905418318418 | vpc-071bd4ea9f77571b0 | Portal Oracle, TBill Postgres (shared with QA) |

**Note**: Different VPCs require network connectivity (likely already established for QA).

---

## Stacks Created - Status Report

### ✅ Reporting Repository (rpt-qe1 account) - **10 stacks CREATED**

| Module | Stack File | Status | Key Configuration |
|--------|-----------|--------|-------------------|
| **account-roles** | `Pulumi.qe-etl.yaml` | ✅ Created | Account: 058264529872 |
| **data-warehouse** | `Pulumi.qe-etl.yaml` | ✅ Created | Single-node dc2.large, VPC: vpc-08359ed5d864fc889 |
| **step-functions** | `Pulumi.qe-etl.yaml` | ✅ Created | Python 3.12, 300s timeout, ENABLED |
| **portal-etl** | `Pulumi.qe-etl.yaml` | ✅ Created | References qa2-db1.icdt.net via secrets |
| **dms** | `Pulumi.qe-etl.yaml` | ✅ Created | dms.t3.medium, uses QA secrets for T+ |
| **portal-users** | `Pulumi.qe-etl.yaml` | ✅ Created | **Points to qa2-db1.icdt.net (shared with QA)** |
| **tplus** | `Pulumi.qe-etl.yaml` | ✅ Created | Aurora PostgreSQL 15.5 in rpt-qe1 VPC |
| **tplus-portal-rates-sync** | `Pulumi.qe-etl.yaml` | ✅ Created | Syncs rates between Portal and T+ |
| **tbills** | `Pulumi.qe-etl.yaml` | ✅ Created | SQS queue, portal_account_id: 747569181918 |
| **acm** | `Pulumi.qe-etl.yaml` | ✅ Created | Domain: qe.rpt.icd.tech |

**Notable Configuration**:
- All modules use **same VPC** (vpc-08359ed5d864fc889) as QA
- All modules use **same security groups** as QA
- All modules use **same subnets** as QA
- DMS references `tplus-qa-aurora-master-secret` (reusing QA secrets)

### ✅ QE-Tools Repository (portal-qe1 account) - **1 stack CREATED**

| Module | Stack File | Status | Purpose |
|--------|-----------|--------|---------|
| **qe-oracle-rds** | `Pulumi.portal-qe1-etl.yaml` | ✅ Created | Oracle SE2 19c, vpc-071bd4ea9f77571b0 |

**Configuration**:
- Engine: oracle-se2
- Version: 19.0.0.0.ru-2024-10.rur-2024-10.r1
- VPC: vpc-071bd4ea9f77571b0 (portal-qe1)
- Security groups: sg-00d6ca48834c1f0ac, sg-0ecf2c2bb3231213d

**⚠️ CRITICAL QUESTION**: Is this Oracle RDS actually being used, or is qe-etl using qa2-db1.icdt.net?

### ⚠️ TBill Repository (portal-qe1 account) - **0 NEW stacks**

**Finding**: qe-etl reuses the existing `Pulumi.portal-qe1.yaml` stack:
- Stack name: `portal-qe1-tbill01`
- Namespace: `tbill01`
- VPC: vpc-071bd4ea9f77571b0
- **Shared with QA environment**

---

## Critical Infrastructure Reuse Analysis

### Portal Oracle Database

**Configuration in portal-users module**:

| Stack | db_host | db_sid | db_schema | Account |
|-------|---------|--------|-----------|---------|
| **qa** | qa2-db1.icdt.net | qa2 | portal | rpt-qe1 |
| **qe-etl** | qa2-db1.icdt.net | qa2 | portal | rpt-qe1 |

**✅ Confirmed**: Both QA and QE-ETL use the **SAME** Portal Oracle database (`qa2-db1.icdt.net`).

**Secret Created**: `portal-qe-etl-warehouse-user-secret` in rpt-qe1 account
- Contains connection details to qa2-db1.icdt.net
- Used by portal-etl lambdas

**Implication**: No new Portal Oracle database is created for qe-etl. The `portal-qe1-etl` RDS stack may be:
1. For future use / testing isolation
2. Unused (verify with team)
3. For a different purpose

### TBill Postgres Database

**Configuration**:
- **Stack**: `portal-qe1-tbill01` (same as QA)
- **Database name**: tbill
- **VPC**: vpc-071bd4ea9f77571b0
- **Account**: portal-qe1 (905418318418)

**✅ Confirmed**: QE-ETL reuses the existing TBill Postgres instance used by QA.

### T+ Aurora Database

**Configuration in tplus module**:

| Stack | Engine | VPC | Account | New for qe-etl? |
|-------|--------|-----|---------|-----------------|
| **qa** | aurora-postgresql 15.5 | vpc-08359ed5d864fc889 | rpt-qe1 | No (existing) |
| **qe-etl** | aurora-postgresql 15.5 | vpc-08359ed5d864fc889 | rpt-qe1 | **✅ Yes (dedicated cluster)** |

**✅ Confirmed**: QE-ETL creates a **NEW** T+ Aurora cluster in rpt-qe1.

### Redshift Data Warehouse

**Configuration**:

| Stack | Cluster Type | Node Type | VPC | New for qe-etl? |
|-------|-------------|-----------|-----|-----------------|
| **qa** | single-node | dc2.large | vpc-08359ed5d864fc889 | No |
| **qe-etl** | single-node | dc2.large | vpc-08359ed5d864fc889 | **✅ Yes (dedicated cluster)** |

**✅ Confirmed**: QE-ETL creates a **NEW** Redshift cluster in rpt-qe1.

---

## Network Connectivity Analysis

### Cross-Account Access Required

**portal-etl lambdas** (running in rpt-qe1) need to access:
1. ✅ **Redshift** (same VPC: vpc-08359ed5d864fc889) - ✓ Direct access
2. ⚠️ **Portal Oracle** (qa2-db1.icdt.net - likely in portal-qe1 or shared network) - Needs investigation
3. ⚠️ **TBill Postgres** (portal-qe1-tbill01 in vpc-071bd4ea9f77571b0) - Needs cross-VPC access

### VPC Connectivity

**Observation**: The QA environment already solves this problem. How?

**Hypothesis**:
1. **VPC Peering**: vpc-08359ed5d864fc889 ↔ vpc-071bd4ea9f77571b0 already exists
2. **Shared Services Network**: qa2-db1.icdt.net may be accessible via DNS/routing
3. **Security Groups**: Already configured to allow rpt-qe1 → portal-qe1 traffic

**Required Verification**:
- [ ] Confirm VPC peering status
- [ ] Check route tables
- [ ] Verify security group rules
- [ ] Test connectivity from rpt-qe1 lambda to portal-qe1 databases

### Security Group Consistency Check

**portal-etl qe-etl stack**:
```yaml
security_group_ids:
  - sg-05f351e27e530cf97
  - sg-01816a59fa14faa60
  - sg-0ef024ce7f75e5054
  - sg-01d1d3aa0cb907cce
```

**portal-etl qa stack**:
```yaml
security_group_ids:
  - sg-05f351e27e530cf97
  - sg-01816a59fa14faa60
  - sg-0ef024ce7f75e5054
  - sg-01d1d3aa0cb907cce
```

**✅ IDENTICAL**: Same security groups used for both QA and QE-ETL.

### DMS Configuration

**qe-etl DMS stack references**:
- `source_secret_name: tplus-qa-aurora-master-secret`
- `target_secret_name: rsdw-qa-data-pipe-secret`

**⚠️ CONCERN**: DMS qe-etl is using **QA secrets**, not qe-etl-specific secrets.

**Implications**:
1. DMS will replicate from **QA T+ Aurora** to **QA Redshift** (not qe-etl clusters)
2. This appears to be a **configuration error** or intentional sharing
3. **ACTION REQUIRED**: Update DMS secrets to point to qe-etl resources

---

## Deployment Workflows Analysis

### GitHub Actions Status

**Searched for qe-etl in workflows**: ❌ **NOT FOUND**

**Key Workflows Examined**:

#### 1. `promote_deployment.yaml`

**Purpose**: Promotes images from dev → qa/stage/prod

**Flow**:
1. Parse image tag
2. Build analysis images (playwright/k6)
3. Promote reporting image to ECR
4. Promote pulumi image to ECR
5. **Deploy Pulumi stacks**
6. **Deploy Liquibase (warehouse)**
7. **Deploy Liquibase (tplus)**
8. Update ArgoCD

**Inputs**:
- `full_image`: Source image
- `stage`: Target stage (qa, stage, prod)
- `environment`: GitHub environment (QA, STAGING, PROD)
- `argo_tier`: ArgoCD tier (dev, qe, stage, prod)

**⚠️ Missing**: No `qe-etl` option in stage/environment

#### 2. `pulumi_deploy.yaml`

**Purpose**: Deploys all Pulumi modules for a given stack

**Modules Deployed** (in order):
1. account-roles
2. eks
3. cloudwatch-alarms
4. portal-users
5. expressfeed
6. tplus
7. data-warehouse
8. tbills
9. data-etl
10. dms
11. step-functions
12. tplus-portal-rates-sync
13. portal-etl

**Inputs**:
- `tag`: Image tag
- `environment`: GitHub environment
- `stack`: Pulumi stack name

**✅ Compatible**: Can be called with `stack: qe-etl` and appropriate environment

### Required Workflow Updates

#### Option 1: Extend `promote_deployment.yaml`

```yaml
inputs:
  stage:
    type: choice
    options:
      - dev
      - qa
      - qe-etl  # ADD
      - stage
      - prod
  environment:
    type: choice
    options:
      - DEV
      - QA
      - QE-ETL  # ADD
      - STAGING
      - PROD
  argo_tier:
    type: choice
    options:
      - dev
      - qe      # May already cover qe-etl
      - stage
      - prod
```

#### Option 2: Create dedicated `deploy_qe_etl.yaml`

Simpler approach for initial deployment and testing.

---

## Missing/Incomplete Components

### 1. ⚠️ **data-etl Module** - NO qe-etl stack

**Current stacks**:
- dev
- qa
- stage
- prod

**Missing**: `Pulumi.qe-etl.yaml`

**Action Required**: Create `data-etl/stacks/Pulumi.qe-etl.yaml` if data ingestion from external sources (Refinitiv, S&P) is needed for qe-etl.

**If NOT needed**: Document that qe-etl does not require data-etl (only uses internal sources).

### 2. ⚠️ **DMS Secret References** - Using QA secrets

**Current Configuration**:
```yaml
source_secret_name: tplus-qa-aurora-master-secret
target_secret_name: rsdw-qa-data-pipe-secret
```

**Expected Configuration**:
```yaml
source_secret_name: tplus-qe-etl-aurora-master-secret
target_secret_name: rsdw-qe-etl-data-pipe-secret
```

**Action Required**: 
1. Verify if QA secret reuse is intentional
2. If not, update DMS stack to reference qe-etl-specific secrets

### 3. ⚠️ **Liquibase Migrations** - qe-etl stage not in workflows

**data_warehouse_liquibase.yaml**:
```yaml
stage:
  options:
    - dev
    - qa
    - qe-etl  # NEEDS TO BE ADDED
    - stage
    - prod
```

**tplus_liquibase.yaml**: Similar update needed

**Action Required**: Add `qe-etl` stage option to both Liquibase workflows

### 4. ⚠️ **Database Initialization** - Pending deployment

**Redshift**: Needs schema initialization via Liquibase
- Workflow: `data_warehouse_liquibase.yaml`
- Task: `init` then `migrate`

**T+ Aurora**: Needs schema initialization via Liquibase
- Workflow: `tplus_liquibase.yaml`
- Task: `init` then `migrate`

### 5. ⚠️ **Secret Creation** - Verify all secrets exist

**Secrets that should exist** (need verification):

**rpt-qe1 account**:
- `dw-qe-etl-cluster-admin-secret` (Redshift master)
- `rsdw-qe-etl-data-pipe-secret` (Redshift data pipe user)
- `rsdw-qe-etl-liquibase-secret` (Redshift liquibase user)
- `portal-qe-etl-warehouse-user-secret` (Portal Oracle connection from rpt-qe1)
- `tplus-qe-etl-aurora-master-secret` (T+ Aurora master)
- `tplus-qe-etl-aurora-ra-data-pipe-secret` (T+ Aurora data pipe user)

**portal-qe1 account**:
- Oracle RDS secrets (if portal-qe1-etl RDS is used)
- TBill Postgres secrets (likely already exist for portal-qe1-tbill01)

**Action Required**: 
1. Run Pulumi stacks to create secrets automatically
2. Manually verify secret creation in AWS Secrets Manager
3. Test secret access from Lambdas

### 6. ⚠️ **Clarify portal-qe1-etl Oracle RDS Usage**

**Question**: Is the `portal-qe1-etl` Oracle RDS stack intended to replace qa2-db1.icdt.net?

**Current State**:
- Stack exists: `qe-tools/infrastructure/pulumi/qe-oracle-rds/stacks/Pulumi.portal-qe1-etl.yaml`
- portal-users qe-etl references: `qa2-db1.icdt.net`
- Appears **unused** or **for future isolation**

**Action Required**: Clarify with team:
1. Should qe-etl use dedicated Oracle RDS (portal-qe1-etl)?
2. Or continue using shared qa2-db1.icdt.net?
3. If switching, update portal-users stack configuration

### 7. ✅ **GitHub Environment** - Likely needs creation

**Required Environment**: `QE-ETL` or `rpt-qe1-etl`

**Variables/Secrets needed**:
- `AWS_ROLE_ARN`: IAM role for rpt-qe1 account
- `AWS_REGION`: us-east-1
- `AWS_ACCOUNT_ID`: 058264529872
- `OVPN_CONF_DEV`: VPN configuration
- `PULUMI_STATE_BUCKET`: s3://icd-pulumi-state-sre (likely already configured)

### 8. ⚠️ **Data Seeding** - No automated process defined

**Requirements**:
- Portal Oracle: If using dedicated RDS, need data loading process (qe-tools has workflows)
- TBill Postgres: Shared with QA, no action needed
- T+ Aurora: Need baseline data or replication setup
- Redshift: Dimension/lookup tables need seeding

**Action Required**: Define data seeding strategy

---

## Revised Effort Estimate

### **Phase 1: Configuration & Verification** - 1-2 days

**Tasks**:
1. ✅ Verify all Pulumi stacks are created correctly (stack list/preview)
2. ⚠️ Fix DMS secret references (update stack config, pulumi up)
3. ⚠️ Verify network connectivity (test from lambda or EC2 instance)
4. ⚠️ Verify all secrets exist (AWS console check)
5. ⚠️ Clarify portal-qe1-etl Oracle RDS usage (team discussion)
6. ✅ Create missing data-etl stack if needed (copy qa config, adjust, pulumi up)

**Effort**: 8-16 hours (1-2 days)

### **Phase 2: Deployment** - 1-2 days

**Tasks**:
1. ✅ Deploy/update all Pulumi stacks (use pulumi_deploy workflow or manual)
2. ✅ Initialize Redshift schema (Liquibase init + migrate)
3. ✅ Initialize T+ schema (Liquibase init + migrate)
4. ✅ Verify step functions deploy successfully
5. ✅ Verify portal-etl deploy successfully
6. ⚠️ Test end-to-end connectivity

**Effort**: 8-16 hours (1-2 days)

### **Phase 3: Workflow Integration** - 0.5-1 day

**Tasks**:
1. ⚠️ Add qe-etl to promote_deployment.yaml (if using promotion pattern)
2. ⚠️ Add qe-etl stage to Liquibase workflows
3. ✅ Create GitHub environment for QE-ETL
4. ⚠️ Test workflow execution

**Effort**: 4-8 hours (0.5-1 day)

### **Phase 4: Testing & Validation** - 1-2 days

**Tasks**:
1. ⚠️ Seed dimensional data to Redshift
2. ⚠️ Test portal-etl: Trigger manual execution
3. ⚠️ Test step-functions: Trigger manual execution
4. ⚠️ Test DMS: Verify replication
5. ⚠️ Validate data in Redshift
6. ⚠️ Test data reset/reload procedures
7. ✅ Document any issues and resolutions

**Effort**: 8-16 hours (1-2 days)

### **Total Revised Estimate: 3.5-7 days**

**Conservative**: 7 days (1 engineer)  
**Optimistic**: 3.5 days (1 engineer) or 2 days (2 engineers in parallel)

**Comparison to Original Estimate**:
- **Original**: 14-22 days
- **Revised**: 3.5-7 days
- **Reduction**: ~60-70% less effort

---

## Risk Assessment

### ✅ **Low Risk Items**

1. **Pulumi Stack Configuration** - Already created and mostly complete
2. **VPC/Security Groups** - Reusing QA configuration (already working)
3. **Lambda Functions** - Code already exists and working in QA
4. **Step Functions** - Definitions already exist and working in QA

### ⚠️ **Medium Risk Items**

1. **DMS Secret Configuration** - Need to update, but straightforward
2. **Database Initialization** - Liquibase workflows exist, just need execution
3. **Network Connectivity** - Should work like QA, but needs verification
4. **GitHub Workflow Integration** - Minor updates needed

### 🔴 **High Risk Items**

1. **Portal Oracle Database Confusion** - Unclear if using qa2-db1 or portal-qe1-etl RDS
   - **Impact**: High - affects ETL configuration
   - **Mitigation**: Clarify immediately with team, test connectivity
   
2. **Data Seeding Strategy** - No defined process for creating test data
   - **Impact**: Medium - blocks testing
   - **Mitigation**: Define minimal viable dataset, automate loading

---

## Questions for Team Discussion

### Critical Questions

1. **Portal Oracle Database**:
   - Should qe-etl use `qa2-db1.icdt.net` (shared with QA) or `portal-qe1-etl` RDS (dedicated)?
   - If dedicated, when will we switch over?
   - Do we need different data in qe-etl vs QA?

2. **DMS Configuration**:
   - Is using `tplus-qa-aurora-master-secret` in qe-etl DMS stack intentional?
   - Should it reference `tplus-qe-etl-aurora-master-secret` instead?

3. **Data Isolation**:
   - What level of data isolation is required between QA and QE-ETL?
   - Can they share Portal Oracle and TBill Postgres databases?
   - Or do we need separate databases for each?

4. **Data Seeding**:
   - What is the baseline dataset required for ETL testing?
   - How should we handle data refresh/reset?
   - Can we copy from QA or need custom test data?

5. **Deployment Strategy**:
   - Should we deploy qe-etl via promote_deployment workflow (like QA/stage/prod)?
   - Or use manual Pulumi commands initially?
   - What is the image promotion strategy?

### Non-Critical Questions

6. **data-etl Module**:
   - Is external data ingestion (Refinitiv, S&P) needed for qe-etl?
   - If not, document that qe-etl only tests internal ETL

7. **Monitoring**:
   - Should we set up CloudWatch dashboards for qe-etl?
   - What alerts are needed?

8. **Cost Management**:
   - What is the budget for qe-etl environment?
   - Should we auto-shutdown/pause resources when not in use?

---

## Recommended Next Steps

### Immediate (This Week)

1. **Team Meeting** (1 hour)
   - Review this analysis
   - Answer critical questions above
   - Assign ownership for remaining tasks

2. **Verify Current State** (2-3 hours)
   - Run `pulumi stack ls` for all qe-etl stacks
   - Check AWS console for created resources
   - Verify secrets exist in Secrets Manager
   - Test network connectivity (spawn test lambda in rpt-qe1)

3. **Fix DMS Configuration** (1-2 hours)
   - Update dms/stacks/Pulumi.qe-etl.yaml with correct secrets
   - Run `pulumi up` to apply changes

### Short-Term (Next 1-2 Weeks)

4. **Deploy Infrastructure** (1-2 days)
   - Run full Pulumi deployment for qe-etl stack
   - Initialize databases with Liquibase
   - Verify all resources created successfully

5. **Test ETL Workflows** (1-2 days)
   - Manually trigger portal-etl
   - Manually trigger step-functions
   - Verify data flows to Redshift
   - Document any issues

6. **Update Workflows** (0.5-1 day)
   - Add qe-etl to GitHub Actions workflows
   - Test automated deployment

7. **Documentation** (0.5-1 day)
   - Create qe-etl runbook
   - Document deployment procedures
   - Document troubleshooting steps

---

## Conclusion

The qe-etl environment is **much further along** than initially expected. The infrastructure-as-code has been created with **10 Pulumi stacks in reporting repo** and **1 stack in qe-tools repo**. 

The **infrastructure reuse strategy** (sharing Portal Oracle and TBill Postgres with QA) significantly reduces complexity and deployment time.

**Key Remaining Work**:
1. ✅ Verify/fix configurations (especially DMS secrets)
2. ⚠️ Clarify Portal Oracle database usage
3. ✅ Deploy Pulumi stacks
4. ✅ Initialize databases
5. ⚠️ Define data seeding strategy
6. ⚠️ Update GitHub workflows
7. ✅ Test end-to-end

**Revised Timeline**: **3.5-7 days** vs. original estimate of 14-22 days.

The main risk is **unclear requirements** around data isolation and the Portal Oracle database usage. Once clarified, execution should be straightforward given that all infrastructure patterns already exist and work in QA.

---

**Document Version**: 2.0 (Revised)  
**Date**: 2025-11-04  
**Author**: AI Analysis based on actual stack examination


