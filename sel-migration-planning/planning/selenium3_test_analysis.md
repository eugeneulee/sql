# ICD Test Framework Migration Plan

## 1. Executive Summary

This document outlines the migration plan for moving the ICD End-to-End (E2E) testing framework from the legacy Java/Groovy-based `selenium3` repository to the new TypeScript/Playwright-based `portal-tests` repository. The plan also includes decommissioning the legacy Jenkins-based infrastructure in favor of a modern, scalable solution using Pulumi for Infrastructure as Code (IaC).

**Guiding Principles:**
*   **Prioritize Ruthlessly:** We will focus on migrating the most critical tests first, based on application usage data and business impact, to ensure a rapid and valuable return on investment.
*   **Build for the Long Term:** The new framework will be built with scalability, maintainability, and reliability as core tenets. We will not sacrifice sound development practices for short-term gains.
*   **Reduce Redundancy:** This migration provides an opportunity to analyze existing test coverage, eliminate duplicate or low-value tests, and identify gaps in our testing strategy.

**Key Objectives:**
*   Migrate 100% of critical E2E test scenarios to the new Playwright framework.
*   Decommission the legacy `selenium3` test repository and its associated Jenkins infrastructure.
*   Establish a robust, scalable, and maintainable test automation suite that can be easily extended.
*   Improve test reliability and reduce flakiness.
*   Provide clear, actionable reporting for all test runs.

This plan will be organized into a series of Epics, Stories, and Tasks, mirroring a Jira project structure to ensure clarity and trackability for all stakeholders.

## 2. Current State Analysis

This section provides a detailed breakdown of the existing test landscape, including the application's own unit and integration tests, the legacy E2E tests, and the progress made on the new framework.

### 2.1. Application Test Coverage (`2gP` Repository)

[INFERENCE] The `2gP` repository contains the source code for two distinct web applications: the main customer-facing portal (`2gP/2gP`) and an internal admin portal (`2gP/admin`). Both applications are built using the Grails framework (a Groovy-based web framework) for the backend and a JavaScript (React) frontend. The repository contains a substantial number of unit and integration tests, providing a foundational layer of test coverage.

#### 2.1.1. 2gP (Customer Portal) Test Taxonomy
*   **Groovy Unit Tests:** `2gP/2gP/src/test/groovy/`
    *   **Description:** These tests cover backend services, controllers, and utilities within the Grails application. They are executed without needing a running application instance.
    *   **File Count:** Approximately 200+ `.groovy` spec files.
    *   **Key Areas Covered:** Account History, Compliance, Dashboard, Fund Matrix, Login, Matrix, Trade Ticket, User Management.
*   **Groovy Integration Tests:** `2gP/2gP/src/integration-test/groovy/`
    *   **Description:** These tests validate the interaction between different backend components and may require a database connection or other external services.
    *   **File Count:** Approximately 50+ `.groovy` spec files.
    *   **Key Areas Covered:** ACLs, Compliance Rules, Fund Matrix services, Reporting, Trade Ledger, Trade Ticket services.
*   **JavaScript/TypeScript Unit Tests:** `2gP/2gP/src/main/webapp/2gP/components/`
    *   **Description:** These Jest-based tests cover the React components of the frontend application, ensuring they render correctly and handle user interactions as expected.
    *   **File Count:** Approximately 100+ `.test.js`, `.test.tsx` files.
    *   **Key Areas Covered:** Allocation Profiles, Compliance Wizard, Customer User Admin, Trade Ledger components, Password components, Data Consent modals.

#### 2.1.2. Admin Portal Test Taxonomy
*   **Groovy Unit Tests:** `2gP/admin/src/test/groovy/`
    *   **Description:** Similar to the 2gP portal, these tests cover the backend logic of the admin application.
    *   **File Count:** Approximately 300+ `.groovy` spec files.
    *   **Key Areas Covered:** Admin Controllers, AutoPay, Configuration Management, Custody/Union Bank integrations, Event Transformers, Fix Messages, International Rates, Swift Messaging.
*   **Groovy Integration Tests:** `2gP/admin/src/integration-test/groovy/`
    *   **Description:** Integration tests for the admin application's backend services.
    *   **File Count:** Approximately 200+ `.groovy` spec files.
    *   **Key Areas Covered:** AutoPay services, Channel Management, Custody integrations, Database services, Event Flows, Fix/TradeWeb, Fund Matrix, Swift Messaging.
*   **JavaScript/TypeScript Unit Tests:** `2gP/admin/src/main/webapp/`
    *   **Description:** Jest-based tests for the admin portal's React frontend components.
    *   **File Count:** Approximately 50+ `.test.js`, `.test.tsx` files.
    *   **Key Areas Covered:** Admin Forms, Customer Management, External Rights, Fix Messages, International Rates Console, Sponsor Console, Transaction Console.

### 2.2. Legacy E2E Test Suite (`selenium3` Repository)

[INFERENCE] The `selenium3` repository is a mature, large-scale E2E test suite built with Java, Groovy, Selenium, and Cucumber. It tests both the 2gP and Admin portals from a user's perspective, interacting directly with the UI.

#### 2.2.1. Selenium3 Test Taxonomy by Feature Area

*   **Admin - General (192 Scenarios):**
    *   **Description:** Covers core administrative functionalities, including data ingestion, integrations, login, pricing, and system jobs.
    *   **Feature File Path:** `selenium3/src/test/resources/features/admin/general/`
    *   **Tags:** `@Admin`, `@Ingest`, `@Integration`, `@Login`, `@Pricing`, `@SweepJob`, `@Swift`
*   **Admin - Consoles (700+ Scenarios):**
    *   **Description:** Extensive test coverage for the various consoles within the admin portal used for managing transactions, users, and system utilities. The Transaction Console has the largest and most complex set of tests.
    *   **Feature File Path:** `selenium3/src/test/resources/features/admin/` (excluding `general`)
    *   **Tags:** `@AdminConsole`, `@TransactionConsole`, `@TradeTicketAdmin`, `@UserConsole`, `@UtilitiesConsole`
*   **Frontend - Core Portal (400+ Scenarios):**
    *   **Description:** Tests the main features of the customer-facing portal, including matrices, dashboard, reporting, and user profile management.
    *   **Feature File Path:** `selenium3/src/test/resources/features/frontEnd/` (excluding `tradeTicket2gP`)
    *   **Tags:** `@Frontend`, `@AccountMatrix`, `@EntityMatrix`, `@FundMatrix`, `@Dashboard`, `@Reports`, `@ComplianceMatrix`
*   **Frontend - Trade Ticket (200+ Scenarios):**
    *   **Description:** Dedicated test suite for the multi-faceted trade ticket workflow in the customer portal, covering approvals, edits, compliance, and various transaction types.
    *   **Feature File Path:** `selenium3/src/test/resources/features/frontEnd/tradeTicket2gP/`
    *   **Tags:** `@TradeTicket`, `@ApproveTicket`, `@EditTransaction`, `@Compliance`, `@FullRedemption`, `@Wire`
*   **Use Cases & End-to-End Workflows (50+ Scenarios):**
    *   **Description:** These tests cover complete end-to-end user workflows, often spanning multiple pages and functionalities, to simulate real-world usage patterns.
    *   **Feature File Path:** `selenium3/src/test/resources/features/useCases/`
    *   **Tags:** `@UseCase`, `@E2E`, `@Workflow`, `@ASNAV`, `@VNAV`
*   **Other & Tools (Unquantified):**
    *   **Description:** This category contains a mix of tests for specific services (e.g., `complianceMicroservice`), non-ready features, internal tools, and data setup scripts. Many of these may not be candidates for direct migration but require analysis.
    *   **Feature File Path:** `selenium3/src/test/resources/features/Other/`, `selenium3/src/test/resources/features/complianceMicroservice/`, etc.
    *   **Tags:** `@Tools`, `@DemoSetup`, `@SSAE18`, `@NotReady`

### 2.3. New Framework & Infrastructure (`portal-tests`, `qe-tools`, `portal-vm`)

The new test automation ecosystem is built on modern technologies and best practices.

*   **Test Framework (`portal-tests`):**
    *   **Technology:** TypeScript, Playwright.
    *   **Structure:** Well-organized with clear separation of tests, page objects, fixtures, and utilities.
    *   **Current Coverage:** Foundational tests exist for Admin login, Customer login, Account/Entity Matrix, Dashboard widgets, and T-Bill trading. There appears to be an initial focus on establishing the framework and covering some high-priority areas. [UNVERIFIED] The existing coverage seems to be a proof-of-concept or the initial phase of migration.
    *   **Integrations:** The framework includes AWS SDK clients, indicating direct interaction with cloud services for setup, teardown, and validation, which is a significant improvement over the legacy system.
*   **Infrastructure (`qe-tools`, `portal-vm`):**
    *   **Technology:** Pulumi (Infrastructure as Code).
    *   **Scope:** The Pulumi code manages a comprehensive set of resources, including:
        *   **`portal-vm`:** Core application infrastructure (EC2, ALB, S3).
        *   **`qe-tools`:** QE-specific resources like Oracle RDS databases and service roles.
    *   **State:** [INFERENCE] The infrastructure appears to be functional and capable of supporting the test environment needed for the Playwright tests.

## 3. Migration Strategy & Prioritization

The migration will be executed in phases, prioritizing features based on business criticality, which is informed by application usage analytics. Our goal is to deliver value quickly by focusing on the most frequently used parts of the application first.

### 3.1. Prioritization Framework

Test migration will be prioritized based on the following page visit statistics from Google Analytics. This ensures that we are securing the most critical user workflows first.

| Page Path                   | Page Visits | Priority | Corresponding Epic                 |
| --------------------------- | ----------- | -------- | ---------------------------------- |
| `/2gP/matrix/tradeMatrix`     | 129k        | 1        | Epic 1: Trade Matrix Migration     |
| `/2gP/matrix/accountMatrix`   | 113k        | 2        | Epic 2: Account Matrix Migration   |
| `/2gP/matrix/fundMatrix`      | 112k        | 3        | Epic 3: Fund Matrix Migration      |
| `/2gP/reports/reportrequests` | 87k         | 4        | Epic 4: Reports Migration          |
| `/2gP/matrix/entityMatrix`    | 51k         | 5        | Epic 5: Entity Matrix Migration    |
| `/2gP/matrix/dashboardTab`    | 29k         | 6        | Epic 6: Dashboard Migration        |
| `/2gP/tradeLedger/index`      | 19k         | 7        | Epic 7: Trade Ledger Migration     |
| `/2gP/accountHistory/index`   | 11k         | 8        | Epic 8: Account History Migration  |
| `/2gP/matrix/complianceTab`   | 6.5k        | 9        | Epic 9: Compliance Tab Migration   |

### 3.2. Approach to Redundancy and Overlap

Our analysis of the `selenium3` repository has revealed significant potential for test consolidation. Many feature files contain scenarios that are minor variations of each other, testing the same functionality with different data sets or user roles.

*   **Consolidation:** We will not perform a one-to-one migration of scenarios. Instead, we will create consolidated, data-driven tests in Playwright. For example, the numerous scenarios for validating the Trade Matrix display will be migrated into a single, robust test that accepts different users, views, and expected data sets as parameters.
*   **E2E vs. Unit/Integration Tests:** We will critically evaluate the E2E scenarios to determine if their coverage overlaps with existing unit or integration tests in the `2gP` repository. [INFERENCE] Where significant overlap exists, we may choose to deprecate the E2E scenario in favor of the lower-level test to improve test suite speed and reliability. This will be noted in the relevant stories.

## 4. Migration Plan (Jira Project)

This section outlines the migration plan in a format that can be directly translated into a Jira project. The work is broken down into Epics, Stories, and Tasks.

**Story Point Estimation:**
*   **1 point:** Trivial task, a few hours.
*   **2 points:** Simple, well-understood task, less than a day.
*   **3 points:** Straightforward task, may take a full day.
*   **5 points:** Complex task, requires multiple days and potentially some research.
*   **8 points:** Very complex task, will likely consume a full week.

---

### Epic 1: Trade Matrix Migration (Priority 1)

**Goal:** Migrate all critical E2E tests for the Trade Matrix, the most used feature in the application. This includes validating the matrix display, column configurations, and data exports.

*   **Story 1.1:** [PO] Create Page Object for Trade Matrix Page (5 points)
*   **Story 1.2:** [Util] Develop test data generation utility for Trade Matrix scenarios (3 points)
*   **Story 1.3:** [Test] Implement consolidated test for Trade Matrix UI and data validation (8 points)
*   **Story 1.4:** [Test] Implement test for Trade Matrix column manager functionality (5 points)
*   **Story 1.5:** [Test] Implement test for exporting data from the Trade Matrix (3 points)
*   **Task 1.6:** [Infra] Configure scheduled test runs for Trade Matrix tests in Pulumi/GitHub Actions (2 points)

### Epic 2: Account Matrix Migration (Priority 2)

**Goal:** Migrate E2E tests for the Account Matrix, ensuring accurate display of account data, sub-grids, and report generation.

*   **Story 2.1:** [PO] Create Page Object for Account Matrix Page (5 points)
*   **Story 2.2:** [PO] Create Page Object for Account Report overlay (3 points)
*   **Story 2.3:** [Util] Develop test data for various account types (Clearing, Custody, Direct) (3 points)
*   **Story 2.4:** [Test] Implement consolidated test for Account Matrix UI and data validation (8 points)
*   **Story 2.5:** [Test] Implement test for sub-grid expansion and validation (5 points)
*   **Story 2.6:** [Test] Implement test for generating reports from the Account Matrix (3 points)
*   **Task 2.7:** [Analysis] Compare migrated tests with `portal-tests/src/test/customer/accountMatrix.spec.ts` and remove duplicates (2 points)

### Epic 3: Fund Matrix Migration (Priority 3)

**Goal:** Migrate tests for the Fund Matrix, focusing on both UI/data validation and the critical functionality of initiating trades from the matrix.

*   **Story 3.1:** [PO] Create Page Object for Fund Matrix Page (3 points)
*   **Story 3.2:** [Test] Implement test for Fund Matrix UI and data validation (5 points)
*   **Story 3.3:** [Test] Implement consolidated test for creating transactions (Purchase/Redemption) from the Fund Matrix (8 points)
*   **Task 3.4:** [Dep] This epic has a dependency on the Trade Ticket page objects for transaction creation. Work cannot be fully completed until those are available.

### Epic 4: Reports Migration (Priority 4)

**Goal:** Migrate tests for the report generation and scheduling functionality, ensuring that users can successfully create, schedule, and receive various reports.

*   **Story 4.1:** [PO] Create Page Object for Reports Request Page (4 points)
*   **Story 4.2:** [PO] Create Page Object for Report Scheduler UI (5 points)
*   **Story 4.3:** [Util] Develop utility for interacting with email service to validate report delivery (5 points)
*   **Story 4.4:** [Test] Implement test for creating and downloading on-demand reports (e.g., Holdings, Gain/Loss) (8 points)
*   **Story 4.5:** [Test] Implement test for creating, editing, and deleting scheduled reports (8 points)
*   **Story 4.6:** [Test] Implement end-to-end test to validate scheduled report delivery via email (5 points)

### Epic 5: Entity Matrix Migration (Priority 5)

**Goal:** Migrate E2E tests for the Entity Matrix, ensuring correct data aggregation and display at the entity level.

*   **Story 5.1:** [PO] Create Page Object for Entity Matrix Page (3 points)
*   **Story 5.2:** [Test] Implement consolidated test for Entity Matrix UI and data validation (8 points)
*   **Story 5.3:** [Test] Implement test for Entity Matrix column manager and view manager (5 points)
*   **Task 5.4:** [Analysis] Compare migrated tests with `portal-tests/src/test/customer/entityMatrix.spec.ts` and remove duplicates (2 points)

### Epic 6: Dashboard Migration (Priority 6)

**Goal:** Migrate tests for the user Dashboard, including widget functionality, data visualization, and template management.

*   **Story 6.1:** [PO] Create Page Objects for Dashboard and its core widgets (Balances, Compliance, etc.) (8 points)
*   **Story 6.2:** [Test] Implement test for dashboard widget data validation (compares UI data with backend source) (8 points)
*   **Story 6.3:** [Test] Implement test for dashboard view management (creating, editing, deleting views) (5 points)
*   **Story 6.4:** [Test] Implement test for dashboard template functionality (5 points)
*   **Task 6.5:** [Analysis] Compare migrated tests with `portal-tests/src/test/customer/dashboard/` tests and remove duplicates (2 points)

### Epic 7: Trade Ledger Migration (Priority 7)

**Goal:** Migrate tests for the Trade Ledger, which provides a detailed view of trading activity and is distinct from the Trade Matrix.

*   **Story 7.1:** [PO] Create Page Object for Trade Ledger Page (5 points)
*   **Story 7.2:** [Test] Implement test for Trade Ledger UI and data validation, including sorting and filtering (8 points)
*   **Story 7.3:** [Test] Implement test for creating transactions from the Trade Ledger (8 points)
*   **Story 7.4:** [Test] Implement test for the Trade Import functionality (5 points)
*   **Task 7.5:** [Dep] This epic has a dependency on the Trade Ticket page objects for transaction creation.

### Epic 8: Account History Migration (Priority 8)

**Goal:** Migrate tests for the Account History page, ensuring users can view and export historical data accurately.

*   **Story 8.1:** [PO] Create Page Object for Account History Page (3 points)
*   **Story 8.2:** [Test] Implement test for viewing and validating holdings and activity reports (5 points)
*   **Story 8.3:** [Test] Implement test for exporting reports from Account History (3 points)

### Epic 9: Compliance Tab Migration (Priority 9)

**Goal:** Migrate tests for the Compliance Matrix/Tab, ensuring that compliance rules are displayed correctly and the UI is functional.

*   **Story 9.1:** [PO] Create Page Object for Compliance Matrix Page (4 points)
*   **Story 9.2:** [Test] Implement test for validating the display of compliance rules and their statuses (8 points)
*   **Story 9.3:** [Test] Implement test for creating, editing, and deleting compliance rules via the UI (8 points)

### Epic 10: Admin Portal Core Functionality Migration (Post-Priority)

**Goal:** Migrate critical E2E tests for the Admin Portal that are not covered by other epics. This includes user management, system-level configurations, and core console functionalities.

*   **Story 10.1:** [PO] Create Page Objects for User Console, Utilities Console, and other key admin pages (8 points)
*   **Story 10.2:** [Test] Implement test for user creation, modification, and deactivation workflows (8 points)
*   **Story 10.3:** [Test] Implement test for core Transaction Console actions (e.g., searching, filtering, manual actions) (8 points)
*   **Story 10.4:** [Test] Implement test for critical data ingestion and validation workflows (e.g., `file_ingest`) (8 points)
*   **Task 10.5:** [Infra] Ensure all necessary backend services and integrations used by admin tests are available and configured in the Pulumi-managed environment (5 points)

---

*[Further epics will be detailed in subsequent updates to this plan.]*
