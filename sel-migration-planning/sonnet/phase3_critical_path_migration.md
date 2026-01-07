# Phase 3: Critical Path Migration (Weeks 13-20)

## Phase Overview

**Goal**: Migrate highest priority test scenarios focusing on critical business workflows

**Duration**: 8 weeks  
**Stories**: ST-876 to ST-891 (16 stories)

This phase focuses on migrating the most critical test scenarios identified in the comprehensive analysis, specifically those related to trade flows, customer matrix pages, and the massive admin category (5,323 scenarios). These scenarios represent the core business functionality and require the highest level of reliability.

## Epic: Trade Flow & Matrix Page Migration

### ST-876: Migrate Critical Trade Flow Scenarios
**Estimate: L**

**Description**: Migrate the most critical trade flow scenarios from login to trade approval, implementing consolidation strategies to reduce duplicate testing.

**Legacy References**:
- `selenium3/src/test/resources/features/frontEnd/tradeTicket2gP/trade_ticket_tracking.feature`
- `selenium3/src/test/resources/features/frontEnd/tradeTicket2gP/tradeTicketValidation/`
- `selenium3/src/test/resources/features/frontEnd/tradeTicket2gP/submitAll/`
- `selenium3/src/test/groovy/steps/frontEnd/tradeTicket/`
- Tags: `@tradeFlow`, `@critical`, `@tradeTicket`, `@workflow`, `@CRITICAL-TRADE`

**Consolidation Opportunity**: 
- Original: ~150 individual trade flow scenarios across account types
- Target: ~40 consolidated scenarios using parameterization

**Acceptance Criteria**:
- Migrate 15 core trade flow scenarios covering all account types (DIRECT, CUSTODY, CLEARING, FICA)
- Implement data-driven testing for account type variations
- Create parameterized tests for different trade types (Purchase, Redemption, Exchange)
- Add comprehensive trade validation workflows
- Implement trade ticket state management testing

**Technical Tasks**:
- Create consolidated trade flow test suites in `portal-tests/src/test/customer/trades/`
- Build parameterized trade scenarios using Playwright's data-driven testing
- Add trade validation test methods
- Implement state transition testing utilities

### ST-877: Migrate Customer Matrix Page Testing
**Estimate: L**

**Description**: Migrate comprehensive matrix page testing with consolidation of duplicate scenarios across different matrix types.

**Legacy References**:
- `selenium3/src/test/resources/features/frontEnd/accountMatrix/`
- `selenium3/src/test/resources/features/frontEnd/entityMatrix/`
- `selenium3/src/test/resources/features/frontEnd/fundMatrix/`
- `selenium3/src/test/resources/features/frontEnd/tradeMatrix/`
- `selenium3/src/test/groovy/steps/frontEnd/matrix/`
- Tags: `@matrix`, `@accountMatrix`, `@entityMatrix`, `@fundMatrix`, `@tradeMatrix`, `@CRITICAL-MATRIX`

**Consolidation Opportunity**:
- Original: ~200 matrix interaction scenarios
- Target: ~60 consolidated scenarios using shared interaction patterns

**Acceptance Criteria**:
- Migrate Account Matrix testing with all interactions (filtering, sorting, pagination)
- Implement Entity Matrix testing with subgrid functionality
- Create Fund Matrix testing with fund interactions
- Add Trade Matrix testing with trade workflows
- Consolidate duplicate matrix interaction scenarios

**Technical Tasks**:
- Build consolidated matrix test suites in `portal-tests/src/test/customer/`
- Create parameterized matrix interaction tests
- Add comprehensive validation methods
- Implement matrix navigation testing utilities

### ST-878: Migrate Admin Transaction Console Testing (Phase 1)
**Estimate: L**

**Description**: Begin migration of the massive admin category, starting with transaction console testing and core admin functionality.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/transactionConsole/transaction_console.feature`
- `selenium3/src/test/resources/features/admin/` - 550 files, 5,323 scenarios total
- `selenium3/src/test/groovy/steps/admin/transactionConsole/TransactionsConsoleSteps.groovy`
- Tags: `@admin`, `@transactionConsole`, `@CRITICAL-ADMIN`

**Consolidation Opportunity**:
- Original: 19 transaction console state scenarios (identified in duplicate analysis)
- Target: 1 data-driven scenario with 19 parameter sets (94% reduction)
- Admin category overall: 5,323 scenarios → target 3,200-3,500 scenarios

**Acceptance Criteria**:
- Consolidate 19 transaction console state scenarios into data-driven tests
- Migrate transaction console filtering and search functionality
- Implement transaction console view management testing
- Add transaction console workflow validation
- Create parameterized transaction state testing

**Technical Tasks**:
- Build consolidated transaction console test suite in `portal-tests/src/test/admin/`
- Create data-driven state testing with parameter matrices
- Add filtering and search test methods
- Implement workflow validation testing

### ST-879: Migrate Admin Fund Management Testing (Phase 1)
**Estimate: L**

**Description**: Migrate fund creation, management, and validation testing with consolidation of validation scenarios.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/fundConsole/fund.feature`
- `selenium3/src/test/groovy/steps/admin/fundConsole/`
- Tags: `@admin`, `@fund`, `@fundConsole`, `@fundManagement`

**Consolidation Opportunity**:
- Original: 17 fund validation scenarios (identified in duplicate analysis)
- Target: 4-5 comprehensive data-driven scenarios (75% reduction)

**Acceptance Criteria**:
- Consolidate 17 fund validation scenarios into comprehensive data-driven tests
- Migrate fund creation workflows for all fund types (Money Market, VNAV, SNAV, ASNAV, International)
- Implement fund configuration and management testing
- Add fund validation and error handling testing
- Create parameterized fund testing framework

**Technical Tasks**:
- Build consolidated fund management test suite in `portal-tests/src/test/admin/`
- Create data-driven validation testing
- Add fund workflow test methods
- Implement error handling validation

### ST-880: Migrate Admin Account Management Testing (Phase 1)
**Estimate: L**

**Description**: Migrate account creation, management, and channel testing scenarios with consolidation across account types.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/accountConsole/`
- `selenium3/src/test/resources/features/useCases/channel_balance_adjustments.feature`
- `selenium3/src/test/groovy/steps/admin/accountConsole/`
- Tags: `@admin`, `@account`, `@accountConsole`, `@channelBalance`

**Consolidation Opportunity**:
- Original: ~80 account management scenarios across types
- Target: ~25 consolidated scenarios using account type parameterization

**Acceptance Criteria**:
- Migrate account creation and configuration testing
- Implement channel management and balance testing
- Add account validation and compliance testing
- Create account workflow and state management testing
- Implement parameterized account testing for all account types

**Technical Tasks**:
- Build account management test suite in `portal-tests/src/test/admin/`
- Create channel testing methods
- Add validation and compliance testing
- Implement workflow state testing

### ST-881: Migrate Admin User Management & Authentication Testing
**Estimate: M**

**Description**: Migrate user management, authentication, and authorization testing scenarios.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/userConsole/`
- `selenium3/src/test/resources/features/admin/login/`
- `selenium3/src/test/groovy/steps/admin/userConsole/`
- `selenium3/src/test/groovy/steps/admin/login/`
- Tags: `@admin`, `@user`, `@userConsole`, `@login`, `@authentication`

**Acceptance Criteria**:
- Migrate user creation and management workflows
- Implement authentication and authorization testing
- Add user permission and role testing
- Create user workflow validation testing
- Implement security and compliance testing

**Technical Tasks**:
- Build user management test suite in `portal-tests/src/test/admin/`
- Create authentication testing methods
- Add authorization validation testing
- Implement security compliance testing

### ST-882: Migrate Admin Order Processing & Workflow Testing (Phase 1)
**Estimate: L**

**Description**: Migrate order grouping, transaction processing, and workflow management testing with consolidation of processing scenarios.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/orderGrouping/`
- `selenium3/src/test/resources/features/admin/transactionProcessing/`
- `selenium3/src/test/groovy/steps/admin/orderGrouping/`
- `selenium3/src/test/groovy/steps/admin/transactionProcessing/`
- Tags: `@orderGrouping`, `@transactionProcessing`, `@workflow`, `@batch`

**Consolidation Opportunity**:
- Original: 29+ order grouping scenarios with processing variations
- Target: 8-10 consolidated scenarios using processing type parameterization

**Acceptance Criteria**:
- Migrate 29+ order grouping scenarios with consolidation
- Implement transaction processing workflow testing
- Add order management and tracking testing
- Create transaction state management testing
- Implement processing pipeline validation

**Technical Tasks**:
- Build order processing test suite in `portal-tests/src/test/admin/orderProcessing/`
- Create grouping validation methods
- Add workflow state testing
- Implement pipeline validation utilities

### ST-883: Migrate Admin Pricing & Validation Testing (Phase 1)
**Estimate: L**

**Description**: Migrate transaction validation, pricing, and financial calculation testing with calculation consolidation.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/transactionPriced/`
- `selenium3/src/test/resources/features/admin/pricing/`
- `selenium3/src/test/groovy/steps/admin/transactionPriced/`
- `selenium3/src/test/groovy/steps/admin/pricing/`
- Tags: `@transactionPriced`, `@pricing`, `@validation`, `@calculation`

**Consolidation Opportunity**:
- Original: ~70 transaction validation and pricing scenarios
- Target: ~20 scenarios using calculation type and validation rule parameterization

**Acceptance Criteria**:
- Migrate transaction validation and verification testing
- Implement pricing calculation and validation testing
- Add financial rule and calculation testing
- Create pricing source and integration testing
- Implement pricing workflow and approval testing

**Technical Tasks**:
- Build transaction validation framework in `portal-tests/src/test/admin/validation/`
- Create pricing calculation methods
- Add financial validation utilities
- Implement pricing workflow testing

### ST-884: Migrate Integration & External System Testing
**Estimate: L**

**Description**: Migrate integration testing for SWIFT, FTP, email, and external system interactions.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/general/integrations/`
- `selenium3/src/test/resources/features/admin/general/ingest/`
- `selenium3/src/test/groovy/steps/integrations/`
- Tags: `@integration`, `@swift`, `@ftp`, `@email`, `@ingest`, `@external`

**Acceptance Criteria**:
- Migrate SWIFT message processing and validation testing
- Implement FTP/SFTP file processing testing
- Add email notification and validation testing
- Create external system integration testing
- Implement end-to-end integration workflow testing

**Technical Tasks**:
- Build integration testing framework in `portal-tests/src/test/integration/`
- Create external system interaction tests
- Add message processing validation
- Implement workflow integration testing

### ST-885: Migrate Time Deposits & Complex Workflow Testing
**Estimate: L**

**Description**: Migrate time deposits workflow and other complex multi-step business processes.

**Legacy References**:
- `selenium3/src/test/resources/features/useCases/time_deposits_workflow.feature`
- `selenium3/src/test/resources/features/useCases/complex_workflows/`
- `selenium3/src/test/groovy/steps/useCases/`
- Tags: `@useCase`, `@timeDeposits`, `@workflow`, `@complex`

**Acceptance Criteria**:
- Migrate time deposits trade ingestion and editing workflows
- Implement channel balance adjustment testing
- Add complex multi-step workflow validation
- Create workflow state persistence testing
- Implement end-to-end process validation

**Technical Tasks**:
- Build complex workflow test suite in `portal-tests/src/test/workflows/`
- Create multi-step process testing utilities
- Add state persistence validation
- Implement end-to-end workflow testing

### ST-886: Migrate Admin Cutoff Testing & Time Management
**Estimate: M**

**Description**: Migrate cutoff time testing, early cutoff validation, and time-sensitive workflow testing with time-based consolidation.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/cutoff/`
- `selenium3/src/test/resources/features/frontEnd/cutoff/`
- `selenium3/src/test/groovy/steps/cutoff/`
- Tags: `@cutoff`, `@earlyCutoff`, `@timeBasedCutoff`, `@schedule`

**Consolidation Opportunity**:
- Original: ~45 cutoff scenarios with time variations
- Target: ~12 scenarios using time-based parameterization

**Acceptance Criteria**:
- Migrate cutoff time validation testing
- Implement early cutoff and exception testing
- Add time zone and schedule testing
- Create cutoff workflow validation testing
- Implement time-based business rule testing

**Technical Tasks**:
- Build cutoff testing framework in `portal-tests/src/test/admin/cutoff/`
- Create time-based validation methods
- Add schedule testing utilities
- Implement workflow timing validation

### ST-887: Migrate Admin Batch Processing & Scheduled Tasks
**Estimate: M**

**Description**: Migrate batch processing, scheduled task, and automated workflow testing with batch pattern consolidation.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/batch/`
- `selenium3/src/test/resources/features/admin/scheduled/`
- `selenium3/src/test/groovy/steps/batch/`
- Tags: `@batch`, `@scheduled`, `@automated`, `@cron`

**Consolidation Opportunity**:
- Original: ~50 batch processing scenarios
- Target: ~15 consolidated batch pattern scenarios

**Acceptance Criteria**:
- Migrate batch processing workflow testing
- Implement scheduled task execution testing
- Add automated workflow validation testing
- Create batch error handling and recovery testing
- Implement batch monitoring and reporting testing

**Technical Tasks**:
- Build batch processing test suite in `portal-tests/src/test/admin/batch/`
- Create scheduling testing methods
- Add automation validation utilities
- Implement monitoring testing framework

### ST-888: Migrate Admin Configuration & Settings Management
**Estimate: M**

**Description**: Migrate configuration management, settings validation, and system administration testing with configuration pattern consolidation.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/configuration/`
- `selenium3/src/test/resources/features/admin/settings/`
- `selenium3/src/test/groovy/steps/configuration/`
- Tags: `@configuration`, `@settings`, `@admin`, `@system`

**Consolidation Opportunity**:
- Original: ~60 configuration scenarios
- Target: ~18 consolidated configuration pattern scenarios

**Acceptance Criteria**:
- Migrate configuration management testing
- Implement settings validation and persistence testing
- Add system administration workflow testing
- Create configuration change management testing
- Implement configuration audit and compliance testing

**Technical Tasks**:
- Build configuration testing framework in `portal-tests/src/test/admin/configuration/`
- Create settings validation methods
- Add administration testing utilities
- Implement change management testing

### ST-889: Migrate Admin Compliance & Regulatory Testing
**Estimate: M**

**Description**: Migrate compliance, regulatory, and audit testing scenarios from the admin category.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/compliance/`
- `selenium3/src/test/groovy/steps/compliance/`
- Tags: `@compliance`, `@regulatory`, `@audit`, `@rules`

**Acceptance Criteria**:
- Migrate compliance rule and validation testing
- Implement regulatory reporting testing
- Add audit trail and logging testing
- Create compliance workflow testing
- Implement regulatory change management testing

**Technical Tasks**:
- Build compliance testing framework in `portal-tests/src/test/compliance/`
- Create regulatory validation methods
- Add audit testing capabilities
- Implement workflow compliance testing

### ST-890: Migrate Mobile & Responsive Critical Testing
**Estimate: S**

**Description**: Migrate mobile and responsive design testing scenarios for critical workflows.

**Legacy References**:
- `selenium3/src/test/resources/features/mobile/general_mobile.feature`
- `selenium3/src/test/groovy/steps/mobile/`
- Tags: `@mobile`, `@responsive`, `@ios`, `@android`, `@critical`

**Acceptance Criteria**:
- Migrate mobile portal functionality testing
- Implement responsive design validation testing
- Add mobile-specific workflow testing for critical paths
- Create mobile performance testing
- Implement mobile accessibility testing

**Technical Tasks**:
- Build mobile testing framework in `portal-tests/src/test/mobile/`
- Create responsive validation methods
- Add mobile workflow testing
- Implement performance validation

### ST-891: Migrate Performance & Security Critical Testing
**Estimate: M**

**Description**: Migrate performance, security, and vulnerability testing scenarios for critical business functions.

**Legacy References**:
- Performance-related scenarios across all feature files
- Security testing patterns in step definitions
- Tags: `@performance`, `@security`, `@load`, `@critical`

**Acceptance Criteria**:
- Migrate performance benchmarking tests for critical workflows
- Implement security vulnerability testing
- Add load testing scenarios for high-traffic functions
- Create performance regression testing
- Implement security compliance monitoring

**Technical Tasks**:
- Build performance testing framework in `portal-tests/src/test/performance/`
- Create security testing scenarios
- Add load testing capabilities
- Implement monitoring and analysis

## Phase 3 Success Criteria

### Critical Path Coverage
- All critical trade flow scenarios migrated and validated
- Customer matrix pages fully functional with consolidated testing
- Admin category Phase 1 migration completed (approximately 40% of 5,323 scenarios)

### Consolidation Achievements
- 30-40% overall scenario reduction achieved for migrated areas
- Data-driven testing patterns established
- Parameterization strategies proven effective

### Quality Assurance
- Functional equivalence validated for all migrated scenarios
- Performance improvements demonstrated
- Test reliability and stability improved

## Dependencies & Prerequisites

### Phase 2 Dependencies
- Comprehensive page object library (ST-858 to ST-875)
- Advanced validation and assertion framework
- Test data and fixture management system

### Business Dependencies
- Business stakeholder validation of critical scenarios
- Functional requirements confirmation
- Acceptance criteria approval

## Risk Mitigation

### Technical Risks
- **Functional Gaps**: Comprehensive mapping and validation framework
- **Performance Regression**: Continuous performance monitoring
- **Integration Issues**: Thorough integration testing with external systems

### Business Risks
- **Critical Function Impact**: Phased rollout with rollback capabilities
- **User Experience**: Extensive user acceptance testing
- **Business Continuity**: Parallel execution during transition

## Consolidation Summary

| Scenario Category | Original Count | Target Count | Reduction % | Strategy |
|-------------------|----------------|--------------|-------------|----------|
| Trade Flows | ~150 | ~40 | 73% | Account type parameterization |
| Matrix Interactions | ~200 | ~60 | 70% | Shared interaction patterns |
| Transaction Console States | 19 | 1 | 94% | Data-driven parameter matrix |
| Fund Validation | 17 | 4-5 | 75% | Comprehensive validation scenarios |
| Account Management | ~80 | ~25 | 69% | Account type parameterization |
| Admin Phase 1 | ~2,100 | ~1,300 | 38% | Comprehensive consolidation strategies |

## Deliverables

1. Critical trade flow test suite with consolidation
2. Comprehensive customer matrix testing
3. Admin transaction console testing (Phase 1)
4. Consolidated fund management testing
5. Streamlined account management testing
6. User management and authentication testing
7. Admin order processing and workflow testing
8. Admin pricing and validation testing
9. Integration and external system testing
10. Complex workflow testing (time deposits, etc.)
11. Admin cutoff and time management testing
12. Admin batch processing and scheduled task testing
13. Admin configuration and settings testing
14. Admin compliance and regulatory testing
15. Mobile and responsive testing
16. Performance and security testing

This phase establishes the core business functionality testing while demonstrating the significant benefits of consolidation strategies. The admin category migration begins in this phase with approximately 40% of the 5,323 admin scenarios, with the remainder migrated in Phase 4.
