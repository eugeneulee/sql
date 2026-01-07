# Pulumi Dependency Verification Report

## Summary

The README.md dependency graph is **partially outdated** and contains inaccuracies. The actual implementation in GitHub Actions workflows provides a more accurate picture.

---

## Comparison: README vs Actual Implementation

### README Dependency Graph (Current Documentation)

```mermaid
graph TD;
    account-roles --> data-warehouse
    account-roles --> dms
    tplus --> dms
    data-warehouse --> dms
    data-warehouse --> step-functions
    data-warehouse --> fund-price-etl
    dms --> step-functions
    dms --> tplus-portal-rates-sync
    portal-users --> portal-etl
    step-functions --> portal-etl
```

### Actual Dependency Graph (from `.github/workflows/pulumi_deploy.yaml`)

```mermaid
graph TD;
    account-roles --> data-warehouse
    data-warehouse --> tbills
    data-warehouse --> data-etl
    data-warehouse --> dms
    tplus --> dms
    dms --> step-functions
    dms --> tplus-portal-rates-sync
    portal-users --> portal-etl
    step-functions --> portal-etl
```

---

## Detailed Analysis

### ✅ **Correct Dependencies** (Matches README)

| Dependency | Status | Verification |
|------------|--------|--------------|
| account-roles → data-warehouse | ✅ Correct | Line 93: `needs: pulumi-deploy-account-roles` |
| tplus → dms | ✅ Correct | Line 132: `needs: [pulumi-deploy-data-warehouse, pulumi-deploy-tplus]` |
| data-warehouse → dms | ✅ Correct | Line 132: `needs: [pulumi-deploy-data-warehouse, pulumi-deploy-tplus]` |
| dms → step-functions | ✅ Correct | Line 145: `needs: pulumi-deploy-dms` |
| dms → tplus-portal-rates-sync | ✅ Correct | Line 158: `needs: pulumi-deploy-dms` |
| portal-users → portal-etl | ✅ Correct | Line 171: `needs: [pulumi-deploy-portal-users, pulumi-deploy-step-functions]` |
| step-functions → portal-etl | ✅ Correct | Line 171: `needs: [pulumi-deploy-portal-users, pulumi-deploy-step-functions]` |

### ❌ **Incorrect/Missing Dependencies** (README Issues)

| README Shows | Reality | Issue |
|--------------|---------|-------|
| account-roles → dms | **INDIRECT ONLY** | DMS doesn't list account-roles in workflow `needs`, but may use resources created by it |
| data-warehouse → step-functions | **INDIRECT** | step-functions depends on dms, which depends on data-warehouse. Also uses `Cluster.get()` |
| data-warehouse → fund-price-etl | **DOES NOT EXIST** | No fund-price-etl module found in pulumi/ directory - outdated reference |
| **Missing:** data-warehouse → tbills | **EXISTS** | Line 106: `needs: pulumi-deploy-data-warehouse` |
| **Missing:** data-warehouse → data-etl | **EXISTS** | Line 119: `needs: pulumi-deploy-data-warehouse` |

### ✅ **Verified Code-Level Dependencies**

**step-functions → dms** (Line 79-81 in etl_workflow_trigger.py):
```python
return aws.dms.get_replication_task(
    replication_task_id=pg2rs_task_name
).replication_task_arn
```
- Looks up DMS replication task to trigger ETL on completion
- **MUST have DMS deployed first**

---

## Code-Level Verification

### How Dependencies Work

**1. step-functions depends on data-warehouse** (implicit via resource lookup):
```python
# step-functions/src/etl_workflow.py:293
redshift_cluster = aws.redshift.Cluster.get(cluster, f"dw-{stage}-cluster")
secret_arn = aws.secretsmanager.Secret.get(secret_name, f"rsdw-{stage}-data-pipe-secret").arn
```
- Uses `.get()` to retrieve existing Redshift cluster
- Uses `.get()` to retrieve existing secrets
- **This means data-warehouse MUST exist before step-functions**

**2. portal-etl depends on step-functions** (explicit via StackReference):
```python
# portal-etl/src/__main__.py:39-42
tplus_step_functions_stack = pulumi.StackReference(
    f"organization/step-functions/{stack}"
)
tplus_etl_arn_output = tplus_step_functions_stack.get_output("etl_state_machine_arn")
```
- Uses StackReference to get step-functions outputs
- **This means step-functions MUST be deployed before portal-etl**

**3. portal-etl depends on data-warehouse** (implicit via resource lookup):
```python
# portal-etl/src/etl_workflow.py:295-298
redshift_cluster = aws.redshift.Cluster.get(f"dw-{stage}-cluster", f"dw-{stage}-cluster")
warehouse_secret = aws.secretsmanager.get_secret_version(secret_id=f"rsdw-{stage}-data-pipe-secret")
```
- Uses `.get()` to retrieve existing Redshift cluster
- **This means data-warehouse MUST exist before portal-etl**

---

## Corrected Deployment Order

Based on the actual implementation, here's the **correct deployment sequence**:

### **Tier 1** (No dependencies)
1. `account-roles` - Must be first
2. `eks` - Independent
3. `cloudwatch-alarms` - Independent
4. `portal-users` - Independent
5. `expressfeed` - Independent (not in graph above)
6. `tplus` - Independent

### **Tier 2** (Depends on Tier 1)
7. `data-warehouse` - Depends on: account-roles

### **Tier 3** (Depends on Tier 2)
8. `tbills` - Depends on: data-warehouse
9. `data-etl` - Depends on: data-warehouse
10. `dms` - Depends on: data-warehouse, tplus

### **Tier 4** (Depends on Tier 3)
11. `step-functions` - Depends on: dms (and implicitly data-warehouse)
12. `tplus-portal-rates-sync` - Depends on: dms

### **Tier 5** (Depends on Tier 4)
13. `portal-etl` - Depends on: portal-users, step-functions (and implicitly data-warehouse)

---

## Missing Module Investigation

### `fund-price-etl` - Listed in README but NOT found

**Search Results:**
```bash
$ find infrastructure/pulumi -name "*fund*" -type d
# No results
```

**Conclusion:** The `fund-price-etl` module referenced in the README **does not exist** in the current codebase. This is likely:
- A planned module that was never created
- A renamed module (possibly merged into another ETL module)
- An outdated reference from old documentation

**Recommendation:** Remove this from the README

---

## Recommended README Updates

### Option 1: Update the Mermaid Graph

Replace the current graph with:

```mermaid
graph TD;
    %% Tier 1 - Foundation
    account-roles[account-roles]
    portal-users[portal-users]
    tplus[tplus]
    
    %% Tier 2 - Data Warehouse
    data-warehouse[data-warehouse]
    
    %% Tier 3 - Dependent Services
    tbills[tbills]
    data-etl[data-etl]
    dms[dms]
    
    %% Tier 4 - ETL Orchestration
    step-functions[step-functions]
    tplus-portal-rates-sync[tplus-portal-rates-sync]
    
    %% Tier 5 - Application ETL
    portal-etl[portal-etl]
    
    %% Dependencies
    account-roles --> data-warehouse
    data-warehouse --> tbills
    data-warehouse --> data-etl
    data-warehouse --> dms
    tplus --> dms
    dms --> step-functions
    dms --> tplus-portal-rates-sync
    portal-users --> portal-etl
    step-functions --> portal-etl
    
    %% Implicit dependencies (via resource lookup)
    data-warehouse -.->|implicit| step-functions
    data-warehouse -.->|implicit| portal-etl
```

### Option 2: Add Deployment Tiers Section

Add this section to the README after the graph:

```markdown
## Deployment Order by Tier

When deploying a new environment, follow this order:

### Tier 1: Foundation (can be deployed in parallel)
- `account-roles` ⚠️ **Must be first**
- `portal-users`
- `tplus`
- `eks`
- `cloudwatch-alarms`
- `expressfeed`

### Tier 2: Data Warehouse
- `data-warehouse` (depends on: account-roles)

### Tier 3: Data Services
- `tbills` (depends on: data-warehouse)
- `data-etl` (depends on: data-warehouse)
- `dms` (depends on: data-warehouse, tplus)

### Tier 4: ETL Orchestration
- `step-functions` (depends on: dms, data-warehouse)
- `tplus-portal-rates-sync` (depends on: dms)

### Tier 5: Application ETL
- `portal-etl` (depends on: portal-users, step-functions, data-warehouse)

**Note:** Items within the same tier can be deployed in parallel if desired.
```

---

## Implicit vs Explicit Dependencies

### Explicit Dependencies (via StackReference)
- **portal-etl → step-functions**: Uses `StackReference` to get outputs
- These MUST be deployed in order or Pulumi will fail

### Implicit Dependencies (via .get() resource lookup)
- **step-functions → data-warehouse**: Uses `Cluster.get()` and `Secret.get()`
- **portal-etl → data-warehouse**: Uses `Cluster.get()` and `get_secret_version()`
- These can technically run, but will fail at runtime if resources don't exist
- **Best practice:** Deploy in dependency order even for implicit dependencies

---

## Verification Commands

To verify the actual dependencies in your environment, run:

```bash
# From reporting/infrastructure/pulumi/

# Check for StackReference usage
grep -r "StackReference" --include="*.py" */src/

# Check for resource lookups (.get())
grep -r "\.get(" --include="*.py" */src/ | grep -E "(Cluster|Secret|Role)"

# Check GitHub Actions dependencies
grep -A 5 "needs:" .github/workflows/pulumi_deploy.yaml
```

---

## Conclusion

**Status:** ⚠️ **README is outdated and contains errors**

**Recommended Actions:**
1. ✅ **Update the Mermaid diagram** to match actual implementation
2. ✅ **Remove reference to `fund-price-etl`** (doesn't exist)
3. ✅ **Add missing dependencies:** data-warehouse → tbills, data-warehouse → data-etl
4. ✅ **Remove incorrect dependency:** account-roles → dms
5. ✅ **Clarify implicit vs explicit dependencies** in documentation
6. ✅ **Add tier-based deployment guide** for easier understanding

**Priority:** Medium - The GitHub Actions workflow is correct and enforces proper order, but developers relying on README may be confused.

---

**Generated:** 2025-11-05  
**Verified Against:** 
- `.github/workflows/pulumi_deploy.yaml`
- Pulumi source code in `infrastructure/pulumi/*/src/`
- Actual directory structure

