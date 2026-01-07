# Contribution Guidelines for `portal-tests`

To ensure the new `portal-tests` repository remains fast, reliable, and easy to maintain, all contributions must adhere to the following guidelines. These standards are designed to prevent the anti-patterns that made the legacy `selenium3` project brittle and slow.

## 1. Test Selectors: No More Brittle XPaths

Flaky tests are often caused by unstable selectors. To combat this, we must prioritize stable, resilient element identifiers.

**Rule**: If a stable selector like a `data-testid` or unique `id` is not present on an element you need to interact with, you **must** open a pull request in the `2gP` application repository to add one.

### Selector Priority List

| Priority | Selector Type | Example | When to Use |
| :--- | :--- | :--- | :--- |
| **1 (Highest)** | `data-testid` | `getByTestId('submit-button')` | The preferred method for all elements. Should be unique and descriptive. |
| **2** | `aria-role` | `getByRole('button', { name: /submit/i })` | For semantic elements accessible to users (buttons, links, etc.). |
| **3** | Unique `id` | `locator('#unique-id')` | When a unique, static ID is available. |
| **4 (Avoid)** | CSS Class / Tag | `locator('.submit-btn')` | Only as a last resort; prone to breaking from style changes. |
| **5 (Forbidden)**| XPath | `locator('//html/body/div[4]/form/...')`| **Never use XPath.** It is tightly coupled to the DOM structure and extremely brittle. |

> **Case Study**: An audit of the early `portal-tests` codebase found **29 XPath selectors**. Many were absolute-pathed and broke with minor UI changes. This audit reinforces why adding `data-testid` attributes proactively is critical for long-term stability.

## 2. Test Data: Create Data On-Demand

**Rule**: All tests must be self-contained and create their own data. Never rely on data that is pre-loaded in the database.

The legacy `selenium3` tests suffered from data collisions because multiple tests would try to use or modify the same static records. The new `portal-tests` framework uses **ephemeral RDS databases** that are created and destroyed for each test run, guaranteeing isolation.

### Best Practices for Test Data:
*   **Use Data Factories**: Leverage the data generation utilities in `qe-tools` to create deterministic entities (users, accounts, funds) needed for your test.
*   **Tag Data Setup**: Use the `@dataSetup` tag for any tests that require fixture creation.
*   **Isolate Tests**: Ensure your test cleans up after itself or relies on the ephemeral nature of the database to avoid side effects.

## 3. Tagging Convention: Organize and Conquer

**Rule**: Every test must be appropriately tagged to control where and when it runs. This is essential for our CI/CD strategy.

### Key Tags:
| Tag | Purpose | CI/CD Trigger |
| :--- | :--- | :--- |
| `@p0` | Critical path, user-facing features (from GA data). | Runs on every Pull Request. |
| `@p1` | Important but less critical features. | Runs nightly. |
| `@p2`| Secondary features and less common paths. | Runs weekly. |
| `@ciSmoke`| A small subset of `@p0` tests for quick validation. | Runs on commits to personal dev branches. |
| `@ephemeralDb` | Test requires a clean, ephemeral database instance. | Triggers Pulumi to spin up a new RDS instance. |
| `@isolated` | Test cannot be run in parallel with other tests. | Use sparingly for debugging flaky tests; the goal is to have zero isolated tests. |

Proper tagging ensures we get the right feedback at the right time—fast checks on PRs and comprehensive suites running overnight.
