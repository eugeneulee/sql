# Selenium3 → Playwright Migration Plan (JIRA-structured)

[Unverified] — Counts are from generated CSVs (no external sources). `@US*`/`@DE*` tags excluded.

### Principles
- **Prioritize ruthlessly**: P0 = customer places trade → approval → payment sent; plus top GA pages.
- **Build for the long term**: stable POMs, deterministic data, ephemeral envs, zero-flake gating, CI-first.

### Tagging convention
- Preserve: `@portal`, `@admin`, `@tradeMatrix`, `@fundMatrix`, `@entityMatrix`, `@dashboard`, `@userConsole`, `@transactionsConsole`, `@accountConsole`, `@pagination`, `@smoke`, `@regression`, `@ro`.
- Add: `@p0`, `@p1`, `@p2`, `@customer`, `@adminApp`, `@ciSmoke`, `@ciFull`, `@ephemeralDb`, `@portalVm`, `@dataSetup`, `@isolated`, `@serial`.
- Exclude from reports: `@US*`, `@DE*`.

### GA-driven P0 (from `download.csv`)
- `@p0`: `/2gP/icd`, `/2gP/matrix/tradeMatrix`, `/2gP/matrix/accountMatrix`, `/2gP/matrix/fundMatrix`, `/2gP/reports/reportrequests`, `/2gP/matrix/entityMatrix`, `/2gP/matrix/dashboardTab`, `/2gP/tradeLedger/index`, `/2gP/accountHistory/index`.
- Always P0: trade placement → approval → payment flows.

### Inventory snapshot (from `out/selenium3_category_summary.csv`)
- `frontEnd/tradeTicket2gP`: files=83, raw=568, expanded=576
- `frontEnd/tradeMatrix`: files=3, raw=25, expanded=25
- `frontEnd/accountMatrix`: files=22, raw=249, expanded=249
- `frontEnd/fundMatrix`: files=8, raw=92, expanded=92
- `frontEnd/entityMatrix`: files=14, raw=109, expanded=109
- `admin/transactionConsole`: see CSV for complete breakdown; critical subareas include `verifyOrder`, `verifyTicket`, `autoPay`.
- Additional admin: `admin/userConsole`, `admin/internationalRatesConsole`, `admin/general/integrations` (see CSVs).

References:
- `out/selenium3_inventory.csv` (file-level counts and tags)
- `out/selenium3_category_summary.csv` (category summary)
- `out/portal_tests_inventory.csv` (current Playwright tests)
- `out/2gp_unit_inventory.csv` (2gP unit/integration tests)

### Test taxonomy (categories → files → tags)
- **Customer submit/approve (2gP)**: `frontEnd/tradeTicket2gP/submitAll/*.feature`, `frontEnd/tradeTicket2gP/approveTicket/*.feature` → `@portal @tradeTicket @submitAll|@approveTicket @p0`.
- **Admin verify/payment**: `admin/transactionConsole/.../verifyOrder/*.feature`, `.../verifyTicket/*.feature`, `.../autoPay/*.feature` → `@admin @transactionsConsole @verifyOrder|@verifyTicket|@autoPay @p0`.
- **Matrices**: `frontEnd/tradeMatrix|accountMatrix|fundMatrix|entityMatrix` → `@portal @<matrix> @p0`.

### Deduplication and overlap
- Consolidate repetitive permutations (e.g., matrix filters/columns, transaction states) via parameterization.
- Prefer unit/integration coverage in `2gP` for UI-only validations; keep E2E for workflow and cross-service checks.

## JIRA Epics, Stories, and Tasks (≤8 pts/story)

### Epic ST-EP0: P0 Trade-to-Payment Cutover (2 sprints)
- ST-001 [5]: Customer submit trade (subset)
  - Files: `frontEnd/tradeTicket2gP/submitAll/direct_submit_all.feature` (7), `.../custody_submit.feature` (8), `.../clearing_submit_all.feature` (8)
  - Tags: `@portal @tradeTicket @submitAll @p0`
- ST-002 [8]: Customer approval flows (subset)
  - Files: `frontEnd/tradeTicket2gP/approveTicket/direct_approve_ticket.feature` (16), `.../custody_approve.feature` (20), `.../clearing_approve_ticket.feature` (subset of 74)
  - Tags: `@portal @tradeTicket @approveTicket @p0`
- ST-003 [8]: Admin verify order (core)
  - Files: `admin/transactionConsole/.../verifyOrder/direct_verify_order.feature` (45), `.../clearing_verify_order.feature` (43), `.../custody_verify_order.feature` (31)
  - Tags: `@admin @transactionsConsole @verifyOrder @p0`
- ST-004 [5]: Admin verify ticket (core)
  - Files: `admin/transactionConsole/.../verifyTicket/direct_verify_ticket.feature` (44), `.../clearing_verify_ticket.feature` (35), `.../custody_verify_ticket.feature` (25)
  - Tags: `@admin @transactionsConsole @verifyTicket @p0`
- ST-005 [8]: Payment sent - AutoPay/SWIFT (core)
  - Files: `admin/transactionConsole/.../autoPay/verify_order_autoPay.feature` (52), `.../verify_order_mt103.feature` (18), `.../verify_order_mt101.feature` (16), `.../verify_order_mt202.feature` (15)
  - Tags: `@admin @transactionsConsole @autoPay @p0`
- Tasks
  - T-001: P0 data factories; deterministic IDs; cleanup (`@dataSetup`)
  - T-002: Allure annotations; `@ciSmoke` for `@p0`
  - T-003: Pulumi hooks for RDS/portal VM (`@ephemeralDb`, `@portalVm`)

### Epic ST-EP1: Foundation & CI/IaC (≤2 sprints)
- ST-101 [5]: Pulumi ephemeral env per run (RDS + portal VM)
- ST-102 [5]: GH Actions matrices by tags/persona; concurrency; zero-flake gate
- ST-103 [3]: Secrets via BitWarden/AWS SM
- ST-104 [3]: Allure publishing + retention
- ST-105 [5]: Data seeding library in `qe-tools` integrated with suites
- Tasks: Stack vars for `portal-dev1/qe1/stg1`, runbooks, SOPs

### Epic ST-EP2: Page Objects & Utilities (≤2 sprints)
- ST-201 [5]: Core auth + base page + fixtures (`@customer`, `@adminApp`)
- ST-202 [5]: Matrix POMs and grid utilities (shared)
- ST-203 [5]: Trade Ticket POMs (create/submit/approve/verify)
- ST-204 [5]: Transaction Console POMs (search/state/actions)
- ST-205 [5]: Integration client utils (email/SWIFT verifiers)
- Tasks: Stable selectors, retries policy, trace viewer, error normalization

### Epic ST-EP3: P0 Customer Top Pages (GA) (≤2 sprints)
- ST-301 [5]: Trade Matrix (`frontEnd/tradeMatrix` raw 25) → `portal-tests/src/test/customer/trades.spec.ts`
- ST-302 [8]: Account Matrix (raw 249)
- ST-303 [5]: Fund Matrix (raw 92)
- ST-304 [5]: Entity Matrix (raw 109)
- ST-305 [3]: Dashboard basics (`/2gP/matrix/dashboardTab`)
- ST-306 [3]: Trade Ledger navigation (`/2gP/tradeLedger/index`)
- ST-307 [3]: Report Requests essentials (`/2gP/reports/reportrequests`)

### Epic ST-EP4: Compliance & Redemption (≤2 sprints)
- ST-401 [5]: Compliance subset (P0/P1)
- ST-402 [5]: Full redemption representative flows (VNAV)
- ST-403 [3]: Early cutoff + notifications (subset)

### Epic ST-EP5: Admin Transaction Console Expansion (≤2 sprints)
- ST-501 [5]: Search/filter/state transitions (beyond P0)
- ST-502 [5]: Update/repair/suppress workflows
- ST-503 [5]: Strike price selection (subset)

### Epic ST-EP6: Integrations & Ingests (subset, ≤2 sprints)
- ST-601 [8]: Daily rates + EOD pos/bal smoke
- ST-602 [5]: BNYM/360T/Kyriba path checks
- ST-603 [5]: Email/web-service validations (subset)

### Epic ST-EP7: User/Admin Management (≤1 sprint)
- ST-701 [5]: User creation & validation (core subset)
- ST-702 [3]: Okta/SAML profile validations
- ST-703 [3]: Disable/deactivate flows

### Epic ST-EP8: Bulk Migration, Deduplication, Overlap (≤2 sprints)
- ST-801 [3]: Dedupe report & consolidation (matrix/order permutations)
- ST-802 [5]: Parameterize test data across funds/accounts
- ST-803 [3]: Remove E2E where `2gP` unit/integration suffices
- ST-804 [3]: Map selenium3 → Playwright and mark parity

### Epic ST-EP9: Sunset Selenium3/Jenkins (≤1 sprint)
- ST-901 [5]: Parallel run gate on `@p0` stability (flake=0)
- ST-902 [3]: Decommission Jenkins suite phases; GH-only
- ST-903 [2]: Archive selenium3, final exec sign-off

### CI/IaC and quality gates
- GH Actions: `@p0` on PRs; `@p1` nightly; `@p2` weekly. Allure preserved indefinitely; GH artifacts 30–60 days.
- Pulumi: ephemeral RDS + portal VM per run; seeded data; teardown post-run.
- Zero flake: quarantine via `@serial` only when necessary; aim to remove.
