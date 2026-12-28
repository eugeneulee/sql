# Evidence index for EUGENE-LEE-ICD-ACCOMPLISHMENTS-2026-12.md (INTERNAL — DO NOT SHARE OUTSIDE ICD)

Methods:
- GitHub counts: `gh api search/issues` in org icd-tech, run 2026-12-13.
- Commit counts: `git log origin/HEAD --no-merges` on local clones fetched around 2026-12-09/10.
- Jira counts: JQL count queries run 2026-12-13.
- Workspace docs live at /Users/eugene.lee/src/icd/experimental/.
- "memory/" means /Users/eugene.lee/.claude/projects/-Users-eugene-lee-src-icd-experimental/memory/.
- Figures marked "doc" were taken from a workspace document or dated working note and were not re-measured.

## Per-person figures (kept out of the shareable doc)

| Person | Merged PRs | PRs reviewed (others') | ST items Done | Fall-2026 PRs / items |
|---|---|---|---|---|
| Eugene | 328 (23 repos); by year 16/35/26/251 | 483; by year 11/87/65/320 | 384 | 196 / 153 |
| Justin | 215 (19 repos); 8/44/34/129 | 403 | 226 (2024: 73) | 91 / 63 |
| Vitaly | 302 (11 repos, 156 in 2gP); 0/29/44/229 | 194 | 331 | 165 / 162 |

- Team total: 845 PRs across 37 repos.
- 941 ST items Done for the three; 1,040 for all ST assignees, of which about 99 are other people (e.g. Victor Alemany, team membership unconfirmed).
- Year buckets for all of ST: 50/222/171/597.

## Claim → source

| Claim (section) | Source |
|---|---|
| Merged PRs, 845 / 37 repos (1, 2) | gh search `org:icd-tech is:pr is:merged author:<eugeneulee\|yoonjustin\|vitalyicd>`; /tmp/ghhist/*.tsv |
| 941 Jira items (1, 2, 7) | JQL `project = ST AND resolution = Done AND assignee = "<name>"` (384+331+226) |
| First PRs / join dates (1, 6) | ir-tests#1 (2023-09-11), ir-tests#14 (Justin, 2023-11-04), ir-tests#137 (Vitaly, 2024-08-02). These are first-PR dates, not HR dates |
| Reviews 483 (2, 4, 7) | gh search `reviewed-by:<u> -author:<u>`. Includes comment-only reviews and unmerged PRs; 3 are dependabot |
| One of six engineering teams; reports to head of tech (1) | memory/icd-team-roster.md; task context |
| Part of Tradeweb (1) | Task context. Confirm wording before external use |
| ir-tests founded 2023-09-06; 237/152/30 default-branch commits; earliest Playwright suite by date (3, 5.1) | `git -C ir-tests log --reverse`. "First" is [Inference]: no source proves no earlier Playwright work existed. Victor Alemany has 212 commits across all refs (31 on default branch) |
| Six suites / four teams (5.1) | SELENIUM3_RETIREMENT_STAKEHOLDER_DECK.pptx slide 4 |
| Template, tech screens (3) | icd-playwright-template#1; sdet-tech-screen01/02/-py contributors API. Hiring use [Unverified] |
| portal-tests created by Victor Alemany (ST-323); team 279 PRs (111/106/62) (3) | `git -C portal-tests log --reverse`; portal-tests#11 |
| Post-deploy synthetics epic (3, 6) | ST-745 (Eugene). Justin: ST-719/720/721/724/727/754/777/813. Vitaly: ST-722/723/725/726/728/772/773/775/778/795/807. Eugene: ST-786, portal-tests#101, playwright-txapi.yml |
| playwright-all.yml consolidation (3) | ST-1273, portal-tests#235 (portal-tests only) |
| Frontend acceptance frameworks, now other teams' (3) | ST-1146/1150. compliance-frontend: Eugene 15 commits vs Nick Lang 6, Craig Millis 6 (Mojo Jojo-owned). internal-tools: Eugene 4, Darryl Jensen 5 (IR-owned) |
| Summer increment = PI26-3: 6/6, 10/10, 320→568 (3, 6) | PORTAL_TESTS_PROGRESS_PI26-4.pptx slide 13; memory/st1351-pi263-retro-closeout.md. Do NOT use the deck's 183→348. ST-1261 still Implementing; PRs #297–299 self-merged |
| qe-tools founded 2025-04-23; 225 commits; 22 stack files (5.2) | qe-tools#1; `ls qe-tools/infrastructure/pulumi/qe-oracle-rds/stacks/Pulumi.*.yaml`. The Situation line is [Inference] from Confluence 799440904 ("not functionally complete") |
| Rebuild hardening (5.2) | qe-tools#66/#67/#80/#82/#96; ST-2115/2117/2180/2188/2183; db#714 (runs 39065915948 / 39066620448). STOP_JOB on live RDS [Unverified]; qe-tools#97 closed unmerged; ST-2499 (12-09 rollback, ~31 h) |
| Admin suite 1,853 / 14m26s / was 11+ h manual over VPN; 61 min; ~19 h; 13-agent triage (5.3) | 2GP-ADMIN-TEST-PLATFORM-DEV-BRIEF-2026-10.pptx slide 3; PI26-4-2-SPRINT-REVIEW.pptx slides 4, 5, 16; ST-1625/1497/2138/2067/2189; 2gP#2030/#2039 |
| Integration check not required (5.3, 8.3) | gh api branch protection on 2gP master (12-10: 7 unit checks only); ST-2266 To Do, unassigned. Delta gate parked in ST-2139 |
| Retirement model (5.4) | SELENIUM3_RETIREMENT_STAKEHOLDER_DECK.pptx slide 6; TEST_STANDARD_ADOPTION_PI26-4_DESIGN.md §2.4 (Draft); POR-2567. Suite size 8,286 (Confluence 958529642, 2025-08), 8,336 (deck, 2026-09), ~8,395 (SDET-PI26-4-COMPLETED-WORK §2.1) |
| 60% under POR-2567; 1,671/2,378 (5.4, 6) | SDET-PI26-4-COMPLETED-WORK-2026-12.md §1, §2.1; ST-2384 |
| Fall increment = PI26-4: 452 PRs, 390 items (2, 8.9) | gh search merged:2026-09-01..2026-12-10 (re-run gives 452; the doc snapshot said 450); SDET-PI26-4-COMPLETED-WORK-2026-12.md §1 |
| Objectives 32/32 (2, 7) | JQL `project = ST AND issuetype = Objective`: 39 total, 35 Done. No objectives exist for PI25-1..3. 2024-08/09 objectives unassigned; 8 of the 32 are Justin's (ST-162/164/254/264/265/268, ST-1041). PI26-4: ST-1624/1625/1626 Done; ST-1603 and ST-1623 In Progress; ST-1622 Under Review; ST-2066 (Vitaly) In Progress |
| 123 bugs filed (2) | JQL: reporter in team AND project not in (ST) AND issuetype = Bug → 38; project = ST AND issuetype = Bug AND reporter in team → 85. Dev-fixed: NP-1436, NP-1433, NP-1434 (Anthony Ciccarello). Some ST bugs may be test/env bugs |
| Gates, 754 drop, proof run 39918930048 (5.5) | portal-tests#383/#384/#394; ST-2269/2270; memory/pt-all-754-drop-investigation.md (~1,050 baseline [Unverified]; 1,137 − 383 = 754) |
| 99.03% nightly (2, 5.5) | SDET-PI26-4-COMPLETED-WORK-2026-12.md §2.6 (doc; from report job logs, not recomputed). Admin leg red nightly since 11-16 |
| Metrics pipeline, 207 h, 490/490, coverage distortion (5.5) | ST-1584/2056/2140/2112/2081; PI26-4-2-SPRINT-REVIEW.pptx slide 10 (206.9 h masked; new rules would catch it — no source says it fired); dev brief slide 10 (27.7–45.5% per module; 30.26% vs 40.36%; ≤0.23 pts). 490/490 from doc. Four repos: 2gP (incl. admin module), tbill, transtool, internal-tools |
| Firefighting 15–23%; SFTP 101/100 → 0–1/100; 34 → ~6 (5.6) | SDET-PI26-4-COMPLETED-WORK-2026-12.md §2.12 (doc) |
| SWIFT race 153/0; 30 of 94 (5.6, 8.2) | transtool#110 (MJ config, approved by Thomas Santillan); portal-vm#62/#65; ST-2285; run 43893725635; memory/st2285-transtool-suite-overlay-thief.md; memory/ptall-week-review-1116.md (week 11-09..11-16) |
| TX API 500s (5.6) | qe-tools#75; 2gP#2029; ST-2165/2182; EC-3559; job 113556864232 (ec-2181, ~13 months old) |
| Messaging bridge, 4 of 8 TGs (5.6) | portal-vm#71; ST-2342 (closed on Eugene's call before the confirming nightly); run 44003342332. admin01 never provisioned, untracked |
| Crash loop (~58k restarts) (5.6) | memory/degraded-trio-repair.md; ST-2239; qe-tools#92/#101 |
| tbill DB catch-up 37/37 (5.6) | ST-2348; nightlies 44551443009, 44760261329 |
| Observability incidents (5.7) | sre-argo#209/#218/#223 (#223 OPEN); SRE-3360 (24 h soak [Unverified]); ST-2496/2498 |
| Report-history loss (5.7, 8.8) | ST-2121/2201/2268; sre-services#54/#57/#66; sre-argo#224; memory/st2121-allure-data-loss-incident.md. ~10 months for 28 projects lost; 29 projects live after restore; carve recovered 95,923 files / 44 GiB; 4-day window (09-30..10-03) permanently lost |
| CODE_QUALITY.md, hooks (5.8) | CODE_QUALITY.md; .claude/hooks/pre-pr-review-gate.sh, pre-merge-gate.sh; pt#390 self-merge breach |
| ~86 Confluence pages; DORA (5.8) | CQL creator=currentUser() (creator, not necessarily sole author; includes templates/notes); Confluence 1002274911, 178782285, 666828842 (DORA, 7 views) |
| 51 falsifiable mail specs → production bug (5.8) | ST-1509; EC-3599 |
| Paved road, 32-min port, 2–4 h vs 2–4 days (5.9) | portal-tests#344–#348; dev brief slide 14 |
| One-click post-deploy (5.10) | portal-tests#414 (run 47441571301, 4/4); portal-tests#349 / ST-2186; ST-2492 open; ST-2493 |
| Review-and-fix model (4, 8.1) | memory/review-and-fix-scope.md (standing 10-15; first run 2gP#2031–2035 on 10-13); memory/2gp-prs-2080-2089-review-fix.md (15 majors); qe-tools#59 1 of 20 (RETROSPECTIVE-2026-10-02.md) |
| tdm-api stack review, Sep 2026 (4) | memory/tdm-api-pr-stack-review.md (97 findings, XFCC impersonation in mtls.plugin.ts, 71 inline comments, comment-only; stacked-PR CI fixed via ST-1614) |
| Senior leader's PR series (4, 8.4) | RYAN-ST-2167-TALKING-POINTS-2026-10-12.md; ST-2167; transtool#95, 2gP#1915, report-runner#99, selenium3#263 (Ryan Smyth's PRs) |
| 36 PRs unblocked 2026-09-16 (4, 8.4) | memory/pi26-4-1-sprint-execution.md (POR-2567 re-set by Dale Quantz; Eugene diagnosed) |
| POR-2582 (4) | memory/qe-platform-initiative-por2582.md; Jira (Authorized as of 12-13, re-set ~12-10) |
| Capacity model, taxonomy (4, 8.6) | SDET-PI27-1-PROPOSALS-2026-12.md §1; FEATURE-TAXONOMY-COVERAGE-2026-10-08.md |
| Defect handoff 32 → 11/7/14; 16 bounced (4, 8.5) | SDET-PI26-4-COMPLETED-WORK-2026-12.md §6; PM-REVIEW-DIGEST.md; memory/qa-defect-handoff-bounce-1201.md (ST-2362..2377); memory/pm-gate-before-cross-team-tickets.md |
| Nov-15 freeze conflict (8.5) | memory/nov15-selenium3-freeze-conflicts.md; ST-2184; 40 selenium3 .feature commits by dev teams (SDET-PI26-4-COMPLETED-WORK §6) |
| Holdings defect (8.7) | NP-1436 (fixed by Anthony Ciccarello) |
| Learning loop / retro (4) | knowledge-export/knowledge/_inbox.md (331 entries); RETROSPECTIVE-2026-10-02.md (872 tickets, 131 incidents, 4:1) |
| Justin: tdm-api, gaps, load test, scheduler, mountebank (6) | ST-1292/1308; ST-1626 (objective assigned to Eugene); tdm-api#1–#42; portal-tests#315/#321/#322/#355; ir-tests#285; ST-2224/2225/2119/2001/2003/1957/1786/1999; ST-1359; qe-tools#63/#64; POR-2598 (Pending), POR-2600 (unassigned, Pending); mountebank contributors yoonjustin 26 / aciccarello 25. Raw credentials elsewhere [Unverified] |
| Justin: service tier (6) | ST-1489; ST-1623 In Progress (32 stories open); 2gP#2219 (latent prod defect, 7-day log check); 17 defects filed (ST-2381, ST-2382 etc., To Do, unrouted; link to spec work [Inference]); 6 PRs CHANGES_REQUESTED |
| Vitaly: ports, dashboard, CVE (6) | ST-2068/1457/2384/2385/2069; selenium-migration-dashboard#1; selenium3#307 (merged 12-10); SRE-3325. icd-common line coverage ~+1.6 pts (doc) |
| H2 ≈ 5x H1 (8.9) | /tmp/ghhist monthly aggregation (103 vs 506). AI cause is [Inference] |

## Known gaps
- No HR-verified hire dates; join dates are first-PR dates.
- Mentoring and hiring evidence is indirect.
- Org-wide adoption of the routing rule and standards has not been measured.
- Victor Alemany's team membership is unconfirmed, so his work is excluded from team credit.
- Much 2026 work was done with AI agents in Eugene's sessions; the body states this in the "How I work" paragraph.
