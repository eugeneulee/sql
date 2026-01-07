# Test Data Management API Proposal

## 1. Summary

This document proposes the creation of a dedicated Test Data Management API to address the challenges of setting up test data for automated tests in the `portal-tests` repository. Currently, tests rely on direct database connections to manipulate data, leading to brittle and hard-to-maintain tests. This proposal analyzes the existing test data requirements, evaluates a reference implementation (`txapi` from the `2gP` repo), and presents a technical implementation with effort estimations. The goal is to create a stable, maintainable, and easy-to-use interface for managing test data, adhering to the mantras of "prioritize ruthlessly" and "build for the long term."

## 2. Analysis of `selenium3` Test Data Requirements

A detailed analysis of the `selenium3` repository confirms a deep and wide-ranging reliance on direct database interactions for test setup. The tests manipulate a large number of database tables. The `Database.groovy` utility class alone delegates to over 100 other database-specific classes, each managing a different data entity.

Based on the analysis of files like `TransactionDatabase.groovy`, `FundDatabase.groovy`, and the overarching `Database.groovy`, the following are the most critical data entities that the Test Data Management API will need to support:

*   **Core Financial Entities**:
    *   `Fund`: The central entity representing a financial fund. Tests create and modify funds with various attributes like NAV type, cutoff times, and timezones.
    *   `FundRate`: Stores daily rate information for funds, including EOD prices, MIL rates, and yields. This is crucial for any test involving fund valuation.
    *   `Currency` & `ExchangeRate`: Foundational data for multi-currency tests.
    *   `Transaction`: Represents a trade (purchase or redemption). This is a highly complex entity with numerous attributes that are frequently manipulated and asserted upon in tests.
    *   `TradeTicket`: A collection of one or more `Transaction` records.

*   **User and Account Management**:
    *   `PortalUser`: Represents a user of the application.
    *   `Customer`: The top-level client entity.
    *   `CustomerEntity` & `CustomerAccount`: The hierarchical structure of client accounts.
    *   `Channel`: Defines the relationship between a `CustomerAccount` and a `Fund`, enabling trading.
    *   `BankAccount`: Bank accounts associated with entities.

*   **Reporting and Configuration**:
    *   `ScheduledReport` & `ReportRequest`: Entities for creating and managing reports.
    *   `ApplicationProperty`: For managing application-level settings.
    *   `Compliance`: A suite of tables related to compliance rules and evaluations.

*   **Integration & Messaging**:
    *   `FIX` & `SWIFT` Messages: A number of tables are dedicated to storing and managing financial messaging data.
    *   `FTP` & `Fileact`: Entities related to file-based data integrations.

## 3. Analysis of `2gP/txapi` as a Reference

The `txapi` (Transaction API) within the `2gP` repository serves as an excellent reference for building our Test Data Management API.

*   **Architecture**: It is a Grails-based service (`TxApiService.groovy`) that exposes a set of well-defined endpoints for creating trade transactions.
*   **Design Pattern**: It follows a robust service-layer pattern:
    1.  It accepts structured request objects (`TicketRequest`, `TransactionRequest`).
    2.  It performs validation and business logic.
    3.  It orchestrates calls to other services (`FundService`, `TradeTicketService`, etc.) and domain objects to persist data.
*   **Technology Stack**: It uses Grails, Groovy, and Spring, which is consistent with the existing `2gP` ecosystem.
*   **Relevance**: While `txapi` is more complex as it deals with core business logic, it provides a blueprint for our Test Data Management API. We can adopt its architectural patterns to create a clean, abstracted interface for test data setup, hiding the underlying database complexity. Our API will be simpler, focusing on creating the necessary data fixtures rather than complex business workflows.

## 4. Prioritized Roadmap

Due to the inability to process `data.pdf` for Google Analytics insights, the following roadmap is based on a logical progression from foundational data to more complex, dependent entities. This prioritization can be refined once user traffic data is available in a text-based format.

### Phase 1: Foundational Data (Estimated Effort: 3-4 Weeks)

The focus of this phase is to establish the core data entities that most other test scenarios depend on.

*   **`Fund` Management**:
    *   `POST /test-data/funds`: Create a new fund with specified attributes (NAV type, currency, etc.).
    *   `PUT /test-data/funds/{fundId}`: Update fund properties like cutoff times.
*   **`FundRate` Management**:
    *   `POST /test-data/funds/{fundId}/rates`: Create daily fund rates (EOD price, yields).
*   **`ExchangeRate` Management**:
    *   `POST /test-data/exchange-rates`: Set exchange rates for specified currency pairs and dates.
*   **`Customer` & `Account` Management**:
    *   `POST /test-data/customers`: Create a new customer.
    *   `POST /test-data/customers/{customerId}/accounts`: Create customer accounts and entities.
    *   `POST /test-data/channels`: Create a trading channel between a fund and an account.

### Phase 2: Transactional Data (Estimated Effort: 4-5 Weeks)

This phase builds on the foundational data to enable the creation of transactions and trade tickets.

*   **`Transaction` Management**:
    *   `POST /test-data/transactions`: Create a new transaction with a specified type, amount, and status. This will be a complex endpoint with many optional parameters.
    *   `PUT /test-data/transactions/{transactionId}`: Update the status or other attributes of an existing transaction.
*   **`TradeTicket` Management**:
    *   `POST /test-data/trade-tickets`: Create a trade ticket and associate multiple transactions with it.

### Phase 3: Advanced & Configuration Data (Estimated Effort: 2-3 Weeks)

This phase covers more specialized data setup requirements.

*   **`ScheduledReport` Management**:
    *   `POST /test-data/scheduled-reports`: Create and configure scheduled reports.
*   **`ApplicationProperty` Management**:
    *   `PUT /test-data/application-properties/{propertyName}`: Set the value of an application property.
*   **Compliance & Messaging**:
    *   Endpoints for creating compliance rules and injecting mock FIX/SWIFT messages.

## 5. Proposed Technical Implementation (Recommended)

To accelerate development and ensure the correctness of test data, the Test Data Management API should be built as a **new set of REST endpoints within the existing `2gP` monolith**. This approach directly addresses the concern that a standalone service would require replicating complex business logic, which would be slow and error-prone.

*   **Pros**:
    *   **No Business Logic Replication**: This is the most significant advantage. The API will directly call existing, validated services (e.g., `FundService`, `TradeTicketService`) to create and manipulate data. This ensures data integrity and consistency with the main application.
    *   **Rapid Development**: By leveraging the existing application's framework, data access layer, and services, development will be significantly faster. We are only adding a new API facade, not building a new application from the ground up.
    *   **Reduced Maintenance**: The API will automatically benefit from updates to the underlying business logic, reducing long-term maintenance overhead.

*   **Cons / Mitigations**:
    *   **Coupled to Monolith Release Cycle**: The API will be deployed as part of the `2gP` application. While this means it's not independently deployable, this is a reasonable trade-off for the immense speed and reliability gains. These endpoints can be feature-flagged or secured to be available only in non-production environments.

*   **Implementation Details**:
    *   Define a clear API contract using OpenAPI/Swagger.
    *   Create new Grails controllers dedicated to test data management (e.g., `TestDataController`). These controllers will be the public interface for the API.
    *   Create a new service layer (e.g., `TestDataSetupService`) that orchestrates calls to existing services to fulfill the API requests. This provides a clean abstraction between the test-facing API and the core application logic.
    *   Endpoints will be resource-oriented and task-based (e.g., `POST /test-data/funds`, `POST /test-data/create-full-trade-scenario`).

This approach best aligns with the project's primary goal: to deliver a reliable test data setup mechanism quickly to unblock and accelerate the test migration efforts.

## 6. Effort Estimation

The following is a high-level effort estimation based on the recommended approach of building within the `2gP` monolith. The estimation is lower than a standalone service because it eliminates the need for new infrastructure, authentication systems, and business logic implementation.

| Task                                      | Estimated Effort (Person-Weeks) |
| ----------------------------------------- | ------------------------------- |
| **1. Planning & Design**                  |                                 |
|   - API contract definition (OpenAPI)     | 0.5                             |
|   - Detailed design of services/endpoints | 0.5                             |
| **2. Implementation (Phased)**            |                                 |
|   - Phase 1: Foundational Data            | 2-3                             |
|   - Phase 2: Transactional Data           | 3-4                             |
|   - Phase 3: Advanced & Config Data       | 1-2                             |
| **3. Testing**                            |                                 |
|   - Unit & Integration tests              | 1.5                             |
| **4. Documentation**                      |                                 |
|   - API documentation and usage examples  | 1.0                             |
| **Total**                                 | **~10 Person-Weeks**            |

This estimate is for a dedicated engineer and can be parallelized to some extent. The phased approach allows for iterative delivery of value, with the most critical endpoints being available earliest.

## 7. Recommendation

I recommend proceeding with building a **REST API inside the existing `2gP` application**. This approach avoids the critical pitfall of replicating business logic, which would slow down development and introduce inconsistencies. By building on top of the existing application's services, we can deliver a robust and reliable Test Data Management API much faster, directly supporting the goal of accelerating the migration of tests from the `selenium3` to the `portal-tests` repository.
