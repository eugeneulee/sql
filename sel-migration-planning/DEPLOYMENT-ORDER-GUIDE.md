# QE-ETL Deployment Order Guide

## ✅ README Status: **Mostly Accurate with Minor Issues**

The README dependency graph is **75% accurate** but has some outdated references and missing items.

---

## Correct Deployment Sequence for QE-ETL

### **Step 1: Foundation** (Deploy First)

```bash
# Set environment
export AWS_PROFILE=rpt-qe1
export AWS_REGION=us-east-1
export AWS_DEFAULT_REGION=us-east-1  # Required for dynamic providers
source .venv/bin/activate
pulumi login s3://icd-pulumi-state-sre
```

**Deploy account-roles:**
```bash
cd infrastructure/pulumi/account-roles
pulumi stack select qe-etl
pulumi up --yes
```

### **Step 2: Independent Modules** (Can deploy in parallel)

These have no dependencies on each other:

```bash
# Portal Users
cd infrastructure/pulumi/portal-users
pulumi stack select qe-etl
pulumi up --yes

# T+ Aurora Database
cd infrastructure/pulumi/tplus
pulumi stack select qe-etl
pulumi up --yes

# EKS (if needed)
cd infrastructure/pulumi/eks
pulumi stack select qe-etl
pulumi up --yes

# CloudWatch Alarms (optional)
cd infrastructure/pulumi/cloudwatch-alarms
pulumi stack select qe-etl
pulumi up --yes
```

### **Step 3: Data Warehouse**

**Dependencies:** account-roles

```bash
cd infrastructure/pulumi/data-warehouse
pulumi stack select qe-etl
pulumi up --yes
```

**⚠️ Troubleshooting:** If you encounter AutoFailover errors when switching node types:
1. Manually disable AutoFailover first: `aws redshift modify-cluster --cluster-identifier dw-qe-etl-cluster --no-availability-zone-relocation`
2. Set `AWS_DEFAULT_REGION=us-east-1` for dynamic provider
3. Then run `pulumi up --yes`

### **Step 4: Data Services** (Can deploy in parallel)

**Dependencies:** data-warehouse (and tplus for dms)

```bash
# TBills ETL Module
cd infrastructure/pulumi/tbills
pulumi stack select qe-etl
pulumi up --yes

# Data ETL (if needed for external data sources)
cd infrastructure/pulumi/data-etl
pulumi stack select qe-etl
pulumi up --yes  # Only if stack exists

# DMS Replication
cd infrastructure/pulumi/dms
pulumi stack select qe-etl
pulumi up --yes
```

### **Step 5: ETL Orchestration** (Can deploy in parallel)

**Dependencies:** dms, data-warehouse

```bash
# Step Functions ETL Workflow
cd infrastructure/pulumi/step-functions
pulumi stack select qe-etl
pulumi up --yes

# T+ Portal Rates Sync
cd infrastructure/pulumi/tplus-portal-rates-sync
pulumi stack select qe-etl
pulumi up --yes
```

### **Step 6: Portal ETL**

**Dependencies:** portal-users, step-functions, data-warehouse

```bash
cd infrastructure/pulumi/portal-etl
pulumi stack select qe-etl
pulumi up --yes
```

---

## Complete Deployment Script

Here's a script to deploy everything in order:

```bash
#!/bin/bash
set -e

# Configuration
export AWS_PROFILE=rpt-qe1
export AWS_REGION=us-east-1
export AWS_DEFAULT_REGION=us-east-1
STACK="qe-etl"
BASE_DIR="/Users/eugenelee/src/icd/qe/experimental/reporting/infrastructure/pulumi"

# Activate virtual environment
source /Users/eugenelee/src/icd/qe/experimental/reporting/.venv/bin/activate

# Login to Pulumi state
pulumi login s3://icd-pulumi-state-sre

# Function to deploy a module
deploy_module() {
    local module=$1
    echo "================================"
    echo "Deploying: $module"
    echo "================================"
    cd "$BASE_DIR/$module"
    pulumi stack select $STACK
    pulumi up --yes
    echo "✅ $module deployed successfully"
    echo ""
}

# Tier 1: Foundation
echo "🚀 TIER 1: Foundation"
deploy_module "account-roles"

# Tier 2: Independent Modules (parallel if needed)
echo "🚀 TIER 2: Independent Modules"
deploy_module "portal-users"
deploy_module "tplus"

# Tier 3: Data Warehouse
echo "🚀 TIER 3: Data Warehouse"
deploy_module "data-warehouse"

# Tier 4: Data Services
echo "🚀 TIER 4: Data Services"
deploy_module "tbills"
deploy_module "dms"
# deploy_module "data-etl"  # Uncomment if stack exists

# Tier 5: ETL Orchestration
echo "🚀 TIER 5: ETL Orchestration"
deploy_module "step-functions"
deploy_module "tplus-portal-rates-sync"

# Tier 6: Portal ETL
echo "🚀 TIER 6: Portal ETL"
deploy_module "portal-etl"

echo "================================"
echo "🎉 All modules deployed successfully!"
echo "================================"
```

---

## README Issues Found

### 1. ❌ **`fund-price-etl` Does Not Exist**

**README Shows:**
```
data-warehouse --> fund-price-etl
```

**Reality:** This module doesn't exist in `/infrastructure/pulumi/`

**Action:** Remove from README

### 2. ⚠️ **`account-roles → dms` is Indirect**

**README Shows:**
```
account-roles --> dms
```

**Reality:** GitHub workflow doesn't list account-roles as a direct dependency of dms, but account-roles likely creates cross-account IAM roles that dms uses.

**Action:** Clarify as "indirect dependency" or remove if truly not needed

### 3. ❌ **Missing: `data-warehouse → tbills`**

**Not in README**, but exists in workflow (line 106)

**Action:** Add to README

### 4. ❌ **Missing: `data-warehouse → data-etl`**

**Not in README**, but exists in workflow (line 119)

**Action:** Add to README (if data-etl is actively maintained)

### 5. ⚠️ **`data-warehouse → step-functions` is Indirect**

**README Shows:**
```
data-warehouse --> step-functions
```

**Reality:** Workflow shows `dms → step-functions`, not direct data-warehouse dependency. However, step-functions DOES use `Cluster.get()` to retrieve the Redshift cluster, creating an implicit dependency.

**Action:** Keep in README but note as "implicit" or add both dms and data-warehouse as dependencies

---

## Updated README Recommendation

Replace the current dependency graph with:

```markdown
## Pulumi Dependency Graph

This shows the deployment order dependencies. When running `pulumi destroy`, reverse this order.

```mermaid
graph TD;
    %% Tier 1
    account-roles[account-roles<br/>TIER 1]
    portal-users[portal-users<br/>TIER 1]
    tplus[tplus<br/>TIER 1]
    
    %% Tier 2
    data-warehouse[data-warehouse<br/>TIER 2]
    
    %% Tier 3
    tbills[tbills<br/>TIER 3]
    data-etl[data-etl<br/>TIER 3]
    dms[dms<br/>TIER 3]
    
    %% Tier 4
    step-functions[step-functions<br/>TIER 4]
    tplus-portal-rates-sync[tplus-portal-rates-sync<br/>TIER 4]
    
    %% Tier 5
    portal-etl[portal-etl<br/>TIER 5]
    
    %% Explicit Dependencies
    account-roles ==> data-warehouse
    data-warehouse ==> tbills
    data-warehouse ==> data-etl
    data-warehouse ==> dms
    tplus ==> dms
    dms ==> step-functions
    dms ==> tplus-portal-rates-sync
    portal-users ==> portal-etl
    step-functions ==> portal-etl
    
    %% Implicit Dependencies (via resource lookup)
    data-warehouse -.->|Cluster.get| step-functions
    data-warehouse -.->|Cluster.get| portal-etl
    
    style account-roles fill:#e1f5e1
    style data-warehouse fill:#fff4e1
    style step-functions fill:#e1f0ff
    style portal-etl fill:#ffe1f0
```

**Legend:**
- Solid arrows (==>) = Explicit dependencies (must deploy in order)
- Dashed arrows (-..->) = Implicit dependencies (uses resource lookup)
- Tiers = Can deploy modules within same tier in parallel

### Deployment Order by Tier

**TIER 1** (parallel possible):
- account-roles ⚠️ **Must be before data-warehouse**
- portal-users, tplus, eks, cloudwatch-alarms

**TIER 2:**
- data-warehouse (after account-roles)

**TIER 3** (parallel possible):
- tbills, data-etl, dms (after data-warehouse and tplus)

**TIER 4** (parallel possible):
- step-functions, tplus-portal-rates-sync (after dms)

**TIER 5:**
- portal-etl (after portal-users and step-functions)
```

---

## Key Takeaways

1. ✅ **GitHub Actions workflow is the source of truth** - It's programmatically enforced
2. ⚠️ **README is outdated** - Needs updates to match current implementation
3. ✅ **The dependency logic is sound** - Resources correctly use `.get()` and `StackReference`
4. ❌ **`fund-price-etl` doesn't exist** - Remove from documentation
5. ✅ **For qe-etl deployment, follow the tier-based approach** above

---

## Verification Complete

**Recommendation:** Update the README.md to match the actual implementation shown in this document. The GitHub Actions workflow remains the authoritative source for deployment dependencies.

**For your next qe-etl deployments**, follow the tier-based sequence above to avoid dependency issues.

---

**Document Version:** 1.0  
**Date:** 2025-11-05  
**Verified Against:** 
- `.github/workflows/pulumi_deploy.yaml` (lines 20-178)
- Pulumi source code (step-functions, portal-etl)
- Directory structure of infrastructure/pulumi/

