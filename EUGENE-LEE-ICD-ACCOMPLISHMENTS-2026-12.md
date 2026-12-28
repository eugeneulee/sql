# Eugene Lee: Quality Engineering Lead, ICD (Sep 2023 – present)

*Career record, compiled 2026-12-13. Figures come from GitHub, Jira and repository queries run on 2026-12-13, or from dated workspace documents; an evidence log is available on request. Counts are as of 2026-12-13 unless another date is given.*

> **Before sharing externally:** fill the `[Eugene to fill]` markers, and check with the two colleagues named in sections 3, 4 and 6 before their names leave ICD. Ticket keys, links and per-person metrics are in a separate internal file, `EUGENE-LEE-ICD-ACCOMPLISHMENTS-2026-12-EVIDENCE-INTERNAL.md`. Do not attach that file.

---

## 1. Professional summary

I lead the Quality Engineering / SDET team at ICD, part of Tradeweb. ICD runs an institutional treasury and money-market trading platform. I joined in September 2023, built the company's Playwright end-to-end practice, and grew the team to three: me as Lead SDET plus two Senior SDETs. We are one of six engineering teams, and I report to the head of technology. `[Eugene to fill: direct-report status, people-management duties (reviews, hiring decisions), and how many developers / product teams QE supports.]`

What the work changed:
- **Faster feedback.** The admin application's integration suite had no CI. A manual run took 11+ hours over VPN. It now runs 1,853 tests in CI in about 14.5 minutes.
- **Silent failures now fail.** Pipelines that used to publish partial or broken results as green now stop and report.
- **Better-sized retirement plan.** A measured sample re-sized the browser-porting share of an 8,336-scenario legacy Selenium/Cucumber suite to about 3,957 scenarios. The rest belongs at cheaper test levels.

Our scope covers the whole test stack:
- browser E2E suites for the customer portal, admin console and internal tools
- unit and integration test tiers inside the core trading application
- test databases and environments as code
- CI quality gates
- test-health metrics and dashboards
- the legacy-suite retirement program

For context: across three years the team merged 845 pull requests across 37 repositories, and the three of us resolved 941 Jira items.

**Terms used below.**
- *Planning increment (PI):* a quarterly planning cycle.
- *CI leg:* one job or suite shard in a pipeline.
- *Fingerprint:* a versioned database snapshot that environments and CI load.
- *Major finding:* a review finding rated major severity.
- *Executed-test floor:* a minimum number of tests that must actually run, or the job fails.
- *Hermetic:* the run has no dependency on shared live systems.

## 2. At a glance

| Metric | Value |
|---|---|
| Admin-app integration suite | No CI → **1,853 tests in CI in 14m26s** (before: a manual run took 11+ hours over VPN). Runs on every PR; not yet merge-blocking |
| Legacy-suite browser-porting scope | Re-estimated at **~3,957 of 8,336** scenarios (47.5%, 95% CI 42.7–52.3%) from a 480-scenario stratified sample |
| Planning objectives | **All 32** Jira-tracked objectives delivered, late 2023 → summer 2026 increment (2025's first three increments had no Jira objectives). Current increment: 3 of 6 Done |
| Nightly E2E pass rate of executed tests | **99.03%**, pooled over 17 nightlies (Nov 16 – Dec 8, 2026; no earlier baseline on the same method) |
| Fall 2026 increment (Sep 1 – Dec 10) | **390** delivered work items and **452** merged PRs across 19 repos, team of three |
| Bugs filed by the team | **123** bug tickets (38 in dev teams' projects, 85 in our own). Fixed by developers, for example: a holdings-recalculation error, silent save failures, an accessibility defect |
| Team output, all time | **845** merged PRs, 37 repos; **941** Jira items resolved by the three of us. I reviewed **483** PRs by others |

## 3. Career arc at ICD

**Phase 1: Founding the function (Sep 2023 – mid 2024)**
- Started ICD's Playwright E2E suite (first commit 2023-09-06). It is the earliest Playwright suite in the org's repositories [Inference: by date]. Built in Allure reporting with history, tag-based selection, CI on GitHub Actions, and scheduled runs.
- Set up the QE team's documentation home and the org's defect priority/severity definitions (Jan 2024).
- Built a shared Playwright boilerplate. With Justin, built reusable clients for Oracle, Postgres, Redshift, the identity provider and the secrets store.
- Wrote SDET technical-screen exercises. [Inference] They were meant for hiring; their use is not verified.

**Phase 2: Expanding coverage (mid 2024 – 2025)**
- Grew the main customer-portal/admin Playwright suite, which a colleague started in May 2024. The three of us wrote most of it since: 279 merged PRs.
- Justin built mobile test automation (WebdriverIO, iOS/Android pipelines) and started the shared CI-actions repository.
- Led the epic for a production post-deployment synthetic suite (2025). Justin and Vitaly built most of the checks (login, consoles, a real small-trade round-trip, a SWIFT connectivity ping). I did the workflow plumbing.
- Founded the QE infrastructure repository (Apr 2025): Oracle test databases as code, plus an automated rebuild pipeline that produces versioned snapshots.
- Audited the 8,286-scenario legacy suite (Aug 2025) and wrote the test-migration and test-promotion process docs.

**Phase 3: Platform and standards (2026)**
- Consolidated the portal suite's CI into one pipeline (unit gate → E2E matrix → merge). Started acceptance-test frameworks for two more product frontends; those product teams now own them.
- Summer 2026 increment: 6/6 objectives and 10/10 committed coverage cells. Active E2E tests grew from 320 to 568.
- Fall 2026 increment: details in sections 5 and 6. My work spread from QE repos into the core application, environments and platform infrastructure: 16 repos in 2026.

## 4. Leadership and team building

**How I work.** I direct AI coding agents for analysis, review and drafting. Fan-out agents did only read-only work at scale: review swarms, audits and triage. Execution and verification ran in a single supervised session that I directed. Every agent finding counted as a lead until a test run proved it. I enforce this with hooks and proof gates (5.8). Where this document says "I diagnosed" or "I wrote", the work was often done this way.

- **Built the team and function.** I founded the QE team and wrote its mission statement and documentation home (2023). I grew the team to three. `[Eugene to fill: hiring process, how you developed each engineer, any promotions.]`
- **Review practice as coaching.**
  - I reviewed 483 PRs by others, including developers on other teams and senior technology leadership.
  - The arrangement: from Oct 2026, for my two engineers' PRs, a three-perspective review (architect, developer, SDET) with adversarial verification of each finding and my adjudication. Then I add fixes on the author's branch as separate commits, mutation-checked where feasible, and the author does the final review.
  - Example: on ten migration PRs, 15 major findings in test code were fixed before merge.
  - Before the model existed: a Sep 2026 review of a 7-PR test-data service stack was posted as 71 inline comments. It included an authentication flaw caught before merge, and it exposed that stacked PRs were getting no CI; that gap was fixed the next day.
  - *Caveat:* findings came from agent swarms that I adjudicated, and many raised majors were refuted in verification.
- **Influencing without authority.**
  - A senior leader's cross-repo PR series was blocked by a misconfigured PR gate. I diagnosed the root cause (wrong parent issue type), unblocked it, and strengthened the tests so they could catch real regressions. All four PRs merged.
  - In Sep 2026 I root-caused the org's initiative-authorization gate from its source. Once a valid authorizer re-set the field, all 36 of the team's blocked PRs went green the same day.
  - I created a QE Platform Engineering initiative (14 epics, scored with the org's prioritization method) and got it authorized. Authorization lapsed in December when the authorizer changed, and was re-set.
- **Planning and stakeholder communication.**
  - Wrote quarterly briefs for the head of technology with explicit caveats and a decision list.
  - Built next quarter's capacity model: about 26 net SDET-weeks against 44–69 demanded, 1.7–2.7x [Inference].
  - Built a 299-node feature taxonomy for a director. It showed the legacy suite reaching 72% of features vs 27% for Playwright, with 70 nodes untested by either.
- **Defect handoff.** After dev teams returned 16 QE-filed defects, I triaged 32 open defect tickets into PM-ready items (11 closed, 7 kept or refiled, 14 summarized). I adopted a rule: no tickets go onto another team's board until their PM has agreed.
- **Learning loop.** Every mistake gets a dated entry: what happened, root cause, reusable rule. I ran an evidence-based four-month retrospective across the team's ticket history and the org's incident records. It produced a prioritized action list. *Caveat:* curation of the entries has stalled since September.

## 5. Signature accomplishments

### 5.1 Built ICD's Playwright E2E practice
- **Situation:** In Sep 2023 browser coverage lived in a legacy Selenium/Cucumber suite. No Playwright suite existed in the org's repositories [Inference].
- **What I did:** On 2023-09-06 I made the first commit of a Playwright/TypeScript suite and built its base:
  - CI on self-hosted runners
  - Allure report history
  - tag-based selection
  - read-only vs read-write tags that show when a run needs a database rebuild
  - scheduled runs

  Justin added fixtures with generated data and Slack failure alerts. Vitaly added data-export and API-client tests. Another engineer also contributed substantially in 2024. I then published a shared Playwright template.
- **Result:** I am the repository's top contributor on its default branch. By Sep 2026 the company ran six Playwright suites across four teams.
- **Caveat:** No source shows the later suites were derived from mine; they came after it. From 2025 another product team owns this suite and wrote most of its later growth.

### 5.2 Built QE databases and environments as code
- **Situation:** [Inference] Earlier infrastructure-as-code stacks were incomplete, so test environments could not be rebuilt reproducibly.
- **What I did:** In Apr 2025 I founded the QE infrastructure repository and wrote most of it. It holds:
  - Pulumi stacks for Oracle databases, plus Liquibase migrations
  - a rebuild pipeline: a source export goes to object storage, an automated rebuild runs, and the output is a versioned snapshot that ephemeral databases and CI load

  Later I added replay of sprint database changes onto running databases, image mirrors and a merge-rebuild flow.
- **Result:** 22 database stack definitions (12 per-developer, 10 QE), all from one IaC path. The core application's containerized integration CI seeds from these snapshots.
- **Hardening (Oct 2026):** The pipeline had been failing silently: import errors went to a log nobody read, and an import kept running after CI exited. I made it fail loudly:
  - idempotent init
  - inline error classification
  - stop-on-fatal
  - wait scripts that fail
  - a published snapshot checksum

  The import fix held through 4 consecutive green rebuilds. A publish gate was proven both ways: a clean run published all 40 schemas, and a deliberately broken run was refused with zero objects uploaded.
- **Caveat:**
  - The DBA and other engineers contributed. Justin built an off-hours database scheduler; no cost saving was measured.
  - Stop-on-fatal is unverified on the live database service.
  - A proposed lineage gate was closed unmerged.
  - A Dec 2026 reload I ran rolled back the QE schema for about 31 hours.

### 5.3 Moved the core application's integration tests onto hermetic CI ("test in a box")
- **Situation:** The core Grails application behind the customer portal and admin console ran integration tests on a shared QA database under Jenkins. Its 266-spec admin suite had no CI at all; a manual run took 11+ hours over VPN. Failures showed as "Unstable", not red.
- **What I did:**
  - Each run now gets a private, seeded Oracle container, pinned by checksum, that replays pending database changes.
  - A hermetic SFTP stub replaced a live shared server.
  - Added a known-failures gate, executed-test floors (admin ≥1,700; core raised 140 → 240) and a timezone pin.
  - Built a local runner developers can use, and gave the developer talk.
- **Result:**
  - The admin suite went from 0 to 1,853 tests in CI; a full run takes 14m26s.
  - Change replay caught a broken database change at seed time, before deploy. The fix merged in 61 minutes. An earlier unreplayed change had kept every integration run red for about 19 hours while the cause was hunted.
  - A 13-agent triage of 4 full CI runs found exactly one real flake (the live SFTP host). The stub removed it.
- **Caveat:** The integration check runs on every PR but is **not yet required for merge**. A proposed pre-merge database-change gate was parked, not shipped.

### 5.4 Re-sized a legacy-suite retirement with data instead of a big-bang port
- **Situation:** The legacy suite carried significant security and maintenance debt: about 6,740 XPath locators, 1,700+ fixed sleeps and a discontinued framework. The suite grew from 8,286 scenarios (Aug 2025) to 8,336 (Sep 2026) to about 8,395 (Dec 2026) as dev teams added scenarios. The default plan was to port all of it to Playwright.
- **What I did:**
  - A filename-regex estimate was only 46% precise. I replaced it with a stratified random sample of 480 scenarios, each classified by reading its Gherkin steps (95–100% rater agreement).
  - Projected destinations: 47.5% browser E2E (CI 42.7–52.3%), 28.4% service-level, 15.9% unit, 8.3% delete.
  - Set the rule "route on maintenance, at the right test level" and a five-step retirement ladder.
  - I own the retirement initiative and wrote the quarter's objectives from a survey of 33 past objectives and 211 stories.
- **Result:**
  - The browser-porting share was re-estimated at about 3,957 of 8,336 scenarios. About 2,369 belong in backend service owners' suites.
  - 60% of the fall increment's 390 items ran under this one initiative.
  - Vitaly mapped 1,671 of 2,378 migrated scenarios as fully unit-covered.
- **Caveat:**
  - By design, no legacy scenarios have been retired yet; dual-run comparison comes first.
  - A "no new legacy tests" goal was not met (8.5).
  - The design doc is still a Draft, and other teams' adoption of the routing rule has not been measured.

### 5.5 Made the test pipeline able to fail, and made the health signal truthful
- **Situation:** A crashed CI leg could publish a partial report as green. One nightly report silently dropped to 754 tests, from about 1,050 observed before the drop [Unverified baseline] (full population 1,137). A leg had timed out and its results never uploaded. Metric feeds could die and look like a quiet, healthy repository.
- **What I did:**
  - Added executed-test floors, missing-leg gates, a zero-match tag gate and fail-fast helpers to the main E2E pipeline.
  - Built a shared CI action that publishes unit/integration results and coverage from four repositories (five codebases) into a metrics store, with per-tier staleness alerts.
  - Built one executive dashboard covering unit, integration and E2E health.
  - Found that branch coverage was under-reported by roughly a quarter to a half per module, while line coverage was accurate to within 0.25 points. I moved the headline dashboards to line coverage.
- **Result:**
  - The gate was proven live: 8/8 result sets, with 1,021 executed against a floor of 1,000.
  - The old staleness rule had masked a leg that was dead for 207 hours; the new per-tier rules catch that case.
  - The first metrics publish matched the test reports exactly (490/490).
  - Measured nightly pass rate: 99.03% of executed tests over 17 nightlies (median 99.26%, worst 96.94%).
- **Caveat:**
  - There is no earlier baseline on the same method.
  - The workflow badge is red nightly because of one leg.
  - The dashboard review raised 99 findings; three of six workstreams have shipped. The coverage-on-dashboard objective was reopened.
  - The dashboards went blank twice because of the shared cluster (5.7).

### 5.6 Root-caused environment failures that looked like test failures
In October, firefighting was estimated at 15–23% of team effort. Many nightly reds were environment defects, not code defects. Representative traces:
- **Cross-environment file race:** A sibling test environment was consuming the same SWIFT inbox: 33 vs 39 files over 40 hours, zero overlap. The cause was 16 environment configs cloned from one template. The config belonged to another team; I fixed it with their approval and added a prefix-collision guard. In the measured week the race accounted for about 30 of 94 reds. The SWIFT leg went to 153 passed / 0 failed, and two green nightlies closed the ticket.
- **Schema change recorded but never executed:** The QE trading API returned 500 on every request. I traced it to a long-standing schema change recorded as applied but never executed on the source database. I built a signature-gated repair and gated every snapshot export on it. The API leg went from all-500 to 264 passed / 1 failed / zero 500s.
- **Dead messaging bridge:** The portal-to-admin message broker pointed at a port with nothing listening. I hot-fixed it, proved it the same night, and then made it durable in IaC. This unblocked 2 specs that had cascaded into 29 skips. I also re-pointed 4 of 8 load-balancer target groups that had drifted. One target host was never provisioned (untracked), so it cannot be healthy.
- **Crash-looping service:** A report service had been crash-looping for months (tens of thousands of restarts) because its database user was missing from the snapshot lineage. I restored it, audited why three account rosters had drifted apart, and added a publish gate.
- **SFTP saturation:** Connection-limit hits went from 101 per 100 allowed to 0–1. File-translation service connections went from 34 to about 6.
- **App deploy ahead of schema:** I took a snapshot first, then applied three sprints of changes. The next two nightlies passed 37/37.
- **Caveat:** Several fixes were hand changes on live hosts. Some structural fixes sit in other teams' open tickets.

### 5.7 Incident response, including outages I caused
- **Observability outages (Nov and Dec 2026):**
  - November: the log and metrics clusters merged their membership rings. I diagnosed it, wrote the runbook, shipped the config fix and verified clean rings.
  - December: during a Kubernetes upgrade the metrics store lost quorum. I recovered zones with the SRE team and fixed a tracing crash loop caused by our own invalid config key. I measured 7–10 GiB of replay memory against a 512 MiB request and proposed the right-size fix.
  - Dashboards were fully restored in November and mostly restored in December; one zone keeps evicting until the memory fix merges. Metric pushes during both windows were lost. *Caveat:* the cluster is SRE-owned.
- **Report-history loss (my mistake):** A GitOps merge I was responsible for wiped months of test-report history. I led forensic recovery of nearly all of it and replaced prose merge gates with mechanical ones (story 8.8).
- **Schema rollback (my mistake):** A smaller one: a Dec 2026 proof reload I ran rolled back the QE schema, causing about 31 hours of red tests. It reinforced the snapshot-first rule.

### 5.8 Wrote the quality standard and turned it into mechanisms
- **What I did:**
  - Wrote a 10-section code-and-test quality standard, binding for the QE workspace's repositories. It covers:
    - probe-don't-assume
    - SOLID/DRY with recorded exceptions
    - test falsifiability with mutation checks
    - idempotency
    - "the pipeline must be able to fail"
    - Git/PR hygiene
  - Created about 86 Confluence pages. Among them: test authoring guidelines, per-stack unit/integration guidelines (Spock, Jest, Spring Boot), Allure reporting guidelines, test definitions and tags, and the defect severity definitions. I also wrote QE's section of an EU DORA ICT project-management policy.
  - Encoded the standard into enforced steps:
    - a pre-PR hook that blocks PR creation until a three-perspective review has run
    - a pre-merge readiness hook
    - a "prove-test" procedure: falsifiability statement, mutation check, run-twice, serial reruns
- **Result:** Replacing placeholder mail specs with 51 falsifiable ones surfaced a real production bug.
- **Caveat:**
  - The language and naming standards are unratified drafts.
  - My retrospective found that written rules alone did not change behavior; only mechanical gates did.
  - The hooks are local controls, not org branch protection, and I breached my own merge contract once.

### 5.9 Lowered the cost of writing tests at the right level
- **Situation:** I measured developer friction. A first legacy test took 2–4 hours to write; a first Playwright test took 2–4 days.
- **What I did:** Built a paved road:
  - scaffold generator
  - authoring skills
  - quickstart guide plus an environment "doctor" script
  - code-owners fast lane
  - PR template

  I briefed dev teams with a 19-slide test-platform deck and a containerized-database talk.
- **Result:** A timed proof ported a legacy scenario in 32 minutes, with mutation checks. Developers can now run the core application's integration suite themselves.
- **Caveat:** The 32-minute port was done by an SDET, not a developer. Developer adoption was not measured.

### 5.10 One-click production post-deploy check
- Replaced three separate manual synthetic runs with one workflow and one report. It fails unless exactly the expected 4 tests are selected and executed. The first production run went 4/4. I also made production synthetics holiday-aware so they stop false-alarming on market holidays.
- *Caveat:* only two production runs so far; the second failed one check on a rejected MFA code, cause not yet proven.

## 6. Team accomplishments: credit where due

**Justin Yoon, Senior SDET (joined Nov 2023)**
- Built a **test-data management API** end to end in one quarter:
  - typed REST service with mutual TLS
  - production-run block
  - audit logging of privileged changes
  - IaC and GitOps deploy
  - published TypeScript client

  He moved the portal suite's resets, fixtures and waits (and another suite's analytics test data) onto it, so those paths no longer embed privileged SQL. It is an audited, least-privilege replacement for direct database access. He wrote its follow-on roadmap; that roadmap is not yet authorized.
- Closed **all 8 Playwright capability gaps** that had justified keeping scenarios in the legacy suite:
  - FIDO2/WebAuthn sign-in, including a proxy fix
  - a custodian-bank mock service
  - per-service API-mock ports
  - forgot-password and login/white-label flows
  - an auto-pay matrix
  - daily rates and admin general

  This moved at least 50 scenarios.
- Built a **load-test harness** (k6) for sweeps and auto-allocation on production-sized masked data. Built an off-hours database scheduler with an IAM guardrail. Co-built a shared API-mocking service (Mountebank) with another engineer of near-equal contribution. Proposed a production-calibrated load-testing initiative; it is not yet authorized.
- Moved outbound file, SWIFT and email content checks to the service tier. The work surfaced real product defects, including a latent production defect found before customers were affected. The objective is still in progress.
- Earlier work:
  - test fixture layer and Slack alerts
  - database, auth and secrets clients
  - production post-deploy synthetics: login, dashboards, small-trade placement, secrets-based login
  - mobile automation (WebdriverIO, iOS/Android)
  - reporting-service tests
  - the shared CI-actions repository
  - a QE environment for data-warehouse ETL testing, with validation checks on six loads

**Vitaly Erokhin, Senior SDET (joined Aug 2024)**
- Led the **legacy-to-unit migration**: 149 PRs porting business-rule browser scenarios to Spock unit specs in the core application. They cover ingest feeds, trade-ticket lifecycle, compliance matrix, fund/NAV, consoles, sweeps and dividends. He built a multi-agent porting recipe. He ran all 21 port stories in the summer increment and all 60 in one fall sprint.
- Built the **migration dashboard** and a nightly legacy-vs-unit mismatch finder. Classified 1,671 of 2,378 migrated scenarios as fully unit-covered, and tagged the covered scenarios in the legacy suite.
- Remediated a CVE in the report-service images. Started the integration-tier migration (Dec 2026).
- Earlier work:
  - production synthetics: consoles, trade cancel, SWIFT ping, SSO login, and one consolidated production workflow
  - page objects for the main matrices and consoles
  - a QE environment stack
  - a test-observability integration
  - a secrets-manager CI action

**Team together.** In the summer 2026 increment we delivered all 10 committed trade-flow coverage cells. Two buckets had zero prior coverage: auto-verify and client file integration.
- Vitaly did the porting.
- Justin built the load-test track.
- I wrote the roadmap and the observability track.

*Caveats:* only one of three client-integration flows had merged by the end of the increment. The observability epic is still open. Three PRs were self-merged without review, which our retrospective named.

## 7. Resume-ready bullets
- Founded and led a 3-person QE/SDET function at an institutional trading platform. The team merged 845 PRs across 37 repositories, and the three of us resolved 941 Jira items over 3 years.
- Led a team that delivered all 32 Jira-tracked planning objectives from late 2023 through mid-2026.
- Started ICD's Playwright E2E practice (Sep 2023), with CI, Allure history and tag-based selection. It is the earliest Playwright suite in the org's repositories.
- Gave a 266-spec integration suite its first CI, on hermetic, checksum-pinned Oracle containers. 1,853 tests run in 14.5 minutes; before, there was no CI and a manual run took 11+ hours over VPN. The check runs on every PR but is not yet merge-blocking.
- Re-estimated a legacy-suite browser-porting backlog at about 3,957 of 8,336 scenarios, using a 480-scenario stratified sample (95–100% rater agreement). The rest routes to service and unit tiers.
- Built Oracle test databases as code (Pulumi, Liquibase, GitHub Actions): 22 stack definitions. Hardened the rebuild pipeline so it refuses to publish incomplete data, proven with a deliberate failure.
- Shipped a cross-repo test-metrics pipeline and an executive quality dashboard. Replaced a staleness rule that had masked a feed dead for 207 hours with per-tier alerts that catch it.
- Added executed-test floors and missing-leg gates to the main E2E pipeline, proven live, so a partial run now fails instead of publishing green. Measured the nightly pass rate at 99.03% of executed tests over 17 nightlies (no prior baseline).
- Found branch coverage under-reported by roughly a quarter to a half per module, and moved headline dashboards to line coverage, which was accurate to within 0.25 points.
- Reviewed 483 PRs by others. Built a review-and-fix practice for my team that fixed 15 major test-code findings before merge in one 10-PR batch, and caught a pre-merge authentication defect in an internal test-data service.
- Root-caused a cross-environment SWIFT file race behind about 30 of 94 reds in one measured week. The SWIFT suite went to 153 passed / 0 failed.
- Traced a schema change recorded as applied but never executed, which caused 100% API failures in QE, and shipped a gated repair. The API suite went to 264 passed / 1 failed.
- Wrote the QE workspace's quality standard and created about 86 documentation pages. Enforced key rules with pre-PR and pre-merge hooks.
- Led recovery from a report-history data-loss incident I caused. Recovered nearly all of it and replaced prose merge gates with mechanical ones.
- Ran AI coding agents under explicit verification rules (adversarially verified review swarms, mutation-checked fixes) during a quarter in which the 3-person team delivered 390 work items.

## 8. Interview story bank (STAR)

**8.1 Developing my engineers: review-and-fix as coaching.**
- *S:* My two engineers were shipping migration PRs at high volume. Earlier, comment-only review of one outside PR got 1 of 20 findings fixed.
- *T:* Keep the quality bar without slowing them down or taking over their work.
- *A:* For their PRs I ran a three-perspective review and adjudicated every finding. I committed fixes as separate commits on their branch, each explained in a comment and mutation-checked where feasible. The author did the final review, so they saw exactly what changed and why.
- *R:* All PRs in the first batches merged. In one 10-PR batch, 15 major findings were fixed before merge.
- *Gap:* I did not measure whether later PRs needed fewer fixes. `[Eugene to fill: 1:1s, growth goals, what each engineer took on independently, e.g. Justin's test-data platform and Vitaly's porting recipe.]`

**8.2 Incident RCA: "The tests weren't flaky; the environments were stealing files."**
- *S:* The SWIFT messaging leg had been red for two weeks and was treated as flaky.
- *T:* Decide whether the failures were test defects or environment defects.
- *A:*
  - Counted files on both sides. A sibling environment was consuming the same inbox: 33 vs 39 files over 40 hours, zero overlap.
  - Found that 16 environment configs had been cloned from one template.
  - With the owning team's approval, re-pointed them, fixed colliding message prefixes and added a guard script.
  - Filed a capacity ticket when the rollout exposed a cluster limit.
- *R:* In the measured week, about 30 of 94 reds traced to the race. The leg went to 153/0.
- *Lesson:* A failure that repeats identically on every retry is structural, not timing.

**8.3 Platform built: "Test in a box."**
- *S:* The 266-spec admin integration suite had no CI. A manual run took 11+ hours over VPN.
- *T:* Make integration failures fail the PR.
- *A:* Built a per-run seeded Oracle container with change replay, a hermetic SFTP stub, a known-failures gate, executed-test floors and a local runner. Then gave a developer talk.
- *R:*
  - 1,853 tests in 14m26s.
  - One broken database change was caught at seed time and fixed in 61 minutes; an earlier one had kept every run red for about 19 hours.
- *Honest gap:* The check is not yet merge-blocking. The org-level ticket to make it required is open and unassigned.

**8.4 Influence without authority: a blocked PR series and a blocked initiative.**
- *S:* A senior leader's cross-repo PR series was blocked by a misconfigured PR gate. Separately, all 36 of my team's PRs were blocked by the initiative-authorization gate.
- *A:*
  - I diagnosed the first block from the gate's behavior: the wrong parent issue type. While reviewing the series, I found tests that could not fail on a real regression and added mutation-checked fixes.
  - For the second, I read the gate's source to find what it actually checks.
- *R:*
  - All four PRs in the series merged.
  - Once a valid authorizer re-set the field, all 36 team PRs went green the same day.

**8.5 Pushback and a goal that did not land: "no new legacy tests after Nov 15".**
- *S:* I set a goal that dev teams stop adding tests to the legacy suite.
- *A:*
  - Swept every team's backlog. One dev team's active roadmap planned new legacy-suite work, including a capability gap (custodian-bank cancel paths).
  - Wrote up the conflict with talking points to take to their lead.
  - Sequenced the gap tickets; Justin then closed all 8 capability gaps.
- *R:* The capability excuses were removed, but the goal was not met: dev teams wrote all 40 legacy-suite feature commits that quarter.
- *Related:* separately, dev teams returned 16 QE-filed defects. I responded by triaging 32 tickets for PM review and adopting a "PM agrees first" rule.
- *Lesson:* Removing blockers is not adoption. A cross-team goal needs an owner decision on the other side.

**8.6 Prioritizing under a capacity limit.**
- *S:* Demand for next quarter far exceeded the team.
- *A:* Built a capacity model: about 36 SDET-weeks, about 26 left after reserve and a newly assigned triage duty, against 44–69 SDET-weeks demanded (1.7–2.7x) [Inference]. Turned the gap into an explicit list of decisions for the head of technology rather than an over-committed plan.
- *R:* Pending; the decisions are scheduled for the planning read-out. `[Eugene to fill after Dec 17: outcome.]`

**8.7 A defect QE caught that mattered.**
- *S/A:* My team filed a defect in the treasury-bill service: recalculating a holding replaced the position with the triggering trade's face value instead of rebuilding it from confirmed trades.
- *R:* A developer fixed it.
- `[Eugene to fill: how it was found, and the business exposure had it reached customers.]`

**8.8 A mistake and what changed: the report-history loss.**
- *S:* A GitOps PR I was responsible for was merged on approval and green checks alone, although its description carried a "do not merge" note. Auto-sync mounted an empty volume, and months of test-report history disappeared.
- *A:* Took forensic snapshots, found and restored the orphaned original volume, ran a filesystem undelete, rebuilt CI-backed projects from artifacts in order, extended artifact retention, and published a discontinuity notice.
- *R:* Nearly all history was back the next day. A short window is permanently lost.
- *What changed:* On GitOps repos a merge is a deploy. Gates must be mechanical (labels, draft state, hooks), never prose in a PR body. I wrote a merge-readiness contract and a pre-merge hook. Automated backup is in review, not yet live.
- *Verbal detail (interview only):* scale, recovery counts, and the fact that the merge happened during an agent-assisted merge sweep.

**8.9 Scaling a small team without lowering the bar.**
- *S:* A 3-person team owned a migration of thousands of scenarios plus platform work.
- *A:*
  - Agents did only read-only, corpus-scale work (review swarms, audits, triage).
  - Execution and verification ran in one supervised session that I directed.
  - Every finding counted as a lead until a test run proved it.
  - Vitaly built a multi-agent porting recipe.
  - I set the routing rule so work went to the cheapest correct tier.
- *R:* 390 work items and 452 merged PRs in one quarter. Throughput in H2 2026 was about 5x H1 [Inference: AI assistance is likely a factor; there is no counterfactual baseline].
- *Lesson:* Output velocity must match review capacity. I now plan review and approval bandwidth as a first-class constraint.

## 9. Skills and technologies demonstrated
- **Test automation:**
  - Playwright (TypeScript) with page-object and component-object design
  - Spock/Groovy unit and integration specs, Jest
  - Allure reporting
  - via the team: WebdriverIO, k6, API mocking (Mountebank)
- **Test strategy:**
  - test-pyramid routing
  - stratified sampling for scope estimation
  - falsifiability and mutation checking
  - flaky-test root-cause surveys
  - production synthetics
  - test-data management
- **CI/CD:**
  - GitHub Actions: composite and reusable actions, matrix pipelines, OIDC
  - CI gate design: executed-test floors, missing-leg gates
  - GitOps with Argo CD
- **Infrastructure:**
  - AWS: RDS Oracle, S3, IAM, Secrets Manager, EKS, ECR
  - Pulumi (Python), Liquibase, Oracle Data Pump
  - Docker, Kubernetes/Kustomize
  - Linux VM fleet hygiene
- **Observability:**
  - Grafana, Mimir (Prometheus), Loki, Tempo, Alloy
  - staleness alerting
  - coverage-metric validation
- **Domain:**
  - treasury/money-market trading flows
  - SWIFT MT/MX messaging
  - SFTP file integrations
  - compliance rules
- **Leadership:**
  - team founding and growth
  - standards authoring and review culture
  - quarterly planning and capacity modeling
  - executive reporting
  - cross-team incident response and RCA
  - AI-assisted engineering with verification discipline
