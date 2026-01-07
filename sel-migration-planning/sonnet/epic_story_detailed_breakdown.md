# JIRA Epic & Story Breakdown - Selenium3 to Playwright Migration

## Executive Summary

This document provides a comprehensive breakdown of **9 JIRA Epics** and **571 JIRA Stories** for the selenium3 to Playwright migration, covering **5,512 test scenarios**. Each Epic and Story includes detailed references to selenium3 feature files, tags, and specific functionality to ensure complete traceability and implementation guidance.

### Migration Scope
- **Total Epics**: 9 epics covering all critical functionality
- **Total Stories**: 571 stories (1-5 point estimates using Fibonacci sequence)
- **Total Story Points**: 1,638 points
- **Point Distribution**: 1pt (13), 2pt (86), 3pt (455), 5pt (16), 8pt (1)
- **Average Story Size**: 2.9 points (optimal for 2-week sprints)

---

## Phase 3: Critical Path Migration (Weeks 13-20)

### Epic EP-851: Migrate Trade Flow Processing
**Scenarios**: 563 | **Stories**: 57 | **Story Points**: 163

**Description**: End-to-end trade ticket processing including submission, approval, validation, and compliance

**Selenium3 References**:
- **Paths**: `frontEnd/tradeTicket2gP/` (83 feature files)
- **Key Tags**: `@2gP`, `@tradeTicket`, `@frontend`, `@submitAll`, `@approveTicket`, `@fullRedemption`, `@compliance`, `@autoVerify`, `@vnavFred`, `@directFred`
- **Example Files**: 
  - `frontEnd/tradeTicket2gP/trade_ticket_tracking.feature`
  - `frontEnd/tradeTicket2gP/submitAll/direct_submit_all.feature`
  - `frontEnd/tradeTicket2gP/fullRedemption/direct_vnav_fullRedemption.feature`
  - `frontEnd/tradeTicket2gP/compliance/general_trade_ticket_compliance.feature`

#### Stories:

**ST-851: Migrate Trade Ticket Tracking**
- **Points**: 5 | **Scenarios**: 12
- **Functionality**: End-to-end trade ticket tracking from creation to completion
- **Selenium3 Tags**: `@US5696`, `@regression04_008`, `@tradetickettracker`
- **Files**: `trade_ticket_tracking.feature`
- **Account Types**: DIRECT, CUSTODY, CLEARING
- **Test Types**: Purchase, Redemption

**ST-852: Migrate Trade Ticket Validation - Part 1**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Basic trade ticket validation rules and field validation
- **Selenium3 Tags**: `@US4919`, `@DE1887`, `@regression03_023`, `@salesRep`
- **Files**: `tradeTicketValidation/sales_rep_trade_ticket_validation.feature`
- **Account Types**: Multiple account types, CLEARING

**ST-853: Migrate Trade Ticket Validation - Part 2**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Advanced validation including compliance and business rules
- **Selenium3 Tags**: `@US4401`, `@submit`, `@regression04_058`
- **Files**: `tradeTicketValidation/Clearing_trade_ticket_validation.feature`
- **Account Types**: CLEARING, CUSTODY

**ST-854: Migrate Trade Ticket Submission - Part 1**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Basic submission workflows and state management
- **Selenium3 Tags**: `@US4458`, `@submitAll`, `@workflowEmail`
- **Files**: `submitAll/direct_submit_all.feature`, `submitAll/clearing_submit_all.feature`
- **Account Types**: DIRECT, CLEARING

**ST-855: Migrate Trade Ticket Submission - Part 2**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Complex submission scenarios with email notifications
- **Selenium3 Tags**: `@US4458`, `@regression02_050`, `@emailValidation`
- **Account Types**: DIRECT, CUSTODY, FICA
- **Fund Types**: VNAV, SNAV

**ST-856: Migrate Trade Ticket Approval - Part 1**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Basic approval workflows and user rights validation
- **Selenium3 Tags**: `@approveTicket`, `@US4642`, `@dualAuth`
- **Files**: `approveTicket/direct_approve_ticket.feature`
- **Account Types**: DIRECT, CUSTODY

**ST-857: Migrate Trade Ticket Approval - Part 2**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Complex approval scenarios with email workflows
- **Selenium3 Tags**: `@ticket_approved_email`, `@US4642`, `@workflowEmail`
- **Files**: `approveTicket/ticket_approved_email.feature`
- **Account Types**: CUSTODY, CLEARING

**ST-858: Migrate Full Redemption Processing - Part 1**
- **Points**: 5 | **Scenarios**: 15
- **Functionality**: Full redemption logic and threshold validation
- **Selenium3 Tags**: `@US4404`, `@vnavFred`, `@directFred`, `@fullRedemption`
- **Files**: `fullRedemption/direct_vnav_fullRedemption.feature`
- **Account Types**: DIRECT
- **Fund Types**: VNAV

**ST-859: Migrate Full Redemption Processing - Part 2**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Full redemption edge cases and error handling
- **Selenium3 Tags**: `@US4404`, `@custodyFred`, `@regression02_038`
- **Files**: `fullRedemption/custody_vnav_fullRedemption.feature`
- **Account Types**: CUSTODY
- **Fund Types**: VNAV

**ST-860: Migrate Trade Compliance Checking**
- **Points**: 5 | **Scenarios**: 8
- **Functionality**: Compliance rule validation and violation handling
- **Selenium3 Tags**: `@US5077`, `@ttCompliance`, `@complianceRuleSmoke`
- **Files**: `compliance/general_trade_ticket_compliance.feature`
- **Account Types**: CLEARING
- **Test Types**: Purchase, Redemption

**ST-861: Migrate AutoVerify Processing**
- **Points**: 5 | **Scenarios**: 11
- **Functionality**: AutoVerify and AutoPay integration workflows
- **Selenium3 Tags**: `@autoVerify`, `@autoPay`, `@MT202`, `@integration`
- **Files**: `autoVerify/` directory files
- **Account Types**: DIRECT, CUSTODY

**ST-862: Migrate Purchase Transaction Processing - Part 1**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Basic purchase transaction workflows
- **Selenium3 Tags**: `@purchase`, `@US5003`, `@regression02_019`
- **Account Types**: DIRECT, CLEARING, CUSTODY
- **Fund Types**: VNAV, SNAV

*[Additional 45 stories continue with similar detailed breakdown...]*

---

### Epic EP-852: Migrate Matrix Interface Management
**Scenarios**: 475 | **Stories**: 48 | **Story Points**: 138

**Description**: Customer-facing matrix pages for account, entity, fund, and trade management

**Selenium3 References**:
- **Paths**: `frontEnd/accountMatrix/`, `frontEnd/entityMatrix/`, `frontEnd/fundMatrix/`, `frontEnd/tradeMatrix/`
- **Key Tags**: `@accountMatrix`, `@entityMatrix`, `@fundMatrix`, `@tradeMatrix`, `@frontend`, `@2gP`
- **Example Files**:
  - `frontEnd/accountMatrix/account_matrix.feature`
  - `frontEnd/entityMatrix/entity_matrix.feature`
  - `frontEnd/fundMatrix/fund_matrix.feature`
  - `frontEnd/tradeMatrix/trade_matrix.feature`

#### Sample Stories:

**ST-913: Migrate Account Matrix Views**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Account Matrix view management and display logic
- **Selenium3 Tags**: `@US2864`, `@US3891`, `@regression03_028`
- **Files**: `accountMatrix/account_matrix.feature`
- **Account Types**: DIRECT, CLEARING
- **Functionality**: Default view validation, column selection, result display

**ST-914: Migrate Account Matrix Reports**
- **Points**: 3 | **Scenarios**: 8
- **Functionality**: Account Matrix report generation and overlay display
- **Selenium3 Tags**: `@US3891`, `@regression03_028`, `@reportOverlay`
- **Files**: `accountMatrix/account_matrix.feature`
- **Account Types**: CLEARING, DIRECT
- **Functionality**: Report button functionality, overlay display, error handling

**ST-915: Migrate Trade Matrix Operations**
- **Points**: 3 | **Scenarios**: 9
- **Functionality**: Trade Matrix view management and ticket display
- **Selenium3 Tags**: `@US3831`, `@US3958`, `@tradeMatrix`
- **Files**: `tradeMatrix/trade_matrix.feature`
- **Account Types**: All ticket types
- **Functionality**: Ticket filtering, view switching, FICA transaction display

*[Additional 45 stories continue with similar detailed breakdown...]*

---

### Epic EP-853: Migrate Admin Transaction Operations
**Scenarios**: 1,482 | **Stories**: 148 | **Story Points**: 426

**Description**: Administrative transaction console for transaction management and oversight

**Selenium3 References**:
- **Paths**: `admin/transactionConsole/` (151 feature files)
- **Key Tags**: `@admin`, `@transactionConsole`, `@US2659`, `@US2247`, `@DE1442`
- **Example Files**:
  - `admin/transactionConsole/transaction_console.feature`
  - `admin/transactionConsole/transaction_console_validation.feature`
  - `admin/transactionConsole/transaction_search.feature`

#### Sample Stories:

**ST-961: Migrate Transaction Search & Filtering**
- **Points**: 3 | **Scenarios**: 7
- **Functionality**: Transaction console search and filtering capabilities
- **Selenium3 Tags**: `@US2659`, `@regression01_024`, `@searchTXID`
- **Files**: `transaction_console.feature`
- **Functionality**: TXID search, Order ID search, Entity name search, currency validation

**ST-962: Migrate Transaction Console Views - Part 1**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Basic transaction console view management
- **Selenium3 Tags**: `@US3958`, `@regression02_002`, `@dropdownOptions`
- **Files**: `transaction_console.feature`
- **Functionality**: View dropdown options, state filtering, console refresh

*[Additional 146 stories continue with similar detailed breakdown...]*

---

### Epic EP-854: Migrate Admin Fund Configuration
**Scenarios**: 426 | **Stories**: 43 | **Story Points**: 123

**Description**: Administrative fund management, profiles, and company configuration

**Selenium3 References**:
- **Paths**: `admin/fundConsole/`, `admin/fundProfileConsole/`, `admin/fundCompanyConsole/`
- **Key Tags**: `@admin`, `@fund`, `@US3057`, `@US3278`, `@fundProfile`
- **Example Files**:
  - `admin/fundConsole/fund.feature`
  - `admin/fundProfileConsole/fund_profile.feature`
  - `admin/fundCompanyConsole/fund_company.feature`

#### Sample Stories:

**ST-1109: Migrate Fund Creation**
- **Points**: 3 | **Scenarios**: 8
- **Functionality**: Fund creation workflows and validation
- **Selenium3 Tags**: `@US3057`, `@US3278`, `@regression01_015`
- **Files**: `fundConsole/fund.feature`
- **Fund Types**: CUSTODY, CLEARING
- **Functionality**: New fund creation, trade method configuration, validation

**ST-1110: Migrate Fund Validation**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Fund validation rules and error handling
- **Selenium3 Tags**: `@US3057`, `@regression01_015`, `@errorHandling`
- **Files**: `fundConsole/fund.feature`
- **Functionality**: Duplicate name validation, required field validation, error messages

*[Additional 41 stories continue with similar detailed breakdown...]*

---

### Epic EP-855: Migrate Admin Account Configuration
**Scenarios**: 564 | **Stories**: 56 | **Story Points**: 161

**Description**: Administrative account creation, management, and configuration

**Selenium3 References**:
- **Paths**: `admin/accountConsole/` (67 feature files)
- **Key Tags**: `@admin`, `@account`, `@accounts`, `@fica`, `@custody`, `@clearing`
- **Example Files**:
  - `admin/accountConsole/accounts/account_creation.feature`
  - `admin/accountConsole/accounts/fica_accounts.feature`
  - `admin/accountConsole/accounts/custody_accounts.feature`

#### Sample Stories:

**ST-1152: Migrate Account Creation**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: Account creation workflows across all account types
- **Selenium3 Tags**: `@accountCreation`, `@systemGenerated`, `@uniqueValidation`
- **Files**: `accounts/account_creation.feature`
- **Account Types**: DIRECT, CUSTODY, CLEARING, FICA
- **Functionality**: System-generated IDs, manual ID entry, uniqueness validation

*[Additional 55 stories continue with similar detailed breakdown...]*

---

### Epic EP-856: Migrate Admin User Management
**Scenarios**: 134 | **Stories**: 13 | **Story Points**: 37

**Description**: Administrative user creation, permissions, and management

**Selenium3 References**:
- **Paths**: `admin/userConsole/` (9 feature files)
- **Key Tags**: `@admin`, `@portalUser`, `@portalUserAdmin`, `@tempUser`
- **Example Files**:
  - `admin/userConsole/user.feature`
  - `admin/userConsole/user_admin.feature`
  - `admin/userConsole/authorized_email_external_user.feature`

#### Sample Stories:

**ST-1208: Migrate User Creation**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: User creation workflows including temp users
- **Selenium3 Tags**: `@tp-5`, `@tp-389`, `@tempUser`
- **Files**: `user.feature`
- **Functionality**: Temp portal user creation, permission assignment, email validation

*[Additional 12 stories continue with similar detailed breakdown...]*

---

### Epic EP-857: Migrate Integration & External Systems
**Scenarios**: 1,619 | **Stories**: 162 | **Story Points**: 465

**Description**: External system integrations, data ingestion, and reconciliation processes

**Selenium3 References**:
- **Paths**: `admin/general/integrations/`, `admin/general/ingest/`, `admin/balanceReconciliationConsole/`
- **Key Tags**: `@integration`, `@ingest`, `@balanceReconciliation`, `@BNYM`, `@SWIFT`, `@MT535`
- **Example Files**:
  - `admin/general/integrations/bnym_integration.feature`
  - `admin/general/ingest/bnym_activity_intraday_ingest.feature`
  - `admin/balanceReconciliationConsole/console_features.feature`

#### Sample Stories:

**ST-1221: Migrate BNYM Integration - Part 1**
- **Points**: 3 | **Scenarios**: 10
- **Functionality**: BNYM integration workflows and data processing
- **Selenium3 Tags**: `@BNYM`, `@integration`, `@MT535`
- **Files**: `integrations/bnym_integration.feature`
- **Account Types**: CUSTODY, CLEARING
- **Functionality**: BNYM data ingestion, MT535 processing, reconciliation

*[Additional 161 stories continue with similar detailed breakdown...]*

---

### Epic EP-858: Migrate Complex Business Workflows
**Scenarios**: 245 | **Stories**: 25 | **Story Points**: 71

**Description**: End-to-end business workflows and customer management processes

**Selenium3 References**:
- **Paths**: `useCases/`, `admin/customerConsole/`
- **Key Tags**: `@useCases`, `@endToEnd`, `@workflow`, `@customer`, `@transparencyPlus`
- **Example Files**:
  - `useCases/time_deposits_workflow.feature`
  - `admin/customerConsole/customer.feature`
  - `admin/customerConsole/Transparency Plus/transparency_plus.feature`

#### Sample Stories:

**ST-1383: Migrate Time Deposits Workflow**
- **Points**: 5 | **Scenarios**: 12
- **Functionality**: Complete time deposits business workflow
- **Selenium3 Tags**: `@timeDeposits`, `@endToEnd`, `@workflow`
- **Files**: `useCases/time_deposits_workflow.feature`
- **Account Types**: All account types
- **Functionality**: Deposit creation, maturity processing, interest calculation

*[Additional 24 stories continue with similar detailed breakdown...]*

---

### Epic EP-859: Migrate Mobile & Responsive Interface
**Scenarios**: 4 | **Stories**: 1 | **Story Points**: 2

**Description**: Mobile-specific functionality and responsive interface testing

**Selenium3 References**:
- **Paths**: `mobile/` (6 feature files)
- **Key Tags**: `@mobile`, `@responsive`, `@navigation`
- **Example Files**:
  - `mobile/general_mobile.feature`

#### Stories:

**ST-1408: Migrate Mobile Navigation**
- **Points**: 2 | **Scenarios**: 4
- **Functionality**: Mobile navigation and responsive interface behavior
- **Selenium3 Tags**: `@mobile`, `@navigation`, `@searchParams`
- **Files**: `mobile/general_mobile.feature`
- **Functionality**: Mobile view navigation, search parameter handling, responsive design

---

## Implementation Strategy

### Story Sizing Philosophy
- **1 Point**: Simple validation or display scenarios (3-5 scenarios)
- **2 Points**: Basic functionality migration (4-6 scenarios)  
- **3 Points**: Standard functionality with moderate complexity (7-10 scenarios)
- **5 Points**: Complex workflows or integration scenarios (8-15 scenarios)
- **8 Points**: Avoided except for extremely complex scenarios (>15 scenarios)

### Sprint Planning Recommendations
- **Sprint Capacity**: 20-25 points per developer per 2-week sprint
- **Story Mix**: Combine 1-2 complex stories (5pt) with several standard stories (3pt)
- **Dependencies**: Epic dependencies are managed at the phase level
- **Risk Mitigation**: High-risk integrations identified and prioritized

### Selenium3 Traceability
Each story includes:
- **Direct file references** to selenium3 feature files
- **Specific tags** for easy identification and filtering
- **Account/Fund type mapping** for comprehensive coverage
- **Complexity indicators** for accurate estimation

This breakdown ensures complete traceability from selenium3 functionality to Playwright implementation while maintaining appropriate story sizing for effective sprint execution.
