# Account Matrix Test Migration Plan

## Executive Summary

This document provides a detailed breakdown of all tasks required to migrate **positive** (not negative/error condition testing) account matrix functionality test scenarios from the legacy `selenium3` project to the new `portal-tests` project. The migration covers comprehensive account matrix functionality including data validation, column management, filter management, view management, sub-grids, account MO (Management Overview), reporting, and various account types (Direct, Clearing, Custody, FICA, Demand Deposits, Time Deposits, External Accounts).

## Account Matrix Feature Analysis

### Current State Assessment

**Legacy Implementation:**
- **Feature Files Location**: `selenium3/src/test/resources/features/frontEnd/accountMatrix/`
  - **Primary Features**: 22 feature files covering comprehensive account matrix functionality
    - `account_matrix.feature` (232 lines) - Core account matrix testing and view validation
    - `account_matrix_validation.feature` (155+ lines) - External accounts and T+ validation
    - `column_manager.feature` (543 lines) - Column management and customization
    - `filter_manager.feature` (212 lines) - Account filtering and entity management
    - `view_manager.feature` (288 lines) - View creation, editing, deletion, and management
    - `sub_grids.feature` (203 lines) - Account sub-grid expansion and validation
    - `account_mo.feature` (91 lines) - Account Management Overview functionality
    - `dividend_accrual_report*.feature` (5 files) - Dividend and rebate reporting
    - `fund_company_report*.feature` (2 files) - Fund company reporting
    - `gain_loss_report*.feature` (2 files) - Gain/loss reporting
    - `transparency_plus.feature` - T+ transparency integration
    - `fica_*.feature` (2 files) - FICA account functionality
    - `disabled_funds.feature` - Disabled fund handling
    - `whitelabel_report_requests.feature` - White label reporting
- **Step Definitions**: 
  - **Account Matrix Steps**: `AccountMatrixSteps.groovy` (1,909 lines) - Primary step definitions
  - **Account MO Steps**: `AccountMoSteps.groovy` (85 lines) - Account Management Overview steps
- **Page Objects**: 
  - **Account Matrix Page**: `AccountMatrixPage.groovy` (835+ lines) - Primary page object
  - **Account MO Page**: `AccountMoPage.groovy` (75 lines) - Account Management Overview page
  - **Account Filter Manager Page**: `AccountFilterManagerPage.groovy` (24 lines) - Filter management
- **Test Data Location**: `selenium3/testFiles/frontend/matrix/account/`
  - **Matrix Data**: 100+ YAML files for account matrix validation
  - **Account MO Data**: `accountMo/` subdirectory with 28 YAML files
  - **Account History Report**: `accountHistoryReport/` with 28 files (20 YAML, 8 CSV)
  - **Sub-grids Data**: `subGrids/` with 47 YAML files for sub-grid validation
  - **FICA Positions**: `ficaPosition/` with Excel and CSV files
- **Legacy Tags**: `@2gP`, `@frontend`, `@accountMatrix`, `@columnManager`, `@filterManager`, `@viewManager`, `@accountMatrixSubGrids`, `@nextGenDataValidation`, `@externalAccounts`, `@tplus`, `@salesRep`, `@regression*`, `@US*`, `@DE*`, `@TG*`

**New Implementation Status:**
- **Location**: Basic account matrix implementation in `portal-tests`
- **Current State**: Limited functionality with basic data retrieval
- **Account Components**: 
  - `portal-tests/src/test/customer/accountMatrix.spec.ts` (46 lines) - Basic account matrix tests (skipped)
  - `portal-tests/src/fixture/customer/accountMatrixFixture.ts` (18 lines) - Account matrix test fixture
  - `portal-tests/src/page/customer/accountMatrixPage.ts` (228 lines) - Basic page object implementation
- **Integration**: Basic integration with navigation and data retrieval
- **Missing Components**: No column management, filter management, view management, sub-grids, account MO, or comprehensive reporting

**Complexity Assessment**: **EXTREMELY HIGH** 
- **Reason**: Comprehensive matrix functionality with complex data validation, multiple management interfaces (column, filter, view), sub-grid expansion, account MO integration, extensive reporting capabilities, multi-currency support, and various account type handling across 22+ feature files with 2,000+ lines of step definitions.

---

## Migration Strategy & Scope

### **Scope Definition**
**Included**: All positive test scenarios for:
- Core account matrix data display and validation
- Column manager functionality (selection, customization, currency columns)
- Filter manager functionality (entity/account filtering, sorting)
- View manager functionality (create, edit, delete, save views)
- Sub-grid expansion and validation for various account types
- Account MO (Management Overview) functionality
- Portfolio reporting (dividend accrual, fund company, gain/loss reports)
- Multi-currency support and display
- Various account types (Direct, Clearing, Custody, FICA, Demand Deposits, Time Deposits)
- External account handling and T+ integration
- Sales rep functionality and rights management
- Account navigation and interaction (purchase, redemption, trade ledger access)

**Excluded**: 
- Negative test scenarios (invalid data, system errors)
- Complex error handling and validation failures
- Performance testing scenarios
- Admin-only functionality not accessible to customers
- Complex multi-threaded scenarios
- Database corruption and system failure scenarios

### **Migration Phases Overview**
1. **Phase 1**: Core Matrix Infrastructure & Data Models (Week 1-2 - 6 days)
2. **Phase 2**: Column Manager Implementation (Week 3 - 4 days)
3. **Phase 3**: Filter Manager Implementation (Week 4 - 4 days)
4. **Phase 4**: View Manager Implementation (Week 5 - 4 days)
5. **Phase 5**: Sub-grids & Account Expansion (Week 6 - 4 days)
6. **Phase 6**: Account MO Integration (Week 7 - 3 days)
7. **Phase 7**: Multi-Currency & Account Types (Week 8-9 - 6 days)
8. **Phase 8**: Reporting & Portfolio Features (Week 10-11 - 6 days)
9. **Phase 9**: External Accounts & T+ Integration (Week 12 - 4 days)
10. **Phase 10**: Navigation & Transaction Integration (Week 13 - 3 days)

**Total Estimated Duration**: 13 weeks (44 tasks)
**Total Story Points**: 198 points

---

## Detailed Migration Tasks

### **Phase 1: Core Matrix Infrastructure & Data Models (Week 1-2 - 6 days)**

#### **Task 1.1: Account Matrix Data Models & State Management**
**Duration**: 2 days
**Story Points**: 8

**Description**: Implement comprehensive data models for account matrix including account types, entities, currencies, and matrix state management.

**Legacy References**:
- **Core Data**: Account Matrix data structures from `AccountMatrixSteps.groovy` lines 1-50
- **Account Types**: Direct, Clearing, Custody, FICA, Demand Deposits, Time Deposits
- **Entity Management**: Entity-account relationships and hierarchy
- **Currency Support**: Multi-currency display (USD, EUR, GBP, JPY, AUD, CAD, SGD, NOK, HKD, SEK, CHF, NZD, DKK)
- **Data Validation**: YAML-based validation from `selenium3/testFiles/frontend/matrix/account/`

**Deliverables**:
- Account matrix data models and TypeScript interfaces
- Account type enumerations and classifications
- Entity-account relationship models
- Multi-currency support structures
- Matrix state management system

---

#### **Task 1.2: Account Matrix Core Display & Navigation**
**Duration**: 2 days
**Story Points**: 7

**Description**: Implement core account matrix display functionality with proper data loading and navigation.

**Legacy References**:
- **Feature File**: `account_matrix.feature` lines 6-16 (@US2864-1, @US3891-1)
- **Core Scenarios**: "Verify Default Account Matrix View" and result count validation
- **View Selection**: `Given the user selects the Account Matrix View: "All Accounts"` (line 9, 15, 21, etc.)
- **Result Validation**: `Then "9 Result(s)" display on the Account Matrix page` (line 16)
- **Default Columns**: `Then all default Account Matrix columns are displayed` (line 10)

**Deliverables**:
- Core account matrix display component
- View selection functionality
- Result count and pagination
- Default column display
- Data loading and state management

---

#### **Task 1.3: Account Matrix Data Validation Framework**
**Duration**: 2 days
**Story Points**: 6

**Description**: Implement comprehensive data validation framework using YAML-based expected data.

**Legacy References**:
- **Validation Pattern**: `Then the "All Accounts" Account Matrix is accurate for user "Matrix01"` (throughout features)
- **Test Data Files**: 100+ YAML files in `selenium3/testFiles/frontend/matrix/account/`
- **Example Files**: `AllAccountsMatrix01.yaml`, `AllAccountsAllColumnsTestMatrix01.yaml`
- **Validation Logic**: `AccountMatrixSteps.groovy` lines 100-500 (validation methods)

**Deliverables**:
- YAML-based validation framework
- Account matrix data comparison utilities
- Expected vs actual data validation
- Validation result reporting
- Test data integration system

---

### **Phase 2: Column Manager Implementation (Week 3 - 4 days)**

#### **Task 2.1: Column Manager UI & Basic Functionality**
**Duration**: 1 day
**Story Points**: 6

**Description**: Implement column manager interface with column selection and deselection capabilities.

**Legacy References**:
- **Feature File**: `column_manager.feature` lines 7-44 (@US3779-1, @US3779-2)
- **Opening Manager**: `And the user opens the Account Matrix column manager` (line 28, 52, etc.)
- **Column Selection**: `Then the user selects the following columns:` (lines 29-43, 97-100, etc.)
- **Apply Changes**: `Then the user applies the column manager changes` (line 43, 87, etc.)
- **Cancel Functionality**: `Then the user presses the Cancel button in Column Manager` (line 135, 158)

**Deliverables**:
- Column manager modal/popup interface
- Column selection/deselection functionality
- Apply and cancel button handling
- Column state management
- UI interaction patterns

---

#### **Task 2.2: Currency Column Management**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement currency-specific column management with support for multiple currencies.

**Legacy References**:
- **Currency Columns**: Lines 30-42 in `column_manager.feature`
  - CUR AUD, CUR CAD, CUR EUR, CUR GBP, CUR JPY, CUR SGD, CUR USD, CUR NOK, CUR HKD, CUR SEK, CUR CHF, CUR NZD, CUR DKK
- **Currency Scenarios**: @US3779-6, @US3779-7, @US3779-8 (lines 93-128)
- **All Currencies**: Lines 321-335 for comprehensive currency selection
- **Show All Currencies**: Column manager checkbox functionality

**Deliverables**:
- Currency column selection interface
- Multi-currency column support
- Currency-specific validation
- Show all currencies functionality
- Currency column state persistence

---

#### **Task 2.3: Column Manager Validation & Persistence**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement column manager validation, view saving, and persistence across sessions.

**Legacy References**:
- **View Saving**: Lines 207-211, 222-226 - saving views with column changes
- **Persistence**: Lines 244-247 - validation after logout/login
- **Column Validation**: Lines 344-348 - Column Manager display validation
- **Modified View**: Lines 232-243 - modified view text display
- **Rights Management**: Lines 351-366 - different user rights (matrix02, matrix03, matrix04)

**Deliverables**:
- Column configuration persistence
- View saving with column changes
- Session persistence validation
- Column manager validation display
- User rights-based column access

---

#### **Task 2.4: Advanced Column Operations & Sorting**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced column operations including sorting, minimum/maximum columns, and complex configurations.

**Legacy References**:
- **Sorting**: Lines 114-115, 127-128 - column sorting by EUR, GBP
- **Minimum Columns**: Lines 59-72 - minimum column configuration
- **Maximum Columns**: Lines 316-341 - all columns selection
- **Column Combinations**: Lines 162-175 - complex column combinations with sorting
- **Reverse Sorting**: Lines 178-185 - reverse sort order validation

**Deliverables**:
- Column sorting functionality
- Minimum/maximum column configurations
- Complex column combination support
- Reverse sorting capabilities
- Advanced column operation validation

---

### **Phase 3: Filter Manager Implementation (Week 4 - 4 days)**

#### **Task 3.1: Filter Manager UI & Entity Filtering**
**Duration**: 1 day
**Story Points**: 6

**Description**: Implement filter manager interface with entity and account filtering capabilities.

**Legacy References**:
- **Feature File**: `filter_manager.feature` lines 6-28 (@US3891-2, @US3849-1)
- **Opening Manager**: `Then the user opens the Filter Manager` (line 10, 21, 35, etc.)
- **Account Deselection**: `Then the user deselects account "1"` (line 11, 22, 36, etc.)
- **Apply/Cancel**: `Then the user presses the Apply button in the Filter Manager` (line 14, 23, 39)
- **Result Validation**: `Then "6 Result(s)" display on the Account Matrix page` (line 15)

**Deliverables**:
- Filter manager modal/popup interface
- Entity and account filtering UI
- Apply and cancel functionality
- Filter state management
- Result count updates after filtering

---

#### **Task 3.2: Filter Manager Sorting & Display**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement filter manager sorting capabilities and detailed row display validation.

**Legacy References**:
- **Row Display**: Lines 55-67 - specific row validation with Entity, Account ID, Nickname
- **Sorting Options**: Lines 97-143 - sorting by Entity, Account ID, Nickname
- **Display Validation**: `Then the Filter Manager row "1" displays: "Matrix Entity 1", "752-00812", "Account1"` (line 59)
- **Reverse Sorting**: Lines 166-212 - reverse sorting validation
- **Filter Manager Display**: Lines 48-52 - Filter Manager UI validation

**Deliverables**:
- Filter manager sorting functionality
- Row data display validation
- Entity, Account ID, Nickname sorting
- Reverse sorting capabilities
- Filter manager UI validation

---

#### **Task 3.3: Filter Persistence & View Integration**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement filter persistence, view saving with filters, and cancel functionality.

**Legacy References**:
- **View Saving**: Lines 146-163 - saving views with filter changes
- **Filter Persistence**: Lines 154-162 - saved filter view validation
- **Cancel Functionality**: Lines 70-77, 80-94 - cancel button behavior
- **Filter Integration**: Filter changes integrated with view management
- **State Persistence**: Maintaining filter state across operations

**Deliverables**:
- Filter configuration persistence
- View saving with filter changes
- Cancel operation handling
- Filter-view integration
- State management across operations

---

#### **Task 3.4: Advanced Filter Operations**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced filter operations including multiple entity selection/deselection and complex filter combinations.

**Legacy References**:
- **Multiple Selection**: Lines 30-45 - multiple account deselection and reselection
- **Complex Combinations**: Lines 41-44 - adding back entities after removal
- **Portfolio Integration**: Filter impact on portfolio views (from column_manager.feature lines 413-468)
- **Dynamic Filtering**: Real-time filter application and validation

**Deliverables**:
- Multiple entity selection/deselection
- Complex filter combinations
- Portfolio view filter integration
- Dynamic filter application
- Advanced filter validation

---

### **Phase 4: View Manager Implementation (Week 5 - 4 days)**

#### **Task 4.1: View Manager UI & Basic Operations**
**Duration**: 1 day
**Story Points**: 6

**Description**: Implement view manager interface with create, edit, delete, and validation capabilities.

**Legacy References**:
- **Feature File**: `view_manager.feature` lines 6-59 (@US3780-1 through @US3780-6)
- **View Creation**: Lines 25-26, 36-37 - creating views with unique names
- **View Deletion**: Lines 49-59 - deleting views in View Manager
- **Error Handling**: Lines 7-11, 14-19, 22-30 - preset view errors, missing names, duplicate names
- **View Manager Display**: Lines 249-253 - View Manager UI validation

**Deliverables**:
- View manager modal interface
- View creation, editing, deletion functionality
- Error handling and validation
- View name validation (unique, length, characters)
- View manager UI display

---

#### **Task 4.2: View Name Management & Character Validation**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement comprehensive view name management with character validation and special character support.

**Legacy References**:
- **Character Limits**: Lines 33-39 (minimum "1"), 41-46 (maximum "Maximum CharactersMaxView")
- **Special Characters**: Lines 174-180, 183-195 - special characters support
- **Numbers Support**: Lines 198-219 - numeric characters in view names
- **Name Editing**: Lines 62-73, 87-95 - editing existing view names
- **Validation Messages**: Lines 256-263, 266-275 - error messages for invalid names

**Deliverables**:
- View name character validation
- Special character and number support
- Name length validation (min/max)
- View name editing functionality
- Comprehensive error messaging

---

#### **Task 4.3: View Persistence & Session Management**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement view persistence across sessions and complex view management operations.

**Legacy References**:
- **Session Persistence**: Lines 229-247 - view persistence after logout/login
- **Multiple Views**: Lines 112-157 - creating and deleting multiple views (View 1-10)
- **View State**: Lines 76-84 - current view handling after deletion
- **Complex Operations**: Lines 268-285 - duplicate view handling and validation
- **Cancel Operations**: Lines 222-233, 236-246 - cancel button behavior

**Deliverables**:
- View session persistence
- Multiple view management
- Current view state handling
- Complex view operations
- Cancel operation handling

---

#### **Task 4.4: View Manager Integration & Advanced Features**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced view manager features and integration with column/filter managers.

**Legacy References**:
- **Manager Integration**: Views saving column and filter configurations
- **Preset View Protection**: Lines 278-285 - protecting preset views from overwrite
- **View Selection**: Automatic view selection after creation/editing
- **State Synchronization**: View state sync with matrix display
- **Advanced Validation**: Complex view validation scenarios

**Deliverables**:
- Column/filter manager integration
- Preset view protection
- Automatic view selection
- State synchronization
- Advanced validation features

---

### **Phase 5: Sub-grids & Account Expansion (Week 6 - 4 days)**

#### **Task 5.1: Sub-grid Expansion & Basic Display**
**Duration**: 1 day
**Story Points**: 6

**Description**: Implement account sub-grid expansion functionality with basic fund display.

**Legacy References**:
- **Feature File**: `sub_grids.feature` lines 8-33 (@US3870-1, @US3870-2, @US3870-3)
- **Expansion Logic**: `Then the user expands the sub-grid for Account ID "6111039250"` (line 19, 28, etc.)
- **Validation**: `Then the Account Matrix sub-grid for "6111039250" is validated for scenario: "US3870-2"` (line 20)
- **Non-expandable**: `Then the user cannot expand sub-grid for account "752-50000"` (line 12, 86)
- **Test Data**: `selenium3/testFiles/frontend/matrix/account/subGrids/` with 47 YAML files

**Deliverables**:
- Sub-grid expansion functionality
- Fund data display within sub-grids
- Expandable/non-expandable logic
- Sub-grid validation framework
- YAML-based sub-grid data validation

---

#### **Task 5.2: Sub-grid Column Management & Sorting**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement sub-grid column management and sorting capabilities.

**Legacy References**:
- **Column Integration**: Lines 34-53 - minimum columns with sub-grids
- **All Columns**: Lines 55-81 - all columns display in sub-grids
- **Sorting**: Lines 16-20, 136-141 - default sort order by Current Balance
- **Headers**: Lines 107-117 - sub-grid header validation
- **Large Data**: Lines 119-134 - handling accounts with 160 funds (@DE1488-1)

**Deliverables**:
- Sub-grid column management
- Column integration with main matrix
- Sub-grid sorting functionality
- Header display validation
- Large dataset handling

---

#### **Task 5.3: Sub-grid Transaction Capabilities**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement transaction capabilities (purchase/redemption) within sub-grids.

**Legacy References**:
- **Purchase Transactions**: Lines 89-96 - purchase from sub-grid
- **Redemption Transactions**: Lines 98-105 - redemption from sub-grid
- **Transaction Flow**: Sub-grid → TXPort → Transaction completion
- **Rights Management**: Lines 143-148 - view-only rights (no purchase/redemption buttons)
- **Account Types**: Different transaction capabilities by account type

**Deliverables**:
- Sub-grid purchase functionality
- Sub-grid redemption functionality
- Transaction flow integration
- Rights-based button display
- Account type-specific transaction support

---

#### **Task 5.4: Advanced Sub-grid Features & Account Types**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced sub-grid features for various account types and special scenarios.

**Legacy References**:
- **Account Types**: Lines 150-172 - Sales Rep user sub-grids for CLEARING, CUSTODY, Time Deposit
- **Tradeweb Integration**: Lines 174-196 - Tradeweb button access control
- **External Accounts**: Integration with external account handling
- **360T Deposits**: Lines 198-202 - 360T deposit account handling
- **Special Scenarios**: Various account-specific sub-grid behaviors

**Deliverables**:
- Multi-account type sub-grid support
- Tradeweb integration and access control
- External account sub-grid handling
- Special account type support
- Advanced sub-grid validation

---

### **Phase 6: Account MO Integration (Week 7 - 3 days)**

#### **Task 6.1: Account MO Basic Functionality**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement Account Management Overview (MO) basic functionality and navigation.

**Legacy References**:
- **Feature File**: `account_mo.feature` lines 6-32 (@US3891-9, @US3891-10, @US3891-11, @US3891-12)
- **Opening MO**: `When the user opens the Account MO for Account ID "55003322"` (line 10, 24)
- **Nickname Access**: `When the user presses the Nickname link for "Account 3" to open the Account MO` (line 16, 31)
- **Validation**: `Then the Account MO is accurate for scenario: "US3891-9"` (line 11, 17, 25, 32)
- **Test Data**: `selenium3/testFiles/frontend/matrix/account/accountMo/` with 28 YAML files

**Deliverables**:
- Account MO popup/modal interface
- Account ID and Nickname navigation
- MO data display and validation
- YAML-based MO validation
- MO opening and closing functionality

---

#### **Task 6.2: Account MO Data Validation & Scenarios**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement comprehensive Account MO data validation for various scenarios.

**Legacy References**:
- **Validation Framework**: `AccountMoSteps.groovy` lines 45-85 - MO validation logic
- **Test Scenarios**: US3891-9, US3891-10, US3891-11, US3891-12, DE2013-2, US9270-4, US9270-5, US9270-6, TG123-1
- **Account Types**: Direct, Custody, Clearing account MO validation
- **Time-based**: Lines 19-32 - early morning failure scenarios (@earlyMorningFailure)
- **Rights Management**: Lines 53-70 - user rights impact on MO display

**Deliverables**:
- Comprehensive MO validation framework
- Multi-scenario validation support
- Account type-specific MO validation
- Time-based scenario handling
- Rights-based MO display

---

#### **Task 6.3: Account MO Advanced Features**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced Account MO features including cutoff schedules and special account handling.

**Legacy References**:
- **Cutoff Schedules**: Lines 34-38 - Autoverify channel schedule with non-MST cutoff (@DE2013-2)
- **Early Cutoff**: Lines 72-84 - early cutoff per channel validation (@TG123-1)
- **Column Integration**: Lines 40-51 - Column button functionality in MO
- **Multiple Accounts**: Lines 75-83 - handling multiple account MOs
- **Special Scenarios**: Various account-specific MO behaviors

**Deliverables**:
- Cutoff schedule display and validation
- Early cutoff handling
- Column manager integration within MO
- Multiple account MO support
- Special scenario handling

---

### **Phase 7: Multi-Currency & Account Types (Week 8-9 - 6 days)**

#### **Task 7.1: Multi-Currency Support & Display**
**Duration**: 2 days
**Story Points**: 7

**Description**: Implement comprehensive multi-currency support across the account matrix.

**Legacy References**:
- **Currency Scenarios**: `account_matrix.feature` lines 55-67, 69-81 (@DE2193-101, @DE2193-102)
- **Currency Views**: "curAll", "curSome", "curUsd", "curNew" view validation
- **Portfolio Currency**: Lines 73-81 - portfolio view currency handling
- **Currency Columns**: All currency column support (USD, EUR, GBP, JPY, AUD, CAD, SGD, NOK, HKD, SEK, CHF, NZD, DKK)
- **Test Data**: Currency-specific YAML files (curAllnewCur01.yaml, curUsdnewCur01.yaml, etc.)

**Deliverables**:
- Multi-currency data models
- Currency-specific view support
- Currency column display
- Portfolio currency handling
- Currency validation framework

---

#### **Task 7.2: Demand Deposits & FICA Account Support**
**Duration**: 2 days
**Story Points**: 6

**Description**: Implement Demand Deposits and FICA account type support with specific business rules.

**Legacy References**:
- **Demand Deposits**: Lines 143-179 (@US8031-1, @US14357-1, @US9156-1, @US9157-1)
- **FICA Accounts**: Various scenarios with FICA-specific handling
- **Account Types**: "Demand Deposit", "FICA" account type classification
- **Expansion Rules**: Lines 167-170 - Demand deposit accounts cannot be expanded (@US8330-1)
- **View Types**: Lines 182-190 - Demand Deposit view validation
- **Test Data**: DemandDepositdemandu01.yaml, DemandDepositPortfoliodemandu01.yaml

**Deliverables**:
- Demand Deposits account type support
- FICA account type implementation
- Account-specific business rules
- Expansion rule enforcement
- Specialized view support

---

#### **Task 7.3: Portfolio Reports & Warning Messages**
**Duration**: 2 days
**Story Points**: 6

**Description**: Implement portfolio reporting with account type-specific warning messages.

**Legacy References**:
- **Report Warnings**: Lines 192-224 (@US9301-1 through @US9301-6)
- **Warning Messages**: 
  - "Please note: Balances for any Federally Insured Cash Accounts (FICA) or Deposits Accounts are not currently included in these reports." (line 197)
  - "Please note: Balances for any Federally Insured Cash Accounts (FICA) are not currently included in these reports." (line 204)
  - "Please note: Balances for any Deposits Accounts are not currently included in these reports." (line 211, 218)
- **Report Visibility**: Lines 223-224 - portfolio reports icon visibility rules
- **Report Views**: Various view-specific report behavior

**Deliverables**:
- Portfolio report integration
- Account type-specific warning messages
- Report visibility rules
- View-specific report behavior
- Warning message display system

---

### **Phase 8: Reporting & Portfolio Features (Week 10-11 - 6 days)**

#### **Task 8.1: Account Report Overlay & Basic Reporting**
**Duration**: 2 days
**Story Points**: 7

**Description**: Implement account report overlay functionality with basic reporting capabilities.

**Legacy References**:
- **Report Overlay**: Lines 18-34 (@US3891-5, @US3891-6, @US3891-7) - Account Report overlay display
- **Report Buttons**: `And the user presses the Reports button for Nickname "Account1"` (line 22, 30, 40)
- **Error Handling**: `Then the Account Report error "No recorded balances for the selected report period. Please try another report period." displays` (line 33)
- **Report Creation**: Portfolio report creation functionality
- **Report Types**: Various account-specific report types

**Deliverables**:
- Account report overlay interface
- Report button functionality
- Error handling and validation
- Basic report creation
- Account-specific report support

---

#### **Task 8.2: Dividend Accrual Reporting**
**Duration**: 2 days
**Story Points**: 6

**Description**: Implement comprehensive dividend accrual reporting functionality.

**Legacy References**:
- **Feature Files**: `dividend_accrual_report*.feature` (5 files)
- **Report Types**: Standard dividend accrual, custody support, fund version, separate by account
- **Report Integration**: Integration with account matrix for dividend reporting
- **Data Sources**: Account-specific dividend data and calculations
- **Report Formats**: Multiple output formats and customization options

**Deliverables**:
- Dividend accrual report interface
- Multiple dividend report types
- Custody and fund-specific reporting
- Account-based report separation
- Report format customization

---

#### **Task 8.3: Fund Company & Gain/Loss Reporting**
**Duration**: 2 days
**Story Points**: 5

**Description**: Implement fund company and gain/loss reporting functionality.

**Legacy References**:
- **Fund Company Reports**: `fund_company_report*.feature` (2 files) - standard and sad path
- **Gain/Loss Reports**: `gain_loss_report*.feature` (2 files) - standard and sad path
- **Report Integration**: Integration with account matrix data
- **Error Scenarios**: Sad path handling for report generation
- **Report Validation**: Comprehensive report data validation

**Deliverables**:
- Fund company report generation
- Gain/loss report functionality
- Report error handling
- Data validation framework
- Report integration with account data

---

### **Phase 9: External Accounts & T+ Integration (Week 12 - 4 days)**

#### **Task 9.1: External Accounts Support**
**Duration**: 2 days
**Story Points**: 7

**Description**: Implement external accounts functionality with hide/show capabilities and T+ integration.

**Legacy References**:
- **Feature File**: `account_matrix_validation.feature` lines 7-76 (@US16991-1, @externalAccount-1, @TG235-1)
- **Hide/Show**: `And the "HIDE" EXT ACCTS button is visible` (line 44), `And the "SHOW" EXT ACCTS button is visible` (line 50)
- **T+ Integration**: Lines 57-71 - T Plus Fund Summary Section validation
- **External Account Data**: Extensive channel closing balances setup (lines 9-25)
- **Database Integration**: Complex external account data setup and validation

**Deliverables**:
- External accounts display system
- Hide/show external accounts functionality
- T+ integration and validation
- External account data management
- Complex data setup handling

---

#### **Task 9.2: T+ (Transparency Plus) Integration**
**Duration**: 2 days
**Story Points**: 6

**Description**: Implement comprehensive T+ (Transparency Plus) integration with account matrix.

**Legacy References**:
- **T+ Scenarios**: T Plus Fund Summary Section validation for multiple scenarios (US16991-1a through US16991-1e)
- **T+ Navigation**: `And the user opens T Plus for account: "500202"` (line 57, 60, 63, etc.)
- **T+ Validation**: `And the T Plus Fund Summary Section is accurate for scenario: "US16991-1a"` (line 58, 61, 64, etc.)
- **T+ Closure**: `And the user closes the T Plus Popup and returns to the Account Matrix` (line 59, 62, 65, etc.)
- **Feature File**: `transparency_plus.feature` - dedicated T+ functionality

**Deliverables**:
- T+ popup integration
- T+ Fund Summary validation
- T+ navigation and closure
- Multi-scenario T+ support
- T+ data validation framework

---

### **Phase 10: Navigation & Transaction Integration (Week 13 - 3 days)**

#### **Task 10.1: Transaction Integration (Purchase/Redemption)**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement transaction integration for purchase and redemption operations from account matrix.

**Legacy References**:
- **Transaction Buttons**: Purchase and redemption button functionality throughout features
- **TXPort Integration**: Integration with transaction port for trade execution
- **Account-specific**: Different transaction capabilities by account type
- **Rights Management**: Transaction rights based on user permissions
- **Sub-grid Transactions**: Transaction capabilities within sub-grids

**Deliverables**:
- Purchase transaction integration
- Redemption transaction integration
- TXPort navigation and handling
- Rights-based transaction access
- Account type-specific transaction support

---

#### **Task 10.2: Trade Ledger & Navigation Integration**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement trade ledger integration and comprehensive navigation capabilities.

**Legacy References**:
- **Trade Ledger Access**: Trade ledger button functionality and navigation
- **Portfolio Integration**: Trade ledger access from portfolio rows
- **Entity Navigation**: Trade ledger access from entity rows
- **Navigation Rights**: Rights-based navigation access
- **Integration Points**: Multiple integration points with trade ledger

**Deliverables**:
- Trade ledger navigation integration
- Portfolio-based trade ledger access
- Entity-based navigation
- Rights management for navigation
- Comprehensive navigation validation

---

#### **Task 10.3: Additional Investment Products & Special Features**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement additional investment products support and special account matrix features.

**Legacy References**:
- **Investment Products**: Lines 44-47 (@US4201-1) - additional investment product buttons
- **Tradeweb Integration**: Tradeweb logo and functionality for specific account types
- **Sales Rep Features**: Sales rep-specific functionality and views
- **Special Buttons**: Various special button functionality
- **Account Rights**: Complex account rights management

**Deliverables**:
- Additional investment products support
- Tradeweb integration and logo display
- Sales rep functionality
- Special feature buttons
- Complex rights management

---

## Migration Timeline Summary

| **Week** | **Phase** | **Tasks** | **Story Points** | **Key Deliverables** |
|----------|-----------|-----------|------------------|---------------------|
| **1-2** | Core Matrix Infrastructure & Data Models | 3 tasks | 21 points | Data models, core display, validation framework |
| **3** | Column Manager Implementation | 4 tasks | 20 points | Column UI, currency support, validation, advanced operations |
| **4** | Filter Manager Implementation | 4 tasks | 20 points | Filter UI, sorting, persistence, advanced operations |
| **5** | View Manager Implementation | 4 tasks | 20 points | View UI, name management, persistence, advanced features |
| **6** | Sub-grids & Account Expansion | 4 tasks | 20 points | Sub-grid expansion, column management, transactions, advanced features |
| **7** | Account MO Integration | 3 tasks | 14 points | MO functionality, validation, advanced features |
| **8-9** | Multi-Currency & Account Types | 3 tasks | 19 points | Multi-currency support, Demand Deposits/FICA, portfolio reports |
| **10-11** | Reporting & Portfolio Features | 3 tasks | 18 points | Report overlay, dividend accrual, fund company/gain-loss reports |
| **12** | External Accounts & T+ Integration | 2 tasks | 13 points | External accounts, T+ integration |
| **13** | Navigation & Transaction Integration | 3 tasks | 13 points | Transactions, trade ledger, special features |

**Total: 13 weeks, 32 tasks, 178 story points**

## Quality Assurance & Testing Strategy

### **Test Data Migration**
- **Matrix Data**: 100+ YAML files for account matrix validation
- **Account MO Data**: 28 YAML files for Account Management Overview
- **Sub-grids Data**: 47 YAML files for sub-grid validation
- **Report Data**: CSV and Excel files for reporting validation
- **Currency Data**: Multi-currency validation files

### **Integration Testing**
- **Column/Filter/View Managers**: Integrated manager functionality
- **Sub-grid Integration**: Sub-grid interaction with main matrix
- **Transaction Integration**: Purchase/redemption transaction flows
- **Reporting Integration**: Comprehensive reporting functionality
- **External System Integration**: T+ and external account systems

### **Performance Requirements**
- **Matrix Loading**: < 5 seconds for standard account matrix loading
- **Manager Operations**: < 2 seconds for column/filter/view manager operations
- **Sub-grid Expansion**: < 3 seconds for sub-grid expansion and data loading
- **Report Generation**: < 10 seconds for standard report generation
- **Data Validation**: < 1 second for real-time data validation

## Business Value & Risk Mitigation

### **Business Value**
- **Complete Account Management**: Comprehensive account matrix functionality
- **Advanced Data Management**: Column, filter, and view management capabilities
- **Multi-Currency Support**: Global account management with currency support
- **Comprehensive Reporting**: Full reporting suite for account analysis
- **Transaction Integration**: Seamless transaction execution from account matrix

### **Risk Mitigation**
- **Phased Implementation**: Incremental delivery allows for early validation
- **Comprehensive Testing**: Extensive validation against legacy YAML data
- **Data Migration**: Complete migration of validation data and scenarios
- **User Experience**: Maintaining familiar UI patterns and workflows

### **Success Criteria**
- All positive account matrix scenarios successfully migrated
- Complete column, filter, and view management functionality
- Full sub-grid and Account MO integration
- Comprehensive reporting capabilities operational
- Multi-currency and account type support functional
- External accounts and T+ integration working
- Transaction and navigation integration complete

---

**Migration Complexity**: EXTREMELY HIGH - Comprehensive account matrix functionality with complex data validation, multiple management interfaces (column, filter, view), sub-grid expansion, Account MO integration, extensive reporting capabilities, multi-currency support, various account type handling, external account integration, and T+ transparency integration requiring sophisticated state management and real-time data validation across 22+ feature files with 2,000+ lines of step definitions.

## Legacy File Reference Summary

### **Feature Files (22 primary files)**
- **Core**: `account_matrix.feature` (232 lines), `account_matrix_validation.feature` (155+ lines)
- **Managers**: `column_manager.feature` (543 lines), `filter_manager.feature` (212 lines), `view_manager.feature` (288 lines)
- **Sub-features**: `sub_grids.feature` (203 lines), `account_mo.feature` (91 lines)
- **Reporting**: 9 reporting-related feature files for various report types
- **Special**: `transparency_plus.feature`, `fica_*.feature`, `disabled_funds.feature`, `whitelabel_report_requests.feature`

### **Step Definitions (2 primary files)**
- **Main**: `AccountMatrixSteps.groovy` (1,909 lines) - Comprehensive step definitions
- **Account MO**: `AccountMoSteps.groovy` (85 lines) - Account Management Overview steps

### **Page Objects (4+ files)**
- **Primary**: `AccountMatrixPage.groovy` (835+ lines) - Main page object
- **Supporting**: `AccountMoPage.groovy` (75 lines), `AccountFilterManagerPage.groovy` (24 lines)
- **Integration**: Various integration page objects for T+, reporting, etc.

### **Test Data (200+ files)**
- **Matrix Data**: 100+ YAML files in `selenium3/testFiles/frontend/matrix/account/`
- **Account MO**: 28 YAML files in `accountMo/` subdirectory
- **Sub-grids**: 47 YAML files in `subGrids/` subdirectory
- **Reports**: 28 files (20 YAML, 8 CSV) in `accountHistoryReport/` subdirectory
- **FICA**: Excel and CSV files in `ficaPosition/` subdirectory

### **Tags & Scenarios (100+ unique tags)**
- **Primary**: `@2gP`, `@frontend`, `@accountMatrix`, `@columnManager`, `@filterManager`, `@viewManager`
- **Sub-features**: `@accountMatrixSubGrids`, `@nextGenDataValidation`, `@externalAccounts`, `@tplus`, `@salesRep`
- **User Stories**: `@US2864`, `@US3779`, `@US3849`, `@US3780`, `@US3870`, `@US3891`, `@US4033`, `@US4034`, `@US4053`, `@US4069`, `@US4093`, `@US4196`, `@US4201`, `@US4224`, `@US4551`, `@US4552`, `@US4553`, `@US4858`, `@US4919`, `@US5056`, `@US5170`, `@US5402`, `@US8031`, `@US8330`, `@US9156`, `@US9157`, `@US9270`, `@US9301`, `@US9302`, `@US14357`, `@US16991`, `@US17086`, `@US17922`
- **Defects**: `@DE1488`, `@DE1710`, `@DE1712`, `@DE2013`, `@DE2097`, `@DE2191`, `@DE2193`
- **Test Groups**: `@TG-99`, `@TG-106`, `@TG-123`, `@TG-124`, `@TG-167`, `@TG-194`, `@TG123`, `@TG235`
- **Regression**: `@regression01_006`, `@regression01_049`, `@regression02_022`, `@regression02_025`, `@regression02_035`, `@regression02_055`, `@regression02_058`, `@regression03_009`, `@regression03_020`, `@regression03_021`, `@regression03_023`, `@regression03_026`, `@regression03_028`, `@regression03_036`, `@regression03_051`, `@regression03_055`, `@regression04_050`, `@regression04_056`
- **Special**: `@ignore`, `@techDebt`, `@frontendNA`, `@earlyMorningFailure`, `@neverGroup`, `@groupTogether`


