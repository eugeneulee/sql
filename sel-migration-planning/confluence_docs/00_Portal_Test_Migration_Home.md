# Portal Test Migration: Executive Summary (Revised)

This space provides a high-level overview of the plan to migrate automated tests from the legacy `selenium3` repository to the new `portal-tests` repository. Following a detailed code analysis, the migration timeline has been revised to better reflect the project's current state.

## Table of Contents
1.  [Migration Strategy & Priorities](./01_Migration_Strategy_and_Priorities.md)
2.  [The Migration Process & Phases](./02_Migration_Process_and_Phases.md)
3.  [Contribution Guidelines for `portal-tests`](./03_Contribution_Guidelines.md)
4.  [Test Environments & CI/CD Pipeline](./04_Test_Environments_and_CI_CD.md)

---

## The Problem & The Solution

*   **Problem**: Our legacy `selenium3` suite is slow (4+ hours), unreliable, and built on outdated on-prem infrastructure.
*   **Solution**: Migrate to `portal-tests` (Playwright/TypeScript) on modern, cloud-native AWS infrastructure to create a test suite that is **fast (< 30 mins)**, **reliable (99%+ pass rate)**, and **efficient (< 6,000 focused tests)**.

## Revised Timeline: 29 Weeks

A thorough review of the existing `portal-tests` and `qe-tools` repositories revealed that significant foundational work—including critical page objects and infrastructure-as-code components—is already complete. This has allowed for a significant acceleration of the original timeline.

The total estimated duration for the migration is now **29 weeks**.

| Goal | Target Metric | How We'll Achieve It |
| :--- | :--- | :--- |
| **Speed** | **< 30 minute** execution time | Playwright sharding, parallel execution, ephemeral AWS infrastructure. |
| **Reliability** | **99%+ pass rate** (zero-flake gate) | Isolated tests using ephemeral databases spun up via Pulumi. |
| **Efficiency** | **< 6,000** focused E2E tests | Prioritize "happy path" user flows based on usage data; shift other tests to unit/integration level. |
| **Maintainability**| Reduced Debugging Time | Enforce stable selectors (`data-testid`), clear standards, and isolated data fixtures. |

### Guiding Principles: F.I.R.S.T
We will adhere to the FIRST principles for effective testing:
*   **F**ast: Provide rapid feedback.
*   **I**solated: Eliminate test data interdependencies.
*   **R**epeatable: Ensure tests are deterministic.
*   **S**elf-Validating: No manual checks needed.
*   **T**imely/Thorough: Cover risks at the appropriate test level.
