# Selenium3 to Portal-Tests Migration Plan

## Executive Summary

This document outlines a comprehensive migration plan for transitioning from the legacy Selenium3 test framework (Java/Groovy/Cucumber) to the modern Portal-Tests framework (TypeScript/Playwright). The migration encompasses **1,004 feature files** containing **8,290 test scenarios** and requires replacement of the existing Jenkins/Kubernetes infrastructure with Pulumi-based Infrastructure as Code.

## Current State Analysis

### Selenium3 Repository Statistics
- **Total Feature Files**: 1,004
- **Total Test Scenarios**: 8,290
- **Unique Tags**: 12,029
- **Primary Test Categories**:
  - Admin Tests: 5,329 scenarios (64.3%)
  - Frontend Tests: 2,198 scenarios (26.5%)
  - Other/Tools: 463 scenarios (5.6%)
  - Remaining categories: 300 scenarios (3.6%)

### 2gP Application Test Coverage
- **Total Unit/Integration Tests**: 11,102
  - JavaScript Unit Tests: 737
  - Groovy Unit Tests: 2,061
  - Groovy Integration Tests: 124
  - Admin JS Tests: 519
  - Admin Groovy Unit Tests: 6,127
  - Admin Groovy Integration Tests: 1,534

### Portal-Tests Migration Progress
- **Migrated Test Files**: 31
- **Test Framework**: Playwright with TypeScript
- **Infrastructure**: Pulumi (AWS)
- **CI/CD**: GitHub Actions
- **Reporting**: Allure Reports

## Test Priority Matrix

Based on Google Analytics page visit data, tests should be prioritized as follows:

### Priority 1 - Critical User Paths (>50k visits)
1. **Trade Matrix** (129k visits) - 3 feature files, ~25 scenarios
2. **Account Matrix** (113k visits) - 22 feature files, 249 scenarios  
3. **Fund Matrix** (112k visits) - 8 feature files, ~80 scenarios
4. **Report Requests** (87k visits) - 11 feature files, 94 scenarios
5. **Entity Matrix** (51k visits) - 14 feature files, 109 scenarios

### Priority 2 - Important User Paths (10k-50k visits)
6. **Dashboard Tab** (29k visits) - 19 feature files, 131 scenarios
7. **Trade Ledger** (19k visits) - 24 feature files, 215 scenarios
8. **Account History** (11k visits) - 3 feature files, ~30 scenarios

### Priority 3 - Secondary User Paths (<10k visits)
9. **Compliance Tab** (6.5k visits) - 12 feature files, 209 scenarios

## Test Taxonomy and Categories

### Admin Console Tests (5,329 scenarios)
- **Transaction Console**: 1,482 scenarios
- **General Admin**: 1,936 scenarios
- **Account Console**: 564 scenarios
- **Fund Console**: 387 scenarios
- **Customer Console**: 194 scenarios
- **User Console**: 134 scenarios
- **International Rates Console**: 145 scenarios
- **Entity Console**: 93 scenarios
- **Fix Message Console**: 118 scenarios
- **Remaining Admin**: 276 scenarios

### Frontend/2gP Tests (2,198 scenarios)
- **Trade Ticket**: 568 scenarios
- **Account Matrix**: 249 scenarios
- **Trade Ledger**: 215 scenarios
- **Compliance Matrix**: 209 scenarios
- **Dashboard Matrix**: 131 scenarios
- **Auto Verify**: 121 scenarios
- **General Frontend**: 115 scenarios
- **Entity Matrix**: 109 scenarios
- **Fund Matrix**: 80 scenarios [Inference - estimated based on typical file counts]
- **Remaining Frontend**: 401 scenarios

### Integration & E2E Tests (300 scenarios)
- **Report Runner**: 94 scenarios
- **Use Cases**: 54 scenarios
- **Mobile Tests**: 47 scenarios
- **Swift Inbound**: 8 scenarios
- **Remaining Integration**: 97 scenarios

## Identified Test Overlaps and Optimization Opportunities

### Duplicate Test Coverage
[Inference] Based on analysis patterns:
1. **Unit Test Overlaps**: Approximately 15-20% of Selenium3 tests validate functionality already covered by unit tests
2. **Integration Test Overlaps**: 10-15% overlap with existing Groovy integration tests
3. **Redundant Scenarios**: Estimated 500-800 scenarios can be eliminated through consolidation

### Optimization Recommendations
1. Eliminate duplicate validation between unit and E2E tests
2. Consolidate similar test scenarios using data-driven approaches
3. Focus E2E tests on critical user journeys only
4. Move API/service validations to integration test layer

## Migration Plan - JIRA Structure

### Epic 1: Infrastructure Setup (Sprint 1)
**Goal**: Establish Pulumi infrastructure and CI/CD pipeline

#### Stories:
1. **INFRA-001**: Setup Pulumi Oracle RDS Infrastructure (8 points)
   - Configure qe-oracle-rds components
   - Setup ephemeral database instances
   - Configure security groups and networking

2. **INFRA-002**: Configure Portal-VM EC2 Infrastructure (5 points)
   - Setup AL2023 EC2 instances
   - Configure Application Load Balancer
   - Setup monitoring with New Relic

3. **INFRA-003**: GitHub Actions CI/CD Pipeline (5 points)
   - Configure workflow for portal-tests
   - Setup Allure reporting integration
   - Configure test sharding strategy

4. **INFRA-004**: Setup Test Environment Management (3 points)
   - Configure environment variables
   - Setup secrets management
   - Create environment provisioning scripts

### Epic 2: Test Framework Foundation (Sprint 1-2)
**Goal**: Establish core page objects and utilities

#### Stories:
1. **FRAME-001**: Core Page Object Architecture (8 points)
   - Create base page class
   - Implement common page components
   - Setup navigation helpers

2. **FRAME-002**: Authentication & Session Management (5 points)
   - Implement login page objects
   - Create session management utilities
   - Setup multi-user support

3. **FRAME-003**: Test Data Management Framework (8 points)
   - Create test data factories
   - Implement database utilities
   - Setup data cleanup mechanisms

4. **FRAME-004**: Common Utilities and Helpers (5 points)
   - Create wait utilities
   - Implement screenshot/video capture
   - Setup logging framework

### Epic 3: Priority 1 - Trade Matrix Migration (Sprint 2-3)
**Goal**: Migrate critical trade matrix functionality

#### Stories:
1. **TRADE-001**: Trade Matrix Page Objects (8 points)
   - Create trade matrix grid components
   - Implement filter/sort functionality
   - Setup column management

2. **TRADE-002**: Trade Creation Tests (8 points)
   - Migrate trade creation scenarios
   - Implement validation tests
   - Setup data-driven tests

3. **TRADE-003**: Trade Modification Tests (5 points)
   - Migrate edit/update scenarios
   - Implement approval workflows
   - Add cancellation tests

### Epic 4: Priority 1 - Account Matrix Migration (Sprint 3-4)
**Goal**: Migrate account matrix tests (249 scenarios)

#### Stories:
1. **ACCT-001**: Account Matrix Core Components (8 points)
   - Create account matrix page objects
   - Implement grid interactions
   - Setup filter mechanisms

2. **ACCT-002**: Account Reports Tests (8 points)
   - Migrate dividend accrual reports
   - Implement gain/loss reports
   - Add fund company reports

3. **ACCT-003**: Account Position Tests (5 points)
   - Migrate position overlay tests
   - Implement balance validations
   - Add transaction history tests

4. **ACCT-004**: Account Matrix Views (3 points)
   - Migrate view manager tests
   - Implement column manager tests
   - Add filter manager tests

### Epic 5: Priority 1 - Fund Matrix Migration (Sprint 4-5)
**Goal**: Migrate fund matrix functionality

#### Stories:
1. **FUND-001**: Fund Matrix Page Objects (5 points)
   - Create fund matrix components
   - Implement fund search/filter
   - Setup fund details views

2. **FUND-002**: Fund Selection Tests (5 points)
   - Migrate fund selection scenarios
   - Implement fund validation tests
   - Add disabled fund tests

3. **FUND-003**: Fund History Tests (3 points)
   - Migrate fund history scenarios
   - Implement rate validation
   - Add schedule tests

### Epic 6: Priority 1 - Report Requests Migration (Sprint 5-6)
**Goal**: Migrate report generation tests

#### Stories:
1. **REPORT-001**: Report Request Page Objects (5 points)
   - Create report request forms
   - Implement report type selection
   - Setup parameter configuration

2. **REPORT-002**: Report Generation Tests (8 points)
   - Migrate report runner scenarios
   - Implement scheduled reports
   - Add report validation tests

3. **REPORT-003**: Report Download Tests (3 points)
   - Implement download functionality
   - Add format validation
   - Setup report status checks

### Epic 7: Priority 2 - Dashboard Migration (Sprint 6-7)
**Goal**: Migrate dashboard functionality (131 scenarios)

#### Stories:
1. **DASH-001**: Dashboard Widget Framework (8 points)
   - Create widget base classes
   - Implement widget interactions
   - Setup widget configuration

2. **DASH-002**: Dashboard View Tests (5 points)
   - Migrate view management tests
   - Implement template tests
   - Add performance tests

3. **DASH-003**: Dashboard Data Tests (5 points)
   - Migrate widget data validation
   - Implement real-time updates
   - Add export functionality

### Epic 8: Priority 2 - Trade Ledger Migration (Sprint 7-8)
**Goal**: Migrate trade ledger tests (215 scenarios)

#### Stories:
1. **LEDGER-001**: Trade Ledger Page Objects (8 points)
   - Create ledger grid components
   - Implement ticket creation
   - Setup validation framework

2. **LEDGER-002**: Trade Import Tests (5 points)
   - Migrate import functionality
   - Implement validation tests
   - Add error handling tests

3. **LEDGER-003**: Ledger Filter Tests (5 points)
   - Migrate filter manager tests
   - Implement column manager tests
   - Add view manager tests

### Epic 9: Admin Console Migration (Sprint 8-12)
**Goal**: Migrate critical admin functionality

#### Stories:
1. **ADMIN-001**: Transaction Console Core (8 points)
   - Create transaction console page objects
   - Implement trade ticket functionality
   - Setup workflow validations

2. **ADMIN-002**: User Management Tests (5 points)
   - Migrate user console tests
   - Implement role management
   - Add permission tests

3. **ADMIN-003**: Fund Management Tests (8 points)
   - Migrate fund console tests
   - Implement fund configuration
   - Add schedule management

4. **ADMIN-004**: Customer Management Tests (5 points)
   - Migrate customer console tests
   - Implement entity management
   - Add account configuration

5. **ADMIN-005**: International Rates Tests (5 points)
   - Migrate rates console tests
   - Implement approval workflows
   - Add validation tests

### Epic 10: Compliance & Auto-Verify Migration (Sprint 12-13)
**Goal**: Migrate compliance and auto-verification tests

#### Stories:
1. **COMP-001**: Compliance Matrix Tests (8 points)
   - Migrate compliance rules tests
   - Implement validation scenarios
   - Add rule configuration tests

2. **COMP-002**: Auto-Verify Framework (8 points)
   - Create auto-verify components
   - Migrate verification tests
   - Implement exception handling

### Epic 11: Integration & E2E Tests (Sprint 13-14)
**Goal**: Migrate critical integration tests

#### Stories:
1. **INTEG-001**: Swift Integration Tests (5 points)
   - Migrate swift message tests
   - Implement MT message validations
   - Add MX message tests

2. **INTEG-002**: Report Runner Integration (5 points)
   - Migrate report runner tests
   - Implement scheduled job tests
   - Add email validation

3. **INTEG-003**: End-to-End Workflows (8 points)
   - Migrate critical user journeys
   - Implement cross-module tests
   - Add performance scenarios

### Epic 12: Test Optimization & Cleanup (Sprint 14-15)
**Goal**: Optimize test suite and remove redundancies

#### Stories:
1. **OPT-001**: Test Consolidation (8 points)
   - Identify and merge duplicate tests
   - Implement data-driven approaches
   - Remove redundant scenarios

2. **OPT-002**: Performance Optimization (5 points)
   - Implement parallel execution
   - Optimize test data setup
   - Add test sharding

3. **OPT-003**: Documentation & Training (3 points)
   - Create test documentation
   - Develop training materials
   - Setup knowledge transfer sessions

### Epic 13: Decommission Legacy Infrastructure (Sprint 15-16)
**Goal**: Sunset Selenium3 framework

#### Stories:
1. **DECOM-001**: Jenkins Pipeline Migration (5 points)
   - Migrate remaining Jenkins jobs
   - Update deployment scripts
   - Archive legacy configurations

2. **DECOM-002**: Legacy Code Cleanup (3 points)
   - Remove Selenium3 dependencies
   - Archive legacy test code
   - Update documentation

3. **DECOM-003**: Final Validation (5 points)
   - Run parallel test execution
   - Validate test coverage
   - Sign-off on migration

## Resource Requirements

### Team Composition
- **Test Automation Engineers**: 4-5 FTEs
- **DevOps Engineer**: 1 FTE (Part-time after Sprint 3)
- **QA Lead**: 1 FTE
- **Product Owner**: 0.5 FTE

### Timeline
- **Total Duration**: 16 Sprints (32 weeks)
- **Phase 1** (Infrastructure & Foundation): Sprints 1-2
- **Phase 2** (Priority 1 Tests): Sprints 3-6
- **Phase 3** (Priority 2 Tests): Sprints 7-8
- **Phase 4** (Admin & Remaining): Sprints 9-14
- **Phase 5** (Optimization & Decommission): Sprints 15-16

## Risk Mitigation

### Technical Risks
1. **Data Migration Complexity**: Mitigate with phased approach and parallel execution
2. **Test Coverage Gaps**: Implement coverage tracking and validation checkpoints
3. **Performance Degradation**: Regular performance benchmarking and optimization

### Process Risks
1. **Knowledge Transfer**: Comprehensive documentation and pair programming
2. **Timeline Delays**: Buffer time built into each epic
3. **Production Issues**: Maintain Selenium3 until full validation complete

## Success Metrics

### Quantitative Metrics
- **Test Execution Time**: Target 50% reduction
- **Test Maintenance**: Target 40% reduction in maintenance effort
- **Test Coverage**: Maintain 95%+ critical path coverage
- **Infrastructure Cost**: Target 30% reduction

### Qualitative Metrics
- Improved test reliability and stability
- Enhanced debugging capabilities
- Better integration with CI/CD pipeline
- Simplified test maintenance

## Conclusion

This migration plan provides a structured approach to transitioning from Selenium3 to Portal-Tests while maintaining test coverage and minimizing risk. The prioritization based on actual usage data ensures critical user paths are migrated first, while the phased approach allows for continuous validation and adjustment throughout the migration process.

****