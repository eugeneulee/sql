# Migration Strategy & Priorities

Our migration strategy is guided by two core principles: **prioritize ruthlessly** and **build for the long term**. We will migrate only the most valuable tests and build a resilient framework that prevents the issues we faced with the legacy `selenium3` project.

## What Gets Migrated? A Data-Driven Approach

We will not migrate all 8,500 legacy tests. Instead, we use **Google Analytics usage data** to prioritize tests that cover the most critical, user-centric journeys.

### Prioritization Levels

Tests are categorized into three priority buckets based on user traffic.

| Priority | User Traffic (Page Visits) | Key Areas |
| :--- | :--- | :--- |
| **P0 - Critical** | > 50k | Trade Matrix, Account Matrix, Fund Matrix, Reporting. |
| **P1 - Important** | 10k - 50k | Dashboard, Trade Ledger, Account History. |
| **P2 - Secondary** | < 10k | Compliance Tab and other less-frequented pages. |

This ensures we focus our efforts on tests that provide the most value by covering what our users *actually do*.

### Guiding Rules for Test Selection:
*   ✅ **DO** automate "happy path" user workflows.
*   ✅ **DO** focus on end-to-end scenarios that cover a wide range of configurations.
*   ❌ **DO NOT** migrate tests for negative scenarios or edge cases; these belong in unit and integration tests.
*   ❌ **DO NOT** migrate tests that validate UI elements already covered by lower-level tests.

The goal is to **invert the test pyramid**, with a smaller number of robust E2E tests supported by a strong foundation of unit and integration tests.

## Migration Prioritization Flow

The following diagram illustrates our process for determining which tests to migrate.

```mermaid
graph TD
    A[Legacy Selenium3 Test Suite: 8,500 tests] --> B{Analyze Google Analytics Data};
    B --> C[P0: Critical Paths >50k visits];
    B --> D[P1: Important Paths 10-50k visits];
    B --> E[P2: Secondary Paths <10k visits];
    
    subgraph "Scope for portal-tests"
        C --> F[Migrate as E2E "Happy Path" Tests];
        D --> F;
        E --> G{Cover with Unit/Integration Tests?};
        G -- Yes --> H[Decommission Selenium3 Test];
        G -- No --> F;
    end

    style F fill:#d4edda,stroke:#c3e6cb
    style H fill:#f8d7da,stroke:#f5c6cb
```
