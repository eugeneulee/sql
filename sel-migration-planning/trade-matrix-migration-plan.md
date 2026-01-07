# Trade Matrix Migration Plan - Detailed Task Breakdown

## Executive Summary

This document provides a comprehensive breakdown of all tasks required to migrate **positive testing scenarios** for Trade Matrix features from the legacy selenium3 project to the new portal-tests project. The plan focuses on business-critical functionality while excluding negative/error condition testing.

## Trade Matrix Feature Analysis

### Current State Assessment

**Legacy Implementation:**
- **Feature Files Location**: `selenium3/src/test/resources/features/frontEnd/tradeMatrix/`
  - `trade_matrix.feature` - Core trade matrix scenarios
  - `export_data.feature` - Export functionality tests
  - `trade_matrix_360T_time_deposit.feature` - Time deposit specific tests
- **Step Definitions**: `selenium3/src/test/groovy/steps/frontEnd/tradeMatrix/TradeMatrixSteps.groovy`
- **Page Objects**: `selenium3/src/main/groovy/pages/frontend/TradeMatrixPage.groovy` (800+ lines)
- **Test Data Location**: `selenium3/testFiles/frontend/matrix/trade/`
  - **Main YAML Files**: 108+ validation files (e.g., `MatrixTM1_US3831-1a.yaml`)
  - **Export Data**: PDF and CSV export validation files
- **Legacy Tags**: `@2gP`, `@frontend`, `@tradeMatrix`, `@exportData`, `@US3831`, `@US3945`, `@US4554`, `@US4991`, `@US5922`, `@FICA`, `@VNAV`, `@salesRep`

**New Implementation Status:**
- **Location**: `portal-tests/src/page/customer/tradeMatrixPage.ts`
- **Current State**: Basic page object exists (124 lines)
- **Test Coverage**: Minimal (2 basic smoke tests)

## Core Trade Matrix Features

### 1. **View Management & Navigation**
- **All Tickets View**: Default view showing all trade transactions
- **All Approved Tickets**: Filtered view for approved transactions only  
- **All Closed Tickets**: Filtered view for closed/fulfilled transactions
- **Custom Views**: User-created views with specific column/filter configurations
- **View Persistence**: Saving and loading custom view configurations

### 2. **Matrix Display & Column Management**
- **Core Columns**: TTID, TXID, Settle Date, Type, Shares, Price, Amount, Product Name/ID, Account ID/Nickname, Status
- **Extended Columns**: Trade Date, Value Date, Currency, Pending/Available Balance, Schedule, Account Type
- **Audit Columns**: Creator, Submitter, Approver, Transaction Created/Submitted/Approved, Ticket Approved
- **Column Visibility**: Show/hide columns via column manager
- **Column Persistence**: Save column preferences per view

### 3. **Data Validation & Display**
- **Transaction Types**: Purchase, Redemption, Exchange, Deposit, Withdrawal, Wire
- **Account Types**: DIRECT, CUSTODY, CLEARING, FICA, Demand Deposit
- **Product Types**: Mutual Funds, Time Deposits, Direct Securities, VNAV products
- **Status Display**: Pending, Approved, Fulfilled, Cancelled, Expired
- **Balance Display**: Pending and Available balances with proper formatting
- **Date Handling**: Trade dates, settle dates, value dates with timezone considerations

### 4. **Specialized Features**
- **FICA Integration**: FICA-specific transaction display and validation
- **VNAV Support**: Variable NAV products with price/share columns
- **Sales Rep Access**: Sales representative user access and data visibility
- **Demand Deposit**: Specialized handling for demand deposit transactions
- **Time Zone Handling**: Proper display of dates across different time zones

### 5. **Export Functionality**
- **CSV Export**: Export filtered data to CSV format
- **PDF Export**: Export trade matrix data to PDF reports
- **Date Range Export**: Export with specific date range filtering
- **Column Selection**: Export only visible/selected columns

### 6. **Interactive Features**
- **Pagination**: Navigate through large datasets
- **Sorting**: Sort by any column
- **Filtering**: Apply filters to narrow down results
- **Trade Ticket Links**: Click-through to individual trade tickets
- **Refresh**: Real-time data refresh capabilities

## Migration Task Breakdown

### **Phase 1: Core Infrastructure (Week 1 - 3 days)**

#### **Task 1.1: Enhanced Page Object Foundation**
**Duration**: 1 day
**Story Points**: 3

**Description**: Enhance the existing TradeMatrixPage.ts with comprehensive locators and base methods.

**Deliverables**:
- Enhanced page object with all column locators
- View selection dropdown methods
- Loading state management
- Basic navigation methods

**Technical Tasks**:
- Add locators for all 20+ matrix columns
- Implement view selection methods
- Add loading spinner wait methods
- Create column visibility detection methods

**Acceptance Criteria**:
- All column locators properly defined
- View switching functionality works
- Loading states properly handled
- Page navigation methods implemented

---

#### **Task 1.2: Data Models & Types**
**Duration**: 1 day  
**Story Points**: 2

**Description**: Create TypeScript interfaces and data models for trade matrix data validation.

**Deliverables**:
- TradeTransaction interface
- TradeMatrixView enum
- Column definitions and types
- Validation helper types

**Technical Tasks**:
- Define TradeTransaction interface with all fields
- Create TradeMatrixView enum for different views
- Add column type definitions
- Create validation result types

**Acceptance Criteria**:
- All data models properly typed
- Enums cover all view types
- Interfaces match legacy YAML structure
- Type safety enforced

---

#### **Task 1.3: Test Utilities & Helpers**
**Duration**: 1 day
**Story Points**: 2

**Description**: Build utility functions for trade matrix testing and validation.

**Deliverables**:
- Data comparison utilities
- Date formatting helpers
- Currency formatting utilities
- Test data generators

**Technical Tasks**:
- Create trade data comparison functions
- Add date/time formatting utilities
- Build currency formatting helpers
- Create test data factory methods

**Acceptance Criteria**:
- Data comparison works accurately
- Date formatting handles timezones
- Currency formatting matches legacy
- Test data generation is flexible

---

### **Phase 2: View Management & Navigation (Week 1-2 - 3 days)**

#### **Task 2.1: Basic View Testing**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement testing for the three core views: All Tickets, All Approved Tickets, All Closed Tickets.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/tradeMatrix/trade_matrix.feature` lines 6-14
- **Scenario**: "Validate tickets displayed for 'All Tickets' view" (@US3831-1)
- **Test Data**: `selenium3/testFiles/frontend/matrix/trade/MatrixTM1_US3831-1a.yaml`, `MatrixTM1_US3831-1b.yaml`, `MatrixTM1_US3831-1c.yaml`
- **Step Definition**: `TradeMatrixSteps.groovy` line 35 - `Given the current trade matrix view is "([^"]*)"`
- **Page Object**: `TradeMatrixPage.groovy` lines 37-44 - `selectView()` method
- **Tags**: `@frontend005`, `@US3831`, `@US3831-1`, `@US3958`, `@US3970`, `@US3954`, `@US4554`, `@regression01_043`

**Deliverables**:
- Tests for all three core views
- View switching validation
- Data accuracy verification for each view

**Technical Tasks**:
- Implement "All Tickets" view test
- Implement "All Approved Tickets" view test  
- Implement "All Closed Tickets" view test
- Add view-specific data validation

**Acceptance Criteria**:
- All three views load correctly
- Data filtering works per view type
- View switching maintains state
- Data matches expected results

---

#### **Task 2.2: Custom View Management**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement custom view creation, saving, and loading functionality.

**Legacy Reference**: `TradeMatrixPage.groovy` lines 58-65

**Deliverables**:
- Custom view creation tests
- View saving functionality
- View loading and persistence tests
- View deletion capabilities

**Technical Tasks**:
- Implement view creation workflow
- Add view saving mechanisms
- Create view loading tests
- Add view management validation

**Acceptance Criteria**:
- Custom views can be created
- Views save and persist correctly
- View loading restores state
- View management UI works

---

#### **Task 2.3: View Persistence & User Preferences**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test view persistence across sessions and user preference handling.

**Deliverables**:
- Session persistence tests
- User preference validation
- Cross-browser view consistency
- View state management tests

**Technical Tasks**:
- Test view persistence across sessions
- Validate user-specific view preferences
- Check cross-browser consistency
- Test view state management

**Acceptance Criteria**:
- Views persist across browser sessions
- User preferences are maintained
- View state is consistent
- No data loss on refresh

---

### **Phase 3: Column Management & Display (Week 2 - 3 days)**

#### **Task 3.1: Core Column Display Testing**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test display and validation of core trade matrix columns.

**Legacy Reference**: `trade_matrix.feature` lines 85-125 (column visibility scenarios)

**Deliverables**:
- Core column display tests
- Column data validation
- Column formatting verification
- Default column set testing

**Technical Tasks**:
- Test TTID, TXID column display
- Validate date column formatting
- Check amount/currency formatting
- Verify product information display

**Acceptance Criteria**:
- All core columns display correctly
- Data formatting is accurate
- Column alignment is proper
- Default columns match specification

---

#### **Task 3.2: Extended Column Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test extended columns including audit trail and balance information.

**Legacy Reference**: `trade_matrix.feature` lines 127-159 (submitter/approver columns)

**Deliverables**:
- Extended column visibility tests
- Audit trail column validation
- Balance column testing
- Column manager functionality

**Technical Tasks**:
- Test audit trail columns (Creator, Submitter, Approver)
- Validate timestamp columns
- Check balance columns (Pending, Available)
- Test column show/hide functionality

**Acceptance Criteria**:
- Extended columns display when enabled
- Audit trail data is accurate
- Balance calculations are correct
- Column manager works properly

---

#### **Task 3.3: Column Customization & Persistence**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test column customization, ordering, and persistence across sessions.

**Legacy Reference**: `TradeMatrixPage.groovy` lines 261-280 (column management)

**Deliverables**:
- Column customization tests
- Column ordering validation
- Column persistence testing
- Column manager UI tests

**Technical Tasks**:
- Test column show/hide persistence
- Validate column ordering changes
- Check column width adjustments
- Test column manager UI interactions

**Acceptance Criteria**:
- Column preferences persist
- Column ordering is maintained
- Column widths are saved
- UI interactions work smoothly

---

### **Phase 4: Data Validation & Transaction Types (Week 2-3 - 3 days)**

#### **Task 4.1: Standard Transaction Types**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test display and validation of standard transaction types (Purchase, Redemption, Exchange).

**Legacy Reference**: Multiple YAML files for different transaction types

**Deliverables**:
- Purchase transaction tests
- Redemption transaction tests
- Exchange transaction tests
- Transaction type validation

**Technical Tasks**:
- Test purchase transaction display
- Validate redemption transaction data
- Check exchange transaction formatting
- Verify transaction type indicators

**Acceptance Criteria**:
- All transaction types display correctly
- Transaction-specific data is accurate
- Type indicators are clear
- Data formatting is consistent

---

#### **Task 4.2: Specialized Transaction Types**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test specialized transaction types including deposits, withdrawals, and wires.

**Legacy Reference**: YAML files with deposit/withdrawal transactions

**Deliverables**:
- Deposit transaction tests
- Withdrawal transaction tests
- Wire transaction tests
- Specialized type validation

**Technical Tasks**:
- Test deposit transaction handling
- Validate withdrawal transaction display
- Check wire transaction formatting
- Verify specialized type indicators

**Acceptance Criteria**:
- Specialized transactions display correctly
- Type-specific data is accurate
- Special formatting is applied
- Transaction flows are clear

---

#### **Task 4.3: Account Type Variations**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test transaction display across different account types (DIRECT, CUSTODY, CLEARING, FICA).

**Legacy Reference**: `ficatm04_US3831-5.yaml` and other account-specific files

**Deliverables**:
- DIRECT account testing
- CUSTODY account testing
- CLEARING account testing
- FICA account testing

**Technical Tasks**:
- Test DIRECT account transaction display
- Validate CUSTODY account handling
- Check CLEARING account formatting
- Verify FICA account integration

**Acceptance Criteria**:
- All account types work correctly
- Account-specific data displays
- Type indicators are accurate
- Data integrity is maintained

---

### **Phase 5: FICA Integration & Specialized Features (Week 3 - 3 days)**

#### **Task 5.1: FICA Transaction Display**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test FICA-specific transaction display and validation.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/tradeMatrix/trade_matrix.feature` lines 16-26
- **Scenarios**: 
  - "All FICA transactions, manually added and automatic, are seen on front end" (@US3831-5)
  - "Expired FICA txs are expired" (@US3945-1)
- **Test Data**: 
  - `selenium3/testFiles/frontend/matrix/trade/ficatm04_US3831-5.yaml`
  - `selenium3/testFiles/frontend/matrix/trade/ficafe03_US3945-1.yaml`
- **Step Definition**: `TradeMatrixSteps.groovy` lines 41-54 - FICA transaction validation
- **Page Object**: `TradeMatrixPage.groovy` lines 311-365 - `verifyAllTransactionData()` method
- **Tags**: `@frontend005`, `@FICA`, `@US3831`, `@US3831-5`, `@US3945`, `@US3945-1`, `@US3958`, `@US3970`, `@regression01_043`, `@regression01_037`

**Deliverables**:
- FICA transaction display tests
- FICA-specific column validation
- FICA status handling tests
- FICA data accuracy verification

**Technical Tasks**:
- Test FICA transaction visibility
- Validate FICA-specific columns
- Check FICA status indicators
- Verify FICA data accuracy

**Acceptance Criteria**:
- FICA transactions display correctly
- FICA-specific data is accurate
- Status indicators work properly
- No unauthorized data exposure

---

#### **Task 5.2: FICA Expiration Handling**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test FICA transaction expiration logic and display.

**Legacy Reference**: `trade_matrix.feature` lines 22-26 (expired FICA transactions)

**Deliverables**:
- FICA expiration tests
- Expired status validation
- Expiration date handling
- FICA lifecycle testing

**Technical Tasks**:
- Test FICA expiration detection
- Validate expired status display
- Check expiration date formatting
- Verify FICA lifecycle states

**Acceptance Criteria**:
- Expired FICA transactions are identified
- Expiration status is clear
- Date handling is accurate
- Lifecycle transitions work

---

#### **Task 5.3: FICA Credits, Debits, and AI**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test FICA credit, debit, and automatic investment (AI) transaction handling.

**Legacy Reference**: `trade_matrix.feature` lines 17-20 (no credits, debits, or AI)

**Deliverables**:
- FICA credit transaction tests
- FICA debit transaction tests
- FICA AI transaction tests
- FICA transaction type validation

**Technical Tasks**:
- Test FICA credit display
- Validate FICA debit handling
- Check FICA AI transactions
- Verify FICA type indicators

**Acceptance Criteria**:
- FICA credits display correctly
- FICA debits are handled properly
- FICA AI transactions work
- Type differentiation is clear

---

### **Phase 6: VNAV & Advanced Features (Week 3-4 - 3 days)**

#### **Task 6.1: VNAV Product Support**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test Variable NAV product display with price and share columns.

**Legacy Reference**: `trade_matrix.feature` lines 28-32 (VNAV trade matrix)

**Deliverables**:
- VNAV product display tests
- Price column validation
- Share column testing
- VNAV-specific formatting

**Technical Tasks**:
- Test VNAV product identification
- Validate price column accuracy
- Check share column calculations
- Verify VNAV formatting rules

**Acceptance Criteria**:
- VNAV products are identified
- Price columns are accurate
- Share calculations are correct
- Formatting follows VNAV rules

---

#### **Task 6.2: Pending & Available Balance Columns**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test pending and available balance column display and calculations.

**Legacy Reference**: `trade_matrix.feature` lines 34-40 (balance columns)

**Deliverables**:
- Pending balance tests
- Available balance tests
- Balance calculation validation
- Balance display formatting

**Technical Tasks**:
- Test pending balance accuracy
- Validate available balance calculations
- Check balance formatting
- Verify balance update timing

**Acceptance Criteria**:
- Pending balances are accurate
- Available balances calculate correctly
- Formatting is consistent
- Updates reflect real-time changes

---

#### **Task 6.3: Sales Rep User Access**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test sales representative user access and data visibility permissions.

**Legacy Reference**: `trade_matrix.feature` lines 45-54 (sales rep access)

**Deliverables**:
- Sales rep login tests
- Sales rep data visibility tests
- Sales rep permission validation
- Sales rep UI testing

**Technical Tasks**:
- Test sales rep authentication
- Validate sales rep data access
- Check permission boundaries
- Verify sales rep UI elements

**Acceptance Criteria**:
- Sales reps can access trade matrix
- Data visibility is appropriate
- Permissions are enforced
- UI is sales rep appropriate

---

### **Phase 7: Export Functionality (Week 4 - 3 days)**

#### **Task 7.1: CSV Export Testing**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test CSV export functionality with various data sets and filters.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/tradeMatrix/export_data.feature` lines 7-17
- **Scenarios**:
  - "Verify exported data on the Trade Matrix page (fica values)" (@US3970-1)
  - "Verify exported data on the Trade Matrix page (shares column)" (@US4554-2)
- **Test Data**: Export validation files in `selenium3/testFiles/frontend/matrix/trade/export/`
- **Step Definition**: `TradeMatrixSteps.groovy` lines 219-256 - Export functionality
- **Page Object**: `TradeMatrixPage.groovy` lines 219-256 - Export methods
- **Tags**: `@frontend018`, `@exportData`, `@US3970`, `@US3970-1`, `@US4554`, `@US4554-2`, `@US4555`, `@regression01_037`

**Deliverables**:
- CSV export functionality tests
- Export data accuracy validation
- Date range export testing
- Column selection export tests

**Technical Tasks**:
- Test basic CSV export
- Validate exported data accuracy
- Check date range filtering
- Verify column selection export

**Acceptance Criteria**:
- CSV exports generate correctly
- Exported data matches display
- Date filtering works in export
- Column selection is respected

---

#### **Task 7.2: PDF Export Testing**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test PDF export functionality and report formatting.

**Legacy Reference**: `export_data.feature` lines 19-23 (PDF export)

**Deliverables**:
- PDF export functionality tests
- PDF formatting validation
- PDF content accuracy tests
- PDF generation performance tests

**Technical Tasks**:
- Test PDF export generation
- Validate PDF formatting
- Check PDF content accuracy
- Verify PDF performance

**Acceptance Criteria**:
- PDFs generate successfully
- Formatting is professional
- Content matches matrix data
- Generation time is acceptable

---

#### **Task 7.3: Export Data Validation**
**Duration**: 1 day
**Story Points**: 3

**Description**: Comprehensive validation of export data accuracy across different scenarios.

**Legacy Reference**: Multiple export validation scenarios

**Deliverables**:
- Export data accuracy tests
- Cross-format consistency tests
- Large dataset export tests
- Export error handling tests

**Technical Tasks**:
- Test export data accuracy
- Validate cross-format consistency
- Check large dataset exports
- Verify export error handling

**Acceptance Criteria**:
- Export data is 100% accurate
- Formats are consistent
- Large exports complete successfully
- Errors are handled gracefully

---

### **Phase 8: Specialized Scenarios (Week 4-5 - 3 days)**

#### **Task 8.1: Demand Deposit Transactions**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test demand deposit transaction handling and display.

**Legacy Reference**: `trade_matrix.feature` lines 162-184 (demand deposit scenarios)

**Deliverables**:
- Demand deposit display tests
- Demand deposit type validation
- Demand deposit editing tests
- Demand deposit status tests

**Technical Tasks**:
- Test demand deposit identification
- Validate demand deposit types
- Check demand deposit editing
- Verify demand deposit status

**Acceptance Criteria**:
- Demand deposits are identified
- Type indicators are correct
- Editing functionality works
- Status updates are accurate

---

#### **Task 8.2: Date & Time Zone Handling**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test proper handling of dates and time zones across different scenarios.

**Legacy Reference**: `trade_matrix.feature` lines 186-188 and export scenarios

**Deliverables**:
- Trade date validation tests
- Value date handling tests
- Time zone conversion tests
- Date offset testing

**Technical Tasks**:
- Test trade date accuracy
- Validate value date calculations
- Check time zone conversions
- Verify date offset handling

**Acceptance Criteria**:
- Trade dates are accurate
- Value dates calculate correctly
- Time zones convert properly
- Date offsets display correctly

---

#### **Task 8.3: Interactive Features & Navigation**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test interactive features including pagination, sorting, and trade ticket navigation.

**Legacy Reference**: `TradeMatrixPage.groovy` lines 67-100 (pagination and navigation)

**Deliverables**:
- Pagination functionality tests
- Sorting capability tests
- Trade ticket link tests
- Matrix refresh tests

**Technical Tasks**:
- Test pagination controls
- Validate sorting functionality
- Check trade ticket links
- Verify refresh capabilities

**Acceptance Criteria**:
- Pagination works correctly
- Sorting is accurate
- Trade ticket links function
- Refresh updates data

---

## Implementation Strategy

### **Consolidation Opportunities**
- **Parameterized Tests**: Use data-driven testing for account type variations
- **Shared Utilities**: Common validation logic across transaction types
- **Reusable Components**: Matrix interaction patterns for other matrix pages
- **Test Data Management**: Centralized test data generation and management

### **Quality Assurance**
- **Data Accuracy**: 100% validation against legacy YAML test files
- **Cross-Browser Testing**: Chrome, Firefox, Safari compatibility
- **Performance Testing**: Large dataset handling and export performance
- **Accessibility Testing**: Screen reader and keyboard navigation support

### **Risk Mitigation**
- **Incremental Delivery**: Each phase delivers working functionality
- **Regression Testing**: Continuous validation against existing tests
- **Data Validation**: Comprehensive comparison with legacy expected results
- **User Acceptance**: Business stakeholder validation of critical scenarios

## Success Metrics

### **Coverage Metrics**
- **Scenario Coverage**: 100% of positive test scenarios migrated
- **Feature Coverage**: All trade matrix features implemented
- **Data Validation**: All YAML test data files converted and validated
- **User Journey Coverage**: Complete trade matrix user workflows tested

### **Quality Metrics**
- **Test Reliability**: >99% test pass rate
- **Performance**: Export tests complete within 30 seconds
- **Maintainability**: Page object methods reused across 80% of tests
- **Documentation**: 100% of test scenarios documented

### **Business Value**
- **Risk Reduction**: Critical trade matrix functionality protected
- **Automation Coverage**: Manual testing effort reduced by 80%
- **Release Confidence**: Automated validation of trade matrix features
- **Maintenance Efficiency**: Modern test framework reduces maintenance overhead

## Timeline Summary

| Week | Phase | Duration | Story Points | Key Deliverables |
|------|-------|----------|--------------|------------------|
| 1 | Infrastructure + Views | 6 days | 16 SP | Core foundation, view management |
| 2 | Columns + Data Types | 6 days | 17 SP | Column management, transaction types |
| 3 | FICA + VNAV | 6 days | 17 SP | Specialized features, VNAV support |
| 4 | Export + Specialized | 6 days | 17 SP | Export functionality, edge cases |
| **Total** | **4 Weeks** | **24 days** | **67 SP** | **Complete trade matrix migration** |

**Note**: All tasks are scoped to 3 days or less, with most individual tasks being 1 day efforts to enable flexible resource allocation and incremental delivery.
