# Test Data Management API - Implementation Plan

## 1. Introduction

This document provides a detailed, granular breakdown of the tasks required to implement the Test Data Management API within the `2gP` application. It is a companion to the `test-data-management-api-proposal.md` and is intended for the development team responsible for building the API.

## 2. Project Setup & Initial Configuration (Effort: ~2 days)

1.  **Create New Grails Artifacts**:
    *   Create a new Grails controller: `grails-app/controllers/testdata/TestDataController.groovy`. This will house all the new test data API endpoints.
    *   Create a new Grails service: `grails-app/services/testdata/TestDataSetupService.groovy`. This service will contain the core logic for orchestrating data creation by calling existing application services.
2.  **Create DTOs (Data Transfer Objects)**:
    *   Create a new package for request/response models: `src/main/groovy/testdata/dto`. All API request and response objects will reside here. This keeps them separate from the core domain model.
3.  **Configure URL Mappings**:
    *   In `grails-app/conf/UrlMappings.groovy`, add a new mapping to route all requests under `/api/test-data` to the `TestDataController`.
4.  **Security Configuration**:
    *   In `grails-app/conf/spring/resources.groovy` (or equivalent security configuration), secure the `/api/test-data/**` endpoints. These endpoints should be disabled in the `production` environment and enabled only for `development` and `test` environments. This can be achieved through Spring profiles or a custom application property.

## 3. Phase 1: Foundational Data (Effort: 2-3 Weeks)

This phase focuses on creating the core entities that are prerequisites for most test scenarios.

### 3.1 Fund Management

*   **Task 1: Create Fund Endpoint**
    *   **API Endpoint**: `POST /api/test-data/funds`
    *   **Request DTO**: `CreateFundRequest.groovy` with properties like `longName`, `navType`, `currencyCode`, `distributionType`, `fundCompanyId`, etc.
    *   **Response DTO**: `FundResponse.groovy` with `fundId` and other key identifiers.
    *   **Implementation**:
        *   The `TestDataController` will have a `createFund` method that accepts the `CreateFundRequest`.
        *   It will call a `createFund` method in `TestDataSetupService`.
        *   `TestDataSetupService.createFund` will leverage the existing `FundService` and/or domain objects to construct and persist a new `Fund`. It will handle the lookup of related objects like `Currency` and `FundCompany`.
    *   **Testing**:
        *   Unit test for `TestDataController`.
        *   Unit test for `TestDataSetupService` (mocking the real `FundService`).
        *   Integration test that calls the endpoint and verifies that a `FUND` record is correctly created in the database.

*   **Task 2: Update Fund Endpoint**
    *   **API Endpoint**: `PUT /api/test-data/funds/{fundId}`
    *   **Request DTO**: `UpdateFundRequest.groovy` with properties for `stdPurchaseCutoffTime`, `stdRedemptionCutoffTime`, `timezoneId`.
    *   **Implementation**: `TestDataSetupService.updateFund` will call the existing services to modify the specified fund's attributes.
    *   **Testing**: Integration test to verify that fund properties are correctly updated.

### 3.2 Fund Rate Management

*   **Task: Create Fund Rate Endpoint**
    *   **API Endpoint**: `POST /api/test-data/funds/{fundId}/rates`
    *   **Request DTO**: `CreateFundRateRequest.groovy` with properties like `asOfDate`, `eodPrice`, `dailyMilRate`, `sevenDayYield`, `totalAssets`.
    *   **Implementation**: `TestDataSetupService.createFundRate` will use existing services to create a `FundRate` record for a given `Fund` and date.
    *   **Testing**: Integration test to create a fund and then add a rate to it, verifying the `FUND_RATE` table.

### 3.3 Exchange Rate Management

*   **Task: Create Exchange Rate Endpoint**
    *   **API Endpoint**: `POST /api/test-data/exchange-rates`
    *   **Request DTO**: `CreateExchangeRateRequest.groovy` with `asOfDate`, `baseCurrencyCode`, `counterCurrencyCode`, `value`.
    *   **Implementation**: `TestDataSetupService.createExchangeRate` will create a new `ExchangeRate` record.
    *   **Testing**: Integration test to verify the `EXCHANGE_RATE` table.

### 3.4 Customer & Account Management

*   **Task 1: Create Customer & Account Endpoint**
    *   **API Endpoint**: `POST /api/test-data/customers-and-accounts`
    *   **Request DTO**: A composite `CreateCustomerRequest.groovy` that allows for the creation of a `Customer`, one or more `CustomerEntity` records, and one or more `CustomerAccount` records in a single call.
    *   **Implementation**: This will be an orchestration method in `TestDataSetupService` that calls the respective services to build the customer hierarchy.
    *   **Testing**: Integration test to verify the creation of the full customer object graph.

*   **Task 2: Create Channel Endpoint**
    *   **API Endpoint**: `POST /api/test-data/channels`
    *   **Request DTO**: `CreateChannelRequest.groovy` with `fundId` and `customerAccountId`.
    *   **Implementation**: `TestDataSetupService.createChannel` will link a fund and an account by creating a `Channel` record.
    *   **Testing**: Integration test to verify the `CHANNEL` table.

## 4. Phase 2: Transactional Data (Effort: 3-4 Weeks)

### 4.1 Transaction & Trade Ticket Management

*   **Task: Create Simple Trade Scenario Endpoint**
    *   **API Endpoint**: `POST /api/test-data/scenarios/simple-trade`
    *   **Description**: This is a higher-level, task-based endpoint that simplifies the most common test setup scenario. It will create a full, ready-to-use trade in a single call.
    *   **Request DTO**: `CreateSimpleTradeRequest.groovy` with properties like `fundId`, `customerAccountId`, `transactionType` (Purchase/Redemption), `amount`, and `tradeDate`.
    *   **Response DTO**: `SimpleTradeResponse.groovy` containing `tradeTicketId`, `transactionId`, `orderId`, etc.
    *   **Implementation**: This will be a significant orchestration method in `TestDataSetupService`. It will:
        1.  Create a `PortalUser` to act as the trader.
        2.  Create a draft `TradeTicket` for that user.
        3.  Build a `TradeTransaction` based on the request.
        4.  Add the transaction to the ticket.
        5.  Submit and approve the ticket by calling the existing `TradeTicketService.submitOrApprove`. This is the key step that re-uses the core application logic.
    *   **Testing**: A comprehensive integration test that calls this endpoint and then uses database queries to verify the state of the `TRADE_TICKET`, `TRANSACTION`, and related tables.

## 5. Phase 3: Advanced & Configuration Data (Effort: 1-2 Weeks)

### 5.1 Application Property Management

*   **Task: Update Application Property Endpoint**
    *   **API Endpoint**: `PUT /api/test-data/application-properties/{name}`
    *   **Request DTO**: `UpdateApplicationPropertyRequest.groovy` with `value`.
    *   **Implementation**: `TestDataSetupService` will update the specified property, likely in an in-memory map or a test-scoped database table, to avoid affecting other tests running in parallel.
    *   **Testing**: Integration test to set a property and verify that its new value is reflected in the application's behavior.

### 5.2 Scheduled Report Management

*   **Task: Create Scheduled Report Endpoint**
    *   **API Endpoint**: `POST /api/test-data/scheduled-reports`
    *   **Request DTO**: `CreateScheduledReportRequest.groovy` with all necessary parameters to define a report.
    *   **Implementation**: `TestDataSetupService` will create the `ScheduledReport` and related entities.
    *   **Testing**: Integration test to verify the creation of the `SCHEDULED_REPORT` record.
