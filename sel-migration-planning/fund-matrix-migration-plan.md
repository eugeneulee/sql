# Fund Matrix Migration Plan - Detailed Task Breakdown

## Executive Summary

This document provides a comprehensive breakdown of all tasks required to migrate **positive testing scenarios** for Fund Matrix features from the legacy selenium3 project to the new portal-tests project. The plan focuses on business-critical functionality while excluding negative/error condition testing.

## Fund Matrix Feature Analysis

### Current State Assessment

**Legacy Implementation:**
- **Feature Files Location**: `selenium3/src/test/resources/features/frontEnd/fundMatrix/`
  - `fund_matrix.feature` - Core fund matrix scenarios and VNAV testing
  - `sales_rep_fund_matrix.feature` - Sales representative specific functionality
  - `filter_manager.feature` - Fund filtering and view customization
  - `disabled_fund.feature` - Disabled fund handling
  - `column_manager.feature` - Column management and display
  - `fund_history.feature` - Fund history functionality
  - `view_manager.feature` - View management and persistence
  - `fund_matrix_product_schedule.feature` - Product schedule testing
- **Step Definitions**: 
  - `selenium3/src/test/groovy/steps/frontEnd/fundMatrix/FundMatrixSteps.groovy` (476 lines)
  - `selenium3/src/test/groovy/steps/frontEnd/fundMatrix/FundMatrixColumnManagerSteps.groovy`
- **Page Objects**: `selenium3/src/main/groovy/pages/frontend/FundMatrixPage.groovy` (1,200+ lines)
- **Test Data Location**: `selenium3/testFiles/frontend/matrix/fund/`
  - **Main YAML Files**: 212+ validation files (e.g., `US3776-1.yaml`, `US3776-2.yaml`)
  - **Fund History Data**: `fundHistory/` subdirectory with export validation
  - **Export Data**: CSV export validation files
- **Legacy Tags**: `@2gP`, `@frontEndTestCases`, `@fundMatrix`, `@salesRep`, `@frontend`, `@columnManager`, `@nextGenDataValidation`, `@US5003`, `@US4919`, `@US0011`, `@US0031`, `@US3776`, `@US4745`, `@US8316`, `@US8314`

**New Implementation Status:**
- **Location**: `portal-tests/src/page/customer/fundMatrixPage.ts`
- **Current State**: Well-developed page object (236 lines) with good foundation
- **Test Coverage**: Basic implementation with some existing functionality
- **Components**: Fund modal, fund history popup, and data models already exist

## Core Fund Matrix Features

### 1. **Fund Display & Information Architecture**
- **Fund Name Display**: Primary fund identification with clickable links
- **Fund IDs**: Bloomberg, CUSIP, ISIN, Fund Number, JPMorgan identifiers
- **Fund Classification**: NAV Type (CNAV/VNAV/LVNAV), Class, Distribution Type
- **Fund Metadata**: Currency, Domicile, Category, SRI Designation, Date Offsets
- **Fund Information Links**: Info column, Prospectus, Fact Sheet, Holdings, History

### 2. **Financial Data & Metrics**
- **Pricing Information**: As Of date, Mil Rate, Assets, AUM Flow, EOD Price, MNAV
- **Yield Metrics**: 1-Day, 7-Day, 30-Day yields with detailed tooltips
- **Liquidity Metrics**: 1-Day and 7-Day liquidity percentages
- **Risk Metrics**: WAM (Weighted Average Maturity), WAL (Weighted Average Life), Expense Ratio
- **Rating Information**: Fitch, Moody's, S&P ratings with NAIC designation
- **Fund Hierarchy**: Fund Parent and Fund Company information

### 3. **Trading & Transaction Features**
- **Trade Actions**: Purchase (P) and Redemption (R) buttons with fund-specific availability
- **Trading Schedule**: Complex schedule display with timezone handling (NY/UK)
- **Current Holdings**: Current Shares, Current Price, Current Balance
- **Balance Information**: Pending and Available balances with real-time updates
- **Transaction Creation**: Direct integration with TXPort for trade creation

### 4. **View Management & Customization**
- **Default Views**: "All Funds" and other predefined views
- **Custom Views**: User-created views with specific configurations
- **View Persistence**: Save, load, and manage custom view configurations
- **View Sharing**: Sales rep and user-specific view accessibility
- **View Filtering**: Fund-specific and criteria-based filtering

### 5. **Column Management & Display**
- **Core Columns**: Name, Fund IDs, Financial metrics, Trading information
- **Extended Columns**: 25+ available columns with show/hide functionality
- **Column Customization**: Reorder, resize, and persist column preferences
- **Column Manager**: Comprehensive interface for column selection
- **Conditional Display**: Columns shown based on fund type and user permissions

### 6. **Filtering & Search Capabilities**
- **Fund Filtering**: Include/exclude specific funds from display
- **Currency Filtering**: Filter by currency type (USD, GBP, EUR, etc.)
- **Advanced Filters**: Multiple criteria-based filtering options
- **Filter Manager**: User interface for complex filter configurations
- **Filter Persistence**: Save and reuse filter configurations

### 7. **Export & Reporting**
- **CSV Export**: Export fund matrix data to CSV format
- **Fund History Export**: Detailed fund history with date range selection
- **Filtered Exports**: Export only visible/filtered data
- **Custom Export**: Select specific columns and data ranges
- **Export Validation**: Verify exported data accuracy

### 8. **Interactive Features & Overlays**
- **Fund Modal (Fund MO)**: Detailed fund overlay with account-specific information
- **Fund History Popup**: Historical fund data and performance
- **Contact Integration**: Direct contact links for fund information
- **Alert Dialogs**: User notifications and confirmations
- **Pagination**: Navigate through large fund datasets

### 9. **Specialized Fund Types**
- **VNAV Funds**: Variable NAV funds with specific pricing display
- **LVNAV Funds**: Low Volatility NAV funds with specialized handling
- **CNAV Funds**: Constant NAV funds with standard display
- **Disabled Funds**: Proper handling and display of disabled/inactive funds
- **Time Deposits**: Specialized display for time deposit products

### 10. **User Role & Permission Handling**
- **Sales Rep Access**: Sales representative specific views and data
- **User-Specific Views**: Personalized fund matrix configurations
- **Permission-Based Display**: Show/hide features based on user roles
- **Data Access Control**: Restrict fund visibility based on permissions

## Migration Task Breakdown

### **Phase 1: Core Infrastructure & Data Models (Week 1 - 3 days)**

#### **Task 1.1: Enhanced Data Models & Types**
**Duration**: 1 day
**Story Points**: 3

**Description**: Enhance TypeScript interfaces and data models for comprehensive fund matrix validation.

**Deliverables**:
- Enhanced FundData interface with all 25+ fields
- Fund type enums and classification types
- Validation result types and comparison utilities
- Test data factory methods

**Technical Tasks**:
- Extend FundData interface with all YAML fields
- Create FundType, NAVType, and Rating enums
- Add yield and liquidity metric types
- Create fund validation utility functions

**Acceptance Criteria**:
- All fund data fields properly typed
- Enums cover all fund classifications
- Validation utilities handle complex comparisons
- Type safety enforced throughout

---

#### **Task 1.2: Enhanced Page Object Foundation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Extend the existing FundMatrixPage.ts with comprehensive locators and methods.

**Deliverables**:
- Complete column locator definitions
- Fund action button locators
- View and filter management locators
- Loading and state management methods

**Technical Tasks**:
- Add locators for all 25+ fund matrix columns
- Implement fund action button methods (Purchase/Redemption)
- Add view selection and management methods
- Create filter manager integration methods

**Acceptance Criteria**:
- All column locators properly defined
- Fund actions work correctly
- View management is functional
- Filter integration is complete

---

#### **Task 1.3: Test Utilities & Validation Framework**
**Duration**: 1 day
**Story Points**: 3

**Description**: Build comprehensive testing utilities for fund matrix validation.

**Deliverables**:
- Fund data comparison utilities
- Financial formatting helpers
- Date and schedule parsing utilities
- YAML data conversion tools

**Technical Tasks**:
- Create fund data comparison functions
- Add financial number formatting utilities
- Build schedule parsing and validation
- Create YAML-to-TypeScript conversion tools

**Acceptance Criteria**:
- Data comparison is accurate
- Financial formatting matches legacy
- Schedule parsing handles timezones
- YAML conversion is reliable

---

### **Phase 2: Fund Display & Information Architecture (Week 1-2 - 3 days)**

#### **Task 2.1: Core Fund Information Display**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test core fund information display including names, IDs, and basic metadata.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/fundMatrix/column_manager.feature` lines 21-24
- **Scenario**: "Validate columns displayed for 'All Funds' view" (@US3776-1)
- **Test Data**: 
  - `selenium3/testFiles/frontend/matrix/fund/US3776-1.yaml`
  - `selenium3/testFiles/frontend/matrix/fund/US3776-9a.yaml`
  - `selenium3/testFiles/frontend/matrix/fund/US3776-10a.yaml`
- **Step Definition**: `FundMatrixSteps.groovy` lines 32-35 - Fund matrix view selection
- **Page Object**: `FundMatrixPage.groovy` lines 38-41 - Fund matrix loading and validation
- **Tags**: `@US3776-1`, `@frontend003`, `@US3776`, `@DE2013`, `@regression01_006`, `@groupTogether`, `@US8280`

**Deliverables**:
- Fund name display validation
- Fund ID verification (Bloomberg, CUSIP, ISIN, etc.)
- Basic metadata testing (Currency, Domicile, Category)
- Info column and link validation

**Technical Tasks**:
- Test fund name display and links
- Validate all fund identifier types
- Check metadata accuracy and formatting
- Verify info column functionality

**Acceptance Criteria**:
- Fund names display correctly
- All fund IDs are accurate
- Metadata formatting is consistent
- Info links function properly

---

#### **Task 2.2: Fund Classification & Types**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test fund classification display including NAV types, classes, and distribution types.

**Legacy Reference**: Fund classification scenarios in YAML files

**Deliverables**:
- NAV type validation (CNAV, VNAV, LVNAV)
- Fund class display testing
- Distribution type verification
- SRI designation handling

**Technical Tasks**:
- Test NAV type identification and display
- Validate fund class information
- Check distribution type accuracy
- Verify SRI designation display

**Acceptance Criteria**:
- NAV types are correctly identified
- Fund classes display accurately
- Distribution types are consistent
- SRI designations show properly

---

#### **Task 2.3: Fund Information Links & Integration**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test fund information links and integration with external resources.

**Legacy Reference**: Info column and document link scenarios

**Deliverables**:
- Prospectus link validation
- Fact sheet accessibility testing
- Holdings information verification
- History link functionality

**Technical Tasks**:
- Test prospectus link availability
- Validate fact sheet access
- Check holdings information display
- Verify history link functionality

**Acceptance Criteria**:
- Prospectus links work when available
- Fact sheets are accessible
- Holdings information is accurate
- History links function correctly

---

### **Phase 3: Financial Data & Metrics (Week 2 - 3 days)**

#### **Task 3.1: Pricing & Asset Information**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test pricing information, asset values, and date handling.

**Legacy Reference**: Financial data fields in YAML validation files

**Deliverables**:
- As Of date validation
- Mil rate accuracy testing
- Assets display verification
- AUM flow and EOD price testing

**Technical Tasks**:
- Test As Of date formatting and accuracy
- Validate mil rate calculations
- Check asset value display and formatting
- Verify AUM flow and EOD price data

**Acceptance Criteria**:
- As Of dates are accurate and formatted correctly
- Mil rates display with proper precision
- Asset values are formatted consistently
- AUM and EOD data is reliable

---

#### **Task 3.2: Yield Metrics & Tooltips**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test yield metrics display with detailed tooltip information.

**Legacy Reference**: Yield scenarios with tooltip validation

**Deliverables**:
- 1-Day yield testing with tooltips
- 7-Day yield validation
- 30-Day yield verification
- Tooltip accuracy and formatting

**Technical Tasks**:
- Test 1-day yield display and tooltip precision
- Validate 7-day yield calculations
- Check 30-day yield accuracy
- Verify tooltip formatting and precision

**Acceptance Criteria**:
- Yield values are accurate
- Tooltips show precise calculations
- Formatting is consistent across yield types
- Tooltip timing and display work correctly

---

#### **Task 3.3: Risk Metrics & Ratings**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test risk metrics (WAM, WAL, Expense) and rating information.

**Legacy Reference**: Risk metric scenarios in fund YAML files

**Deliverables**:
- WAM (Weighted Average Maturity) testing
- WAL (Weighted Average Life) validation
- Expense ratio verification
- Rating information (Fitch, Moody's, S&P) testing

**Technical Tasks**:
- Test WAM calculations and display
- Validate WAL accuracy
- Check expense ratio formatting
- Verify rating display and accuracy

**Acceptance Criteria**:
- WAM values are calculated correctly
- WAL displays accurately
- Expense ratios are formatted properly
- Ratings show correctly when available

---

### **Phase 4: Trading & Transaction Features (Week 2-3 - 3 days)**

#### **Task 4.1: Trade Actions & Buttons**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test purchase and redemption button functionality and availability.

**Legacy Reference**: Trade action scenarios and TXPort integration

**Deliverables**:
- Purchase button availability testing
- Redemption button functionality
- Fund-specific action validation
- TXPort integration verification

**Technical Tasks**:
- Test purchase button display and functionality
- Validate redemption button availability
- Check fund-specific trading restrictions
- Verify TXPort integration and navigation

**Acceptance Criteria**:
- Purchase buttons work when available
- Redemption buttons function correctly
- Trading restrictions are enforced
- TXPort integration is seamless

---

#### **Task 4.2: Trading Schedule Display**
**Duration**: 1 day
**Story Points**: 5

**Description**: Test complex trading schedule display with timezone handling.

**Legacy Reference**: Schedule display scenarios with NY/UK timezone handling

**Deliverables**:
- Schedule formatting validation
- Timezone conversion testing
- Purchase/Redemption schedule verification
- Schedule color coding and strike-through testing

**Technical Tasks**:
- Test schedule display formatting
- Validate timezone conversions (NY/UK)
- Check purchase and redemption schedules
- Verify visual schedule indicators (colors, strikethrough)

**Acceptance Criteria**:
- Schedules display in correct format
- Timezone conversions are accurate
- Purchase/redemption schedules are clear
- Visual indicators work correctly

---

#### **Task 4.3: Current Holdings & Balances**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test current holdings display and balance information.

**Legacy Reference**: Balance scenarios in fund YAML files

**Deliverables**:
- Current shares display testing
- Current price validation
- Current balance verification
- Pending and available balance testing

**Technical Tasks**:
- Test current shares accuracy
- Validate current price display
- Check current balance calculations
- Verify pending and available balances

**Acceptance Criteria**:
- Current shares are accurate
- Current prices display correctly
- Balance calculations are correct
- Pending/available balances update properly

---

### **Phase 5: View Management & Customization (Week 3 - 3 days)**

#### **Task 5.1: Default Views & Navigation**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test default view functionality and view navigation.

**Legacy Reference**: View selection scenarios in filter_manager.feature

**Deliverables**:
- "All Funds" view testing
- Default view loading validation
- View switching functionality
- View state persistence testing

**Technical Tasks**:
- Test "All Funds" view display
- Validate default view loading
- Check view switching mechanics
- Verify view state persistence

**Acceptance Criteria**:
- Default views load correctly
- View switching works smoothly
- View states persist properly
- Navigation is intuitive

---

#### **Task 5.2: Custom View Creation & Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test custom view creation, saving, and management.

**Legacy Reference**: Custom view scenarios in view_manager.feature

**Deliverables**:
- Custom view creation testing
- View saving functionality
- View naming and persistence
- View deletion and modification

**Technical Tasks**:
- Test custom view creation workflow
- Validate view saving mechanisms
- Check view naming and persistence
- Verify view deletion and modification

**Acceptance Criteria**:
- Custom views can be created
- Views save and persist correctly
- View naming works properly
- View management is complete

---

#### **Task 5.3: Sales Rep & User-Specific Views**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test sales representative access and user-specific view functionality.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/fundMatrix/sales_rep_fund_matrix.feature` lines 7-22
- **Scenario**: "Sales Rep user can see a new fund that has been added to a new fund profile" (@US4919-60)
- **Test Data**: Dynamic fund creation and profile management scenarios
- **Step Definition**: `FundMatrixSteps.groovy` lines 41-45 - Fund matrix loading and result verification
- **Page Object**: `FundMatrixPage.groovy` lines 111-118 - `verifyNumberOfResults()` method
- **Tags**: `@frontendNA`, `@US4919`, `@US4919-60`, `@regression03_023`, `@salesRep`

**Deliverables**:
- Sales rep view access testing
- User-specific view validation
- Permission-based view display
- View sharing and accessibility

**Technical Tasks**:
- Test sales rep login and view access
- Validate user-specific view functionality
- Check permission-based view restrictions
- Verify view sharing capabilities

**Acceptance Criteria**:
- Sales reps can access appropriate views
- User-specific views work correctly
- Permissions are properly enforced
- View sharing functions as expected

---

### **Phase 6: Column Management & Display (Week 3-4 - 3 days)**

#### **Task 6.1: Core Column Display**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test core column display and basic column management.

**Legacy Reference**: column_manager.feature scenarios

**Deliverables**:
- Core column display validation
- Column header testing
- Basic column visibility testing
- Column data accuracy verification

**Technical Tasks**:
- Test core column display (Name, Currency, etc.)
- Validate column headers and formatting
- Check basic column visibility controls
- Verify column data accuracy

**Acceptance Criteria**:
- Core columns display correctly
- Column headers are accurate
- Visibility controls work
- Column data is reliable

---

#### **Task 6.2: Extended Column Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test extended column functionality and column manager interface.

**Legacy Reference**: Extended column scenarios in column_manager.feature

**Deliverables**:
- Extended column display testing
- Column manager interface validation
- Column addition/removal functionality
- Column ordering and persistence

**Technical Tasks**:
- Test extended column display (25+ columns)
- Validate column manager interface
- Check column addition and removal
- Verify column ordering and persistence

**Acceptance Criteria**:
- Extended columns display when enabled
- Column manager interface is functional
- Column changes persist correctly
- Column ordering works properly

---

#### **Task 6.3: Column Customization & Persistence**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test column customization features and cross-session persistence.

**Legacy Reference**: Column persistence scenarios

**Deliverables**:
- Column customization testing
- Cross-session persistence validation
- Column width and order testing
- User-specific column preferences

**Technical Tasks**:
- Test column customization features
- Validate cross-session persistence
- Check column width and ordering
- Verify user-specific preferences

**Acceptance Criteria**:
- Column customizations persist
- Cross-session behavior works
- Column widths and order are maintained
- User preferences are respected

---

### **Phase 7: Filtering & Search Capabilities (Week 4 - 3 days)**

#### **Task 7.1: Basic Fund Filtering**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test basic fund filtering functionality.

**Legacy Reference**: filter_manager.feature fund filtering scenarios

**Deliverables**:
- Fund inclusion/exclusion testing
- Filter application validation
- Filter persistence testing
- Filter manager interface testing

**Technical Tasks**:
- Test fund inclusion and exclusion
- Validate filter application mechanics
- Check filter persistence across sessions
- Verify filter manager interface

**Acceptance Criteria**:
- Fund filtering works correctly
- Filters apply and persist properly
- Filter interface is functional
- Filter results are accurate

---

#### **Task 7.2: Currency & Advanced Filtering**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test currency filtering and advanced filter capabilities.

**Legacy Reference**: Currency filtering scenarios in filter_manager.feature

**Deliverables**:
- Currency filter testing
- Multi-currency validation
- Advanced filter combinations
- Filter manager advanced features

**Technical Tasks**:
- Test currency-based filtering
- Validate multi-currency scenarios
- Check advanced filter combinations
- Verify filter manager advanced features

**Acceptance Criteria**:
- Currency filtering is accurate
- Multi-currency scenarios work
- Advanced filters combine correctly
- Filter manager handles complexity

---

#### **Task 7.3: Filter Persistence & Management**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test filter persistence and comprehensive filter management.

**Legacy Reference**: Filter persistence and management scenarios

**Deliverables**:
- Filter persistence testing
- Filter management interface validation
- Filter combination testing
- Filter reset and clear functionality

**Technical Tasks**:
- Test filter persistence across sessions
- Validate filter management interface
- Check complex filter combinations
- Verify filter reset and clear functions

**Acceptance Criteria**:
- Filters persist correctly
- Filter management is comprehensive
- Complex combinations work
- Reset/clear functions properly

---

### **Phase 8: Export & Interactive Features (Week 4-5 - 3 days)**

#### **Task 8.1: CSV Export Functionality**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test CSV export functionality with various configurations.

**Legacy Reference**: Export scenarios and CSV validation files

**Deliverables**:
- Basic CSV export testing
- Filtered export validation
- Export data accuracy verification
- Export format consistency testing

**Technical Tasks**:
- Test basic CSV export functionality
- Validate filtered data exports
- Check export data accuracy against display
- Verify CSV format consistency

**Acceptance Criteria**:
- CSV exports generate correctly
- Filtered exports work properly
- Export data matches display data
- CSV format is consistent

---

#### **Task 8.2: Fund History & Specialized Exports**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test fund history export and specialized export functionality.

**Legacy Reference**: fund_history.feature and history export scenarios

**Deliverables**:
- Fund history export testing
- Date range export validation
- Historical data accuracy verification
- Export performance testing

**Technical Tasks**:
- Test fund history export functionality
- Validate date range export capabilities
- Check historical data accuracy
- Verify export performance with large datasets

**Acceptance Criteria**:
- Fund history exports work correctly
- Date range filtering is accurate
- Historical data is reliable
- Export performance is acceptable

---

#### **Task 8.3: Interactive Features & Overlays**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test interactive features including fund modal and overlays.

**Legacy Reference**: Fund MO scenarios and interactive feature tests

**Deliverables**:
- Fund modal (Fund MO) testing
- Fund history popup validation
- Contact integration testing
- Alert dialog functionality

**Technical Tasks**:
- Test fund modal display and functionality
- Validate fund history popup features
- Check contact integration links
- Verify alert dialog behavior

**Acceptance Criteria**:
- Fund modals display correctly
- History popups function properly
- Contact links work as expected
- Alert dialogs behave correctly

---

### **Phase 9: Specialized Fund Types & Edge Cases (Week 5 - 3 days)**

#### **Task 9.1: VNAV & LVNAV Fund Handling**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test Variable NAV and Low Volatility NAV fund specific functionality.

**Legacy Reference**: VNAV/LVNAV specific scenarios in YAML files

**Deliverables**:
- VNAV fund display testing
- LVNAV fund validation
- NAV-specific pricing display
- Variable pricing accuracy testing

**Technical Tasks**:
- Test VNAV fund identification and display
- Validate LVNAV fund handling
- Check NAV-specific pricing information
- Verify variable pricing accuracy

**Acceptance Criteria**:
- VNAV funds are properly identified
- LVNAV funds display correctly
- NAV-specific pricing is accurate
- Variable pricing updates properly

---

#### **Task 9.2: Disabled Funds & Special States**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test disabled fund handling and special fund states.

**Legacy Reference**: disabled_fund.feature scenarios

**Deliverables**:
- Disabled fund display testing
- Special state handling validation
- Fund status indicator testing
- Restricted access verification

**Technical Tasks**:
- Test disabled fund identification
- Validate special state handling
- Check fund status indicators
- Verify restricted access controls

**Acceptance Criteria**:
- Disabled funds are clearly identified
- Special states are handled properly
- Status indicators are accurate
- Access restrictions work correctly

---

#### **Task 9.3: Product Schedule & Time Deposits**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test product schedule functionality and time deposit handling.

**Legacy Reference**: fund_matrix_product_schedule.feature scenarios

**Deliverables**:
- Product schedule display testing
- Time deposit specific validation
- Schedule calculation verification
- Special product type handling

**Technical Tasks**:
- Test product schedule display and calculations
- Validate time deposit specific features
- Check schedule accuracy and formatting
- Verify special product type handling

**Acceptance Criteria**:
- Product schedules display correctly
- Time deposits are handled properly
- Schedule calculations are accurate
- Special product types work correctly

---

## Implementation Strategy

### **Consolidation Opportunities**
- **Parameterized Tests**: Use data-driven testing for fund type variations
- **Shared Validation Logic**: Common fund data validation across test scenarios
- **Reusable Components**: Matrix interaction patterns shared with other matrix pages
- **YAML Conversion**: Automated conversion of legacy YAML files to TypeScript test data

### **Quality Assurance**
- **Data Accuracy**: 100% validation against 212+ legacy YAML test files
- **Cross-Browser Testing**: Chrome, Firefox, Safari compatibility across all features
- **Performance Testing**: Large dataset handling and export performance validation
- **Accessibility Testing**: Screen reader and keyboard navigation support

### **Risk Mitigation**
- **Incremental Delivery**: Each phase delivers working, testable functionality
- **Continuous Regression**: Ongoing validation against existing legacy tests
- **Comprehensive Data Validation**: Detailed comparison with legacy expected results
- **Business Stakeholder Validation**: Regular review of critical fund matrix features

## Success Metrics

### **Coverage Metrics**
- **Scenario Coverage**: 100% of positive test scenarios migrated (50+ scenarios)
- **Feature Coverage**: All fund matrix features implemented and tested
- **Data Validation**: All 212+ YAML test data files converted and validated
- **User Journey Coverage**: Complete fund matrix workflows tested

### **Quality Metrics**
- **Test Reliability**: >99% test pass rate across all scenarios
- **Performance**: Export tests complete within 60 seconds for large datasets
- **Maintainability**: Page object methods reused across 85% of tests
- **Documentation**: 100% of test scenarios documented with clear acceptance criteria

### **Business Value**
- **Risk Reduction**: Critical fund matrix functionality protected by automation
- **Manual Testing Reduction**: 85% reduction in manual testing effort
- **Release Confidence**: Automated validation of all fund matrix features
- **Maintenance Efficiency**: Modern test framework reduces long-term maintenance overhead

## Timeline Summary

| Week | Phase | Duration | Story Points | Key Deliverables |
|------|-------|----------|--------------|------------------|
| 1 | Infrastructure + Fund Display | 6 days | 17 SP | Core foundation, fund information display |
| 2 | Financial Data + Trading | 6 days | 18 SP | Metrics, yields, trading functionality |
| 3 | Views + Columns + Filtering | 9 days | 21 SP | View management, column control, filtering |
| 4 | Export + Interactive Features | 6 days | 18 SP | Export functionality, overlays, interactions |
| 5 | Specialized Types + Edge Cases | 3 days | 10 SP | VNAV/LVNAV, disabled funds, special cases |
| **Total** | **5 Weeks** | **30 days** | **84 SP** | **Complete fund matrix migration** |

**Note**: All tasks are scoped to 3 days or less, with most individual tasks being 1 day efforts to enable flexible resource allocation and incremental delivery. The fund matrix migration is more complex than trade matrix due to the extensive financial data validation and specialized fund type handling required.
