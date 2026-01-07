# Phase 2: Core Page Objects & Utilities (Weeks 5-12)

## Phase Overview

**Goal**: Build comprehensive page object library and utility framework for Playwright/TypeScript implementation

**Duration**: 8 weeks  
**Stories**: ST-858 to ST-875 (18 stories)

This phase focuses on creating the comprehensive page object library and utility framework required to support the migration of selenium3 test scenarios. The page objects will directly implement business logic without the Gherkin layer, providing a modern TypeScript foundation for all test scenarios.

## Epic: Comprehensive Page Object Library

### ST-858: Build Admin Console Page Objects
**Estimate: L**

**Description**: Create comprehensive page objects for all admin console functionality including transaction console, fund console, account console, and user management.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/` - 550 admin feature files, 5,323 scenarios
- `selenium3/src/test/groovy/steps/admin/` - Admin step definitions
- `selenium3/src/main/groovy/pages/admin/` - 74 admin page objects
- Tags: `@admin`, `@transactionConsole`, `@fundConsole`, `@accountConsole`, `@userConsole`

**Acceptance Criteria**:
- Create page objects for Transaction Console with all views and filters
- Build Fund Console page objects with fund creation, management, and validation
- Implement Account Console page objects with account management capabilities
- Create User Console page objects for user administration
- Add Customer Console page objects for customer management
- Implement all admin popup and modal interactions

**Technical Tasks**:
- Extend `portal-tests/src/page/admin/transactionsConsolePage.ts`
- Create `portal-tests/src/page/admin/fundConsolePage.ts`
- Build comprehensive admin popup library in `portal-tests/src/page/admin/popup/`
- Add admin validation utilities in `portal-tests/src/util/adminValidation.ts`

### ST-859: Build Customer Portal Page Objects
**Estimate: L**

**Description**: Create comprehensive page objects for all customer-facing portal functionality including matrix pages, dashboard, and trade interfaces.

**Legacy References**:
- `selenium3/src/test/resources/features/frontEnd/` - 264 frontend feature files, 2,189 scenarios
- `selenium3/src/test/groovy/steps/frontEnd/` - Frontend step definitions
- `selenium3/src/main/groovy/pages/frontend/` - 38 frontend page objects
- Tags: `@frontend`, `@matrix`, `@dashboard`, `@portal`

**Acceptance Criteria**:
- Enhance Account Matrix page objects with all interactions
- Build Entity Matrix page objects with subgrid functionality
- Create Fund Matrix page objects with fund interactions
- Implement Trade Matrix page objects with trade ticket workflows
- Add Dashboard page objects with widget interactions
- Create Direct Securities Matrix page objects

**Technical Tasks**:
- Enhance existing matrix page objects in `portal-tests/src/page/customer/`
- Create comprehensive modal and popup library
- Add widget interaction utilities
- Implement matrix navigation and filtering utilities

### ST-860: Create Trade Ticket & Transaction Page Objects
**Estimate: L**

**Description**: Build comprehensive page objects for trade ticket creation, editing, approval, and transaction management workflows.

**Legacy References**:
- `selenium3/src/test/resources/features/frontEnd/tradeTicket2gP/` - Trade ticket features
- `selenium3/src/test/groovy/steps/frontEnd/tradeTicket/` - Trade ticket step definitions
- `selenium3/src/main/groovy/pages/frontend/tradeTicket/` - Trade ticket page objects
- Tags: `@tradeTicket`, `@trade`, `@transaction`, `@approval`, `@workflow`

**Acceptance Criteria**:
- Create trade ticket creation page objects for all account types
- Build trade ticket editing and modification workflows
- Implement trade ticket approval and submission processes
- Add transaction validation and verification page objects
- Create trade ticket tracking and history page objects
- Implement exchange and complex trade workflows

**Technical Tasks**:
- Create `portal-tests/src/page/common/tradeTicket/` directory structure
- Build trade workflow page objects
- Add transaction validation utilities
- Implement trade ticket state management

### ST-861: Build Navigation & Common Component Library
**Estimate: M**

**Description**: Create reusable navigation and common component page objects used across all portal areas.

**Legacy References**:
- `selenium3/src/main/groovy/pages/common/` - Common page components
- `selenium3/src/main/groovy/core/components/` - Reusable components
- Navigation elements across all feature files

**Acceptance Criteria**:
- Build comprehensive navigation component library
- Create reusable form component page objects
- Implement table and grid interaction utilities
- Add modal and popup base classes
- Create date picker and input field utilities
- Build notification and alert handling components

**Technical Tasks**:
- Extend `portal-tests/src/page/common/component/` directory
- Create reusable component base classes
- Add interaction utility methods
- Implement component validation framework

### ST-862: Create Mobile & Responsive Page Objects
**Estimate: S**

**Description**: Build page objects for mobile and responsive portal functionality.

**Legacy References**:
- `selenium3/src/test/resources/features/mobile/` - Mobile feature files
- `selenium3/src/test/groovy/steps/mobile/` - Mobile step definitions
- Tags: `@mobile`, `@responsive`, `@ios`, `@android`

**Acceptance Criteria**:
- Create mobile-specific page objects and interactions
- Implement responsive design testing utilities
- Add mobile navigation and gesture support
- Create mobile widget and dashboard page objects
- Implement mobile-specific validation methods

**Technical Tasks**:
- Create `portal-tests/src/page/mobile/` directory structure
- Build mobile interaction utilities
- Add responsive testing framework
- Implement mobile-specific validations

### ST-863: Build Integration & API Page Objects
**Estimate: L**

**Description**: Create page objects and utilities for integration testing, API interactions, and external system validations.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/general/integrations/` - Integration features
- `selenium3/src/test/resources/features/admin/general/ingest/` - Data ingestion features
- `selenium3/src/test/groovy/steps/integrations/` - Integration step definitions
- Tags: `@integration`, `@api`, `@swift`, `@ftp`, `@email`, `@database`

**Acceptance Criteria**:
- Create SWIFT message validation page objects
- Build FTP/SFTP integration testing utilities
- Implement email validation and verification
- Add database validation page objects
- Create file processing and validation utilities
- Implement integration workflow page objects

**Technical Tasks**:
- Create `portal-tests/src/page/integration/` directory structure
- Build API interaction utilities
- Add external system validation methods
- Implement integration testing framework

### ST-864: Create Advanced Validation & Assertion Library
**Estimate: M**

**Description**: Build comprehensive validation and assertion library for complex business logic validation.

**Legacy References**:
- `selenium3/src/main/groovy/core/validators/` - Validation utilities
- `selenium3/src/main/groovy/core/assertions/` - Custom assertions
- Business rule validations across all step definitions

**Acceptance Criteria**:
- Create business rule validation utilities
- Build financial calculation validation methods
- Implement data consistency validation across systems
- Add complex workflow validation utilities
- Create custom assertion methods for domain-specific validations

**Technical Tasks**:
- Create `portal-tests/src/util/validation/` directory structure
- Build business logic validation utilities
- Add custom assertion methods
- Implement validation rule engine

### ST-865: Build Test Data & Fixture Management
**Estimate: L**

**Description**: Create comprehensive test data management and fixture system for complex test scenarios.

**Legacy References**:
- `selenium3/testFiles/` - Test data files
- `selenium3/src/main/groovy/core/domain/` - Domain model classes
- `selenium3/src/main/groovy/core/services/DataService.groovy` - Data service classes
- Tags: `@dataSetup`, `@testData`, `@fixtures`

**Acceptance Criteria**:
- Build dynamic test data generation utilities
- Create fixture management for complex test scenarios
- Implement test data relationship management
- Add test data cleanup and isolation utilities
- Create parameterized test data support

**Technical Tasks**:
- Enhance `portal-tests/src/fixture/` directory structure
- Build test data generation utilities
- Add data relationship management
- Implement fixture lifecycle management

### ST-866: Create Performance & Load Testing Utilities
**Estimate: M**

**Description**: Build utilities for performance testing and load validation within the Playwright framework.

**Legacy References**:
- `selenium3/src/test/resources/features/performance/` - Performance test features
- Performance-related tags: `@performance`, `@load`, `@stress`
- Load testing configurations in build files

**Acceptance Criteria**:
- Create performance monitoring utilities
- Build load testing simulation capabilities
- Implement response time validation methods
- Add resource usage monitoring
- Create performance regression detection

**Technical Tasks**:
- Create `portal-tests/src/util/performance/` directory structure
- Build performance monitoring utilities
- Add load testing capabilities
- Implement performance validation methods

### ST-867: Build Error Handling & Recovery Framework
**Estimate: L**

**Description**: Create comprehensive error handling, recovery, and resilience framework for large-scale test execution.

**Legacy References**:
- `selenium3/src/main/groovy/core/exceptions/` - Custom exception classes
- `selenium3/src/main/groovy/core/utils/RetryUtil.groovy` - Retry utilities
- Error handling patterns across all step definitions

**Acceptance Criteria**:
- Build intelligent error detection and categorization
- Create automatic retry and recovery mechanisms
- Implement test state recovery utilities
- Add error reporting and analysis tools
- Create test resilience and stability utilities

**Technical Tasks**:
- Create error handling framework
- Build retry and recovery mechanisms
- Add error analysis utilities
- Implement stability monitoring

### ST-868: Create Test Maintenance & Refactoring Tools
**Estimate: L**

**Description**: Build tools for automated test maintenance, refactoring, and optimization.

**Legacy References**:
- Code quality patterns from `selenium3/src/main/groovy/`
- Maintenance utilities and helper classes
- Refactoring patterns used in step definitions

**Acceptance Criteria**:
- Create automated test refactoring utilities
- Build test optimization and cleanup tools
- Implement test code quality analysis
- Add automated test documentation generation
- Create test maintenance scheduling and tracking

**Technical Tasks**:
- Build maintenance automation tools
- Create refactoring utilities
- Add quality analysis framework
- Implement maintenance tracking system

### ST-869: Build Cross-Browser & Environment Testing
**Estimate: M**

**Description**: Create utilities for cross-browser testing and environment-specific validations.

**Legacy References**:
- `selenium3/browserstack.yml` - Browser testing configuration
- Environment-specific configurations in gradle files
- Cross-browser test execution patterns

**Acceptance Criteria**:
- Implement cross-browser compatibility testing
- Create environment-specific test configurations
- Build browser-specific interaction utilities
- Add environment validation and setup utilities
- Create cross-environment test result comparison

**Technical Tasks**:
- Enhance browser configuration management
- Build cross-browser testing utilities
- Add environment-specific validations
- Implement result comparison framework

### ST-870: Create Security & Authentication Testing
**Estimate: M**

**Description**: Build comprehensive security and authentication testing utilities.

**Legacy References**:
- `selenium3/src/test/resources/features/admin/security/` - Security test features
- Authentication-related step definitions
- Tags: `@security`, `@authentication`, `@authorization`, `@login`

**Acceptance Criteria**:
- Create authentication workflow testing utilities
- Build authorization and permission validation
- Implement security vulnerability testing
- Add session management testing utilities
- Create security compliance validation

**Technical Tasks**:
- Build authentication testing framework
- Create security validation utilities
- Add compliance testing methods
- Implement security monitoring

### ST-871: Build Accessibility & Compliance Testing
**Estimate: S**

**Description**: Create accessibility and compliance testing utilities.

**Legacy References**:
- Accessibility requirements from existing tests
- Compliance validation patterns
- Tags: `@accessibility`, `@compliance`, `@a11y`

**Acceptance Criteria**:
- Implement accessibility testing automation
- Create compliance validation utilities
- Build WCAG compliance checking
- Add accessibility reporting and analysis
- Create compliance monitoring dashboard

**Technical Tasks**:
- Build accessibility testing framework
- Create compliance validation utilities
- Add accessibility reporting
- Implement compliance monitoring

### ST-872: Build ReportRunner & Business Reporting Page Objects
**Estimate: L**

**Description**: Create comprehensive page objects and utilities for business reporting functionality.

**Legacy References**:
- `selenium3/src/test/resources/features/reportRunner/` - 11 files, 94 scenarios
- Tags: `@dividendAccrualReports`, `@gainLossReports`, `@fundCompanyReports`, `@reportRunner`

**Acceptance Criteria**:
- Create report generation and scheduling page objects
- Build report validation and verification utilities
- Implement dashboard reporting page objects
- Add report export and delivery functionality
- Create report monitoring and alerting

**Technical Tasks**:
- Build reporting framework in `portal-tests/src/page/admin/reports/`
- Create report validation methods
- Add scheduling utilities
- Implement export functionality

### ST-873: Build "Other" Category & Miscellaneous Testing Page Objects
**Estimate: L**

**Description**: Create page objects for miscellaneous testing categories including performance, general testing, and specialized workflows.

**Legacy References**:
- `selenium3/src/test/resources/features/Other/` - 135 files, 457 scenarios
- Performance testing scenarios
- General workflow testing
- Specialized business logic testing

**Acceptance Criteria**:
- Create performance testing page objects
- Build general workflow testing utilities
- Implement specialized business logic page objects
- Add performance monitoring capabilities
- Create workflow validation utilities

**Technical Tasks**:
- Build miscellaneous testing framework
- Create performance testing utilities
- Add workflow validation methods
- Implement specialized testing capabilities

### ST-874: Build Compliance Microservice & External Service Page Objects
**Estimate: M**

**Description**: Create page objects for compliance microservice integration and external service interactions.

**Legacy References**:
- `selenium3/src/test/resources/features/complianceMicroservice/` - 1 file, 9 scenarios
- `selenium3/src/test/resources/features/sweepsImport/` - 4 files, 26 scenarios
- `selenium3/src/test/resources/features/swiftInbound/` - 2 files, 8 scenarios
- Tags: `@compliance`, `@sweepsImport`, `@swiftInbound`

**Acceptance Criteria**:
- Create compliance microservice integration page objects
- Build sweeps import functionality page objects
- Implement SWIFT inbound message processing utilities
- Add external service validation methods
- Create integration monitoring capabilities

**Technical Tasks**:
- Build compliance integration framework
- Create import processing utilities
- Add SWIFT message validation
- Implement external service testing

### ST-875: Build Use Case & End-to-End Workflow Page Objects
**Estimate: L**

**Description**: Create comprehensive page objects for complex use case scenarios and end-to-end workflow testing.

**Legacy References**:
- `selenium3/src/test/resources/features/useCases/` - 21 files, 52 scenarios
- `selenium3/src/test/resources/features/EndToEnd/` - 1 file, 7 scenarios
- Complex workflow scenarios across multiple systems
- Tags: `@useCases`, `@EndToEnd`, `@workflow`

**Acceptance Criteria**:
- Create end-to-end workflow page objects
- Build complex use case scenario utilities
- Implement multi-system integration testing
- Add workflow state management
- Create comprehensive validation methods

**Technical Tasks**:
- Build workflow testing framework in `portal-tests/src/page/workflows/`
- Create use case scenario utilities
- Add multi-system integration methods
- Implement state management utilities

## Phase 2 Success Criteria

### Page Object Completeness
- All major portal functionality covered by page objects
- Reusable component library reduces code duplication by 70%
- Page objects support all interaction patterns from selenium3

### Utility Framework Robustness
- Comprehensive validation and assertion library
- Advanced error handling and recovery mechanisms
- Performance and security testing capabilities

### Development Efficiency
- Page object templates accelerate test development
- Maintenance tools reduce ongoing effort by 60%
- Cross-browser and environment testing simplified

## Dependencies & Prerequisites

### Phase 1 Dependencies
- Enhanced Pulumi infrastructure (ST-850)
- Test data management utilities (ST-851)
- Advanced test configuration (ST-852)

### Technical Dependencies
- Existing `portal-tests/src/page/` structure
- Playwright testing framework
- TypeScript development environment

## Risk Mitigation

### Technical Risks
- **Page Object Complexity**: Implement clear separation of concerns
- **Browser Compatibility**: Comprehensive cross-browser testing utilities
- **Performance Impact**: Optimize page object interactions

### Process Risks
- **Learning Curve**: Comprehensive documentation and examples
- **Code Quality**: Automated quality checks and review processes
- **Maintenance Overhead**: Automated maintenance and refactoring tools

## Deliverables

1. Comprehensive admin console page objects (5,323 scenarios support)
2. Complete customer portal page object library (2,189 scenarios support)
3. Trade ticket and transaction management page objects
4. Reusable navigation and component library
5. Mobile and responsive testing page objects
6. Integration and API testing utilities
7. Advanced validation and assertion framework
8. Test data and fixture management system
9. Performance and load testing utilities
10. Error handling and recovery framework
11. Test maintenance and refactoring tools
12. Cross-browser and environment testing utilities
13. Security and authentication testing framework
14. Accessibility and compliance testing tools
15. **ReportRunner & business reporting page objects (94 scenarios)**
16. **"Other" category & miscellaneous testing utilities (457 scenarios)**
17. **Compliance microservice & external service integration (43 scenarios)**
18. **Use case & end-to-end workflow page objects (59 scenarios)**

This comprehensive page object library forms the foundation for migrating all selenium3 test scenarios to modern Playwright/TypeScript implementation without the Gherkin layer.

