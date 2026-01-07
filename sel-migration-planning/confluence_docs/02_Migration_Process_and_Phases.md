# The Migration Process & Phases (Revised)

The test migration will be executed in **five distinct phases** over approximately **29 weeks**. This timeline is based on a detailed analysis of the existing codebase, which revealed that significant foundational work is already complete, allowing for an accelerated schedule.

## High-Level Migration Timeline (29 Weeks)

```mermaid
gantt
    title Test Migration Project Timeline (Revised)
    dateFormat  YYYY-MM-DD
    axisFormat %b %Y
    
    section Foundation
    Phase 1: Foundation & Infrastructure :crit, 2025-09-22, 3w

    section Implementation
    Phase 2: Core Page Objects & Utilities :2025-10-13, 6w
    Phase 3: Critical Path Migration :2025-11-24, 8w
    Phase 4: Bulk Migration & Consolidation :2026-01-20, 9w

    section Go-Live
    Phase 5: Integration & Optimization :2026-03-23, 3w
```

## Migration Phases Explained

| Phase | Duration | Key Goal & Deliverables | Justification for Revised Timeline |
| :--- | :--- | :--- | :--- |
| **Phase 1: Foundation & Infrastructure** | 3 Weeks | Establish AWS infrastructure, configure CI/CD pipelines, and build data management utilities. | Core Pulumi components for ephemeral databases already exist in `qe-tools`, reducing this from 4 to 3 weeks. |
| **Phase 2: Core Page Objects & Utilities** | 6 Weeks | Develop a comprehensive library of reusable Page Objects and utility functions. | Page objects for all P0 user-facing matrices and the admin transaction console already exist, reducing this from 8 to 6 weeks. |
| **Phase 3: Critical Path Migration** | 8 Weeks | Migrate P0 tests, focusing on critical user-facing workflows and admin trade approvals. | This remains the most labor-intensive phase, requiring careful migration of hundreds of scenarios. The 8-week estimate is appropriate. |
| **Phase 4: Bulk Migration & Consolidation**| 9 Weeks | Migrate remaining P1/P2 tests and non-trade-related admin tests, applying aggressive consolidation. | Efficiency gains from the mature framework allow a slight reduction from 10 to 9 weeks, even with the large volume of admin tests. |
| **Phase 5: Integration & Optimization** | 3 Weeks | Conduct final E2E integration testing, optimize for performance, and validate production readiness. | A solid foundation and continuous integration throughout the process allows this phase to be shortened from 4 to 3 weeks. |


## Process for Migrating a Test Suite

Migrating a feature from `selenium3` to `portal-tests` follows a clear, structured process.

```mermaid
graph TD
    A[Select Feature from Priority List] --> B{Does the feature have adequate `data-testid` attributes?};
    B -- No --> C[Create PR in 2gP Repo to add IDs];
    C --> D[Develop New Test in `portal-tests`];
    B -- Yes --> D;
    D --> E[Run New Test in CI against Ephemeral Environment];
    E --> F{Is the test stable and passing?};
    F -- No --> D;
    F -- Yes --> G[Get Stakeholder Sign-off];
    G --> H[Decommission Legacy `selenium3` test];

    subgraph Stakeholders
        direction LR
        I(Ryan Smyth)
        J(Darryl Jensen)
        K(Zac Strande)
    end
    
    G -- Approval --> I
    G -- Approval --> J
    G -- Approval --> K
    
    style H fill:#f8d7da,stroke:#f5c6cb
```

### Decommissioning `sel3` Tests
After a feature's tests are successfully running in the `portal-tests` CI pipeline, a formal sign-off from product and development managers is required before the corresponding legacy tests in `selenium3` can be removed. This ensures a safe and verified transition.
