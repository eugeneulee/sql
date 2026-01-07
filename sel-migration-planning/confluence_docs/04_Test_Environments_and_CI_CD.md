# Test Environments & CI/CD Pipeline

Our testing strategy relies on a modern, cloud-native infrastructure powered by AWS and managed through Infrastructure as Code (Pulumi). This setup provides fast, isolated, and scalable environments for both manual and automated testing.

## Environment Architecture

We utilize two types of environments in AWS, each serving a distinct purpose.

| Environment Type | URL Example | Purpose | Data Manipulation |
| :--- | :--- | :--- | :--- |
| **Long-Running** | `portal.qe.portal.icd.tech` | UAT, manual testing, and a "golden copy" data source. | **Strictly forbidden**. This environment must remain stable. |
| **Ephemeral** | `portal01.qe.portal.icd.tech`| **Automated testing**. Spun up and torn down for each CI run. | Encouraged. Tests create and destroy their own data. |

### The Power of Ephemeral Environments
For every test run triggered by GitHub Actions, Pulumi automatically provisions a complete, isolated environment in AWS, including a fresh RDS database instance. This process takes approximately **20 minutes**. After the tests complete, the entire environment is destroyed.

This approach is the cornerstone of our reliability strategy, as it **completely eliminates test data collisions** and ensures a clean slate for every run.

## CI/CD Pipeline: The Feedback Loop

Our CI/CD pipeline is orchestrated by **GitHub Actions**. The pipeline is designed to provide the right level of feedback at each stage of the development lifecycle, from committing code to deploying to production.

```mermaid
graph TD
    subgraph "Developer's Machine"
        A[Commit to `TP-XYZ` branch] --> B[Run Unit Tests];
    end

    subgraph "CI/CD Pipeline (GitHub Actions)"
        B --> C{Push to GitHub};
        C --> D[Deploy to Personal Dev Environment];
        D --> E[Run `@ciSmoke` tests];
        E --> F[Create Pull Request];
        F --> G[Run `@p0` E2E Tests on Ephemeral Environment];
        G --> H{Merge to `release-candidate`};
        H --> I[Deploy to QE Environments];
        I --> J[Run All `@p0`, `@p1`, `@p2` E2E Tests];
        J --> K[Deploy to Staging];
        K --> L[Run Performance Tests];
        L --> M[Deploy to Production];
    end
    
    style G fill:#d4edda,stroke:#c3e6cb
    style J fill:#d4edda,stroke:#c3e6cb
```

### What Runs Where?

| Environment | Trigger | Tests Executed | Purpose |
| :--- | :--- | :--- | :--- |
| **Dev** | Commit to `TP-` branch | Unit tests, Integration tests, `@ciSmoke` E2E tests | Provide rapid, early feedback to the developer on their personal branch. |
| **QE** | Merge to `release-candidate` | All E2E tests (`@p0`, `@p1`, `@p2`) | Full regression testing to ensure the release candidate is stable and ready for staging. |
| **Stage** | Manual Trigger | All performance tests (to be developed) | Validate non-functional requirements like load and stress tolerance before a production release. |
