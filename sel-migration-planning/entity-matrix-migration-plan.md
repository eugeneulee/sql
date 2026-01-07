# Entity Matrix Migration Plan - Detailed Task Breakdown

## Executive Summary

This document provides a comprehensive breakdown of all tasks required to migrate **positive testing scenarios** for Entity Matrix features from the legacy selenium3 project to the new portal-tests project. The plan focuses on business-critical functionality while excluding negative/error condition testing.

## Entity Matrix Feature Analysis

### Current State Assessment

**Legacy Implementation:**
- **Feature Files Location**: `selenium3/src/test/resources/features/frontEnd/entityMatrix/`
  - `entity_matrix.feature` - Core entity matrix validation and sub-grid testing
  - `entity_matrix_validation.feature` - External account and T+ validation
  - `view_manager.feature` - View creation, management, and persistence
  - `filter_manager.feature` - Entity filtering and selection
  - `transparency_plus.feature` - T+ (Transparency Plus) functionality
  - `column_manager.feature` - Column management and display
  - `disabled_funds.feature` - Disabled fund handling in entity context
- **Step Definitions**: 
  - `selenium3/src/test/groovy/steps/frontEnd/entityMatrix/EntityMatrixSteps.groovy` (88 lines)
  - `selenium3/src/test/groovy/steps/frontEnd/entityMatrix/EntityMatrixViewManagerSteps.groovy` (46 lines)
  - `selenium3/src/test/groovy/steps/frontEnd/entityMatrix/EntityMatrixFilterManagerSteps.groovy` (23 lines)
- **Page Objects**: Complex multi-class architecture
  - `selenium3/src/main/groovy/pages/frontend/entityMatrix/EntityMatrixPage.groovy` (main page)
  - `selenium3/src/main/groovy/pages/frontend/entityMatrix/EntityMatrixFilterManagerActions.groovy`
  - `selenium3/src/main/groovy/pages/frontend/entityMatrix/EntityMatrixViewManagerActions.groovy`
  - `selenium3/src/main/groovy/pages/frontend/entityMatrix/EntityMatrixColumnManagerActions.groovy`
- **Test Data Location**: `selenium3/testFiles/frontend/matrix/entityMatrix/`
  - **Main YAML Files**: 246+ validation files (e.g., `US5524-1.yaml`, `US5524-2.yaml`)
  - **Sub-Grid Data**: `subGrids/` subdirectory with entity-specific account validation (e.g., `US5524-1_6901.yaml`)
  - **Supporting Documentation**: `selenium3/supportingDocumentation/Entity Matrix Test Data.txt`
- **Legacy Tags**: `@2gP`, `@frontend`, `@entityMatrix`, `@entityMatrixValidation`, `@US5524`, `@US5617`, `@DE2097`, `@US8036`, `@US5523`, `@US5521`, `@DE2193`, `@DE2191`, `@US17377`, `@tplus`, `@US17968`, `@TG-100`, `@TG-10`, `@TG-167`

**New Implementation Status:**
- **Location**: `portal-tests/src/page/customer/entityMatrixPage.ts`
- **Current State**: Well-developed page object (302 lines) with comprehensive foundation
- **Test Coverage**: Good existing implementation with view management and filtering
- **Components**: View manager, filter manager, column manager already implemented

## Core Entity Matrix Features

### 1. **Entity Display & Hierarchical Structure**
- **Entity List Display**: Primary entity identification with expandable rows
- **Entity Metadata**: Entity name, domicile, trade permissions, expansion capabilities
- **Hierarchical Navigation**: Parent entity with expandable sub-grids for detailed account information
- **Entity Permissions**: View, trade, and approve rights per entity
- **Entity Status**: Active/inactive entity handling and display

### 2. **Multi-Currency Portfolio Display**
- **Currency Columns**: 20+ currency columns (USD, EUR, GBP, AUD, CAD, CHF, JPY, etc.)
- **Emerging Market Currencies**: IDR, INR, KRW, MXN, MYR, PEN, PHP, PLN, THB, TRY, TWD, VND
- **Currency Aggregation**: Portfolio-level currency totals and summaries
- **Currency Filtering**: Show/hide specific currencies based on user preferences
- **Multi-Currency Views**: Custom views with selected currency displays

### 3. **Sub-Grid Account Details**
- **Account-Level Information**: Detailed account data within each entity
- **Fund Holdings**: Individual fund positions per account
- **Account Types**: DIRECT, CLEARING, CUSTODY, FICA, Time Deposits
- **Product Information**: Fund names, product IDs (Bloomberg, CUSIP, ISIN, Fund No.)
- **Financial Metrics**: Current shares, prices, balances, yields, assets

### 4. **Portfolio Row & Aggregation**
- **Portfolio Summary**: Aggregated view across all entities
- **Portfolio Totals**: Currency-wise portfolio totals
- **Portfolio Validation**: Comprehensive portfolio row validation
- **Cross-Entity Aggregation**: Consolidated view of all entity holdings
- **Portfolio-Level Actions**: Portfolio-wide trade ledger and reporting access

### 5. **View Management & Customization**
- **Default Views**: "All Entities" and other predefined entity views
- **Custom Views**: User-created views with specific entity and currency configurations
- **View Persistence**: Save, load, and manage custom view configurations
- **Entity-Specific Views**: Views filtered to specific entities or entity groups
- **Currency-Specific Views**: Views showing only selected currencies

### 6. **Filter Management**
- **Entity Filtering**: Include/exclude specific entities from display
- **Entity Selection**: Select all, deselect all, and individual entity selection
- **Filter Persistence**: Save and reuse filter configurations
- **Filter Manager Interface**: Comprehensive entity selection interface
- **Dynamic Filtering**: Real-time filter application and results

### 7. **Column Management & Display**
- **Core Columns**: Entity, Domicile, Trade permissions, Currency columns
- **Currency Column Management**: Show/hide individual currency columns
- **Column Customization**: Reorder, resize, and persist column preferences
- **Conditional Display**: Columns shown based on data availability and user permissions
- **Column Manager Interface**: Comprehensive column selection and management

### 8. **Interactive Features & Integration**
- **Sub-Grid Expansion**: Click to expand entity sub-grids with detailed account information
- **Trade Ledger Integration**: Access to trade ledger from entity and portfolio rows
- **Report Integration**: Entity-specific and portfolio-level reporting
- **T+ Integration**: T+ (Transparency Plus) functionality for external accounts
- **Contact Integration**: Direct contact links for entity-specific information

### 9. **Specialized Account Types**
- **FICA Accounts**: Foreign Investment Company Act account handling
- **Time Deposits**: Time deposit account display and management
- **Demand Deposits**: Demand deposit account handling
- **External Accounts**: External account integration and T+ functionality
- **Multi-Account Entities**: Entities with multiple account types and currencies

### 10. **Data Validation & Accuracy**
- **Financial Data Validation**: Comprehensive validation of balances, shares, and prices
- **Cross-Reference Validation**: Entity-to-account-to-fund data consistency
- **Sub-Grid Data Accuracy**: Detailed validation of sub-grid account information
- **Portfolio Aggregation Accuracy**: Validation of portfolio-level calculations
- **Real-Time Data Updates**: Validation of data refresh and real-time updates

## Migration Task Breakdown

### **Phase 1: Core Infrastructure & Entity Display (Week 1 - 3 days)**

#### **Task 1.1: Enhanced Data Models & Types**
**Duration**: 1 day
**Story Points**: 4

**Description**: Create comprehensive TypeScript interfaces for entity matrix data validation.

**Deliverables**:
- EntityData interface with all entity fields
- EntitySubGridData interface for account details
- Currency type definitions and enums
- Portfolio aggregation data types

**Technical Tasks**:
- Define EntityData interface with 30+ currency fields
- Create EntitySubGridData interface for account information
- Add Currency enum and multi-currency types
- Create portfolio aggregation and validation types

**Acceptance Criteria**:
- All entity data fields properly typed
- Sub-grid data structures are comprehensive
- Currency handling is type-safe
- Portfolio data types support aggregation

---

#### **Task 1.2: Enhanced Page Object Foundation**
**Duration**: 1 day
**Story Points**: 3

**Description**: Extend the existing EntityMatrixPage.ts with comprehensive locators and methods.

**Deliverables**:
- Complete entity row and sub-grid locators
- Currency column locator definitions
- Portfolio row and aggregation locators
- Loading and state management methods

**Technical Tasks**:
- Add locators for entity rows and expansion controls
- Implement currency column locators (20+ currencies)
- Add portfolio row and aggregation locators
- Create sub-grid expansion and navigation methods

**Acceptance Criteria**:
- All entity and sub-grid locators are defined
- Currency column locators are comprehensive
- Portfolio row locators are accurate
- Navigation methods work correctly

---

#### **Task 1.3: Test Utilities & Validation Framework**
**Duration**: 1 day
**Story Points**: 4

**Description**: Build comprehensive testing utilities for entity matrix validation.

**Deliverables**:
- Entity data comparison utilities
- Multi-currency validation helpers
- Sub-grid data validation functions
- Portfolio aggregation validation tools

**Technical Tasks**:
- Create entity data comparison functions
- Add multi-currency formatting and validation
- Build sub-grid data validation utilities
- Create portfolio aggregation validation tools

**Acceptance Criteria**:
- Entity data comparison is accurate
- Multi-currency validation handles all currencies
- Sub-grid validation is comprehensive
- Portfolio validation covers aggregation logic

---

### **Phase 2: Entity Display & Sub-Grid Functionality (Week 1-2 - 3 days)**

#### **Task 2.1: Core Entity Display**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test core entity display including entity names, metadata, and basic information.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/entityMatrix/entity_matrix.feature` lines 8-24
- **Scenario**: "Validate the Entity Matrix and entity sub-grid for a user with view, trade and approve rights" (@US5524-1)
- **Test Data**: 
  - `selenium3/testFiles/frontend/matrix/entityMatrix/US5524-1.yaml` (main entity data)
  - `selenium3/supportingDocumentation/Entity Matrix Test Data.txt` (detailed entity structure)
- **Step Definition**: `EntityMatrixSteps.groovy` lines 37-39 - Entity matrix validation
- **Page Object**: `EntityMatrixPage.groovy` lines 29-32 - Entity matrix page initialization
- **Validator**: `selenium3/src/main/groovy/util/validators/EntityMatrixValidator.groovy` lines 30-65
- **Tags**: `@US5524`, `@US5617`, `@DE2097`, `@US5524-1`, `@regression04_006`, `@US8036`

**Deliverables**:
- Entity name display validation
- Entity domicile verification
- Trade permission testing
- Entity expansion capability testing

**Technical Tasks**:
- Test entity name display and formatting
- Validate entity domicile information
- Check trade permission indicators (View, Trade, Approve)
- Verify entity expansion capabilities

**Acceptance Criteria**:
- Entity names display correctly
- Domicile information is accurate
- Trade permissions are properly indicated
- Expansion capabilities work as expected

---

#### **Task 2.2: Sub-Grid Expansion & Account Details**
**Duration**: 1 day
**Story Points**: 5

**Description**: Test sub-grid expansion functionality and account-level detail display.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/entityMatrix/entity_matrix.feature` lines 13-23
- **Scenarios**: Sub-grid expansion for multiple entities:
  - "Entity Matrix Ent 01", "Entity Matrix Ent 07", "Entity Matrix Ent 09", "Entity Matrix Ent 10"
  - "Entity Matrix Demand Deposits Ent"
- **Test Data**: Sub-grid specific YAML files
  - `selenium3/testFiles/frontend/matrix/entityMatrix/subGrids/US5524-1_6901.yaml` (Entity Matrix Ent 01)
  - `selenium3/testFiles/frontend/matrix/entityMatrix/subGrids/US5524-1_6907.yaml` (Entity Matrix Ent 07)
  - `selenium3/testFiles/frontend/matrix/entityMatrix/subGrids/US5524-1_6909.yaml` (Entity Matrix Ent 09)
  - `selenium3/testFiles/frontend/matrix/entityMatrix/subGrids/US5524-1_6910.yaml` (Entity Matrix Ent 10)
  - `selenium3/testFiles/frontend/matrix/entityMatrix/subGrids/US5524-1_10612.yaml` (Demand Deposits)
- **Step Definitions**: 
  - `EntityMatrixSteps.groovy` lines 41-44 - Sub-grid expansion
  - `EntityMatrixSteps.groovy` lines 66-69 - Sub-grid validation
- **Page Object**: `EntityMatrixPage.groovy` sub-grid expansion methods
- **Tags**: `@US5524-1`, `@regression04_006`, `@US8036`

**Deliverables**:
- Sub-grid expansion functionality testing
- Account-level information validation
- Fund holding display verification
- Account type identification testing

**Technical Tasks**:
- Test sub-grid expansion and collapse functionality
- Validate account-level information display
- Check fund holding details and formatting
- Verify account type indicators (DIRECT, CLEARING, CUSTODY, FICA)

**Acceptance Criteria**:
- Sub-grids expand and collapse correctly
- Account information is accurate and complete
- Fund holdings display with proper formatting
- Account types are clearly identified

---

#### **Task 2.3: Multi-Account Entity Handling**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test entities with multiple accounts and complex account structures.

**Legacy Reference**: Complex entity scenarios with multiple account types

**Deliverables**:
- Multi-account entity testing
- Account aggregation validation
- Complex entity structure verification
- Cross-account data consistency testing

**Technical Tasks**:
- Test entities with multiple accounts
- Validate account-level aggregation
- Check complex entity structure display
- Verify cross-account data consistency

**Acceptance Criteria**:
- Multi-account entities display correctly
- Account aggregation is accurate
- Complex structures are handled properly
- Data consistency is maintained

---

### **Phase 3: Multi-Currency Portfolio Display (Week 2 - 3 days)**

#### **Task 3.1: Core Currency Columns**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test core currency column display and basic multi-currency functionality.

**Legacy Reference**: Currency column scenarios in entity YAML files

**Deliverables**:
- Core currency column testing (USD, EUR, GBP, etc.)
- Currency formatting validation
- Currency data accuracy verification
- Basic multi-currency display testing

**Technical Tasks**:
- Test major currency columns (USD, EUR, GBP, AUD, CAD, CHF, JPY)
- Validate currency formatting and symbols
- Check currency data accuracy and calculations
- Verify basic multi-currency display logic

**Acceptance Criteria**:
- Core currency columns display correctly
- Currency formatting is consistent and accurate
- Currency data calculations are correct
- Multi-currency display works as expected

---

#### **Task 3.2: Emerging Market Currencies**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test emerging market and additional currency column functionality.

**Legacy Reference**: Extended currency scenarios including emerging markets

**Deliverables**:
- Emerging market currency testing
- Additional currency column validation
- Currency symbol and formatting verification
- Extended currency display testing

**Technical Tasks**:
- Test emerging market currencies (IDR, INR, KRW, MXN, MYR, PEN, PHP, PLN, THB, TRY, TWD, VND)
- Validate additional currency formatting
- Check currency symbols and regional formatting
- Verify extended currency display logic

**Acceptance Criteria**:
- Emerging market currencies display correctly
- Currency symbols are accurate
- Regional formatting is respected
- Extended currency logic works properly

---

#### **Task 3.3: Portfolio Row & Currency Aggregation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test portfolio row functionality and currency aggregation across entities.

**Legacy Reference**: Portfolio row validation scenarios

**Deliverables**:
- Portfolio row display testing
- Currency aggregation validation
- Cross-entity summation verification
- Portfolio-level calculation testing

**Technical Tasks**:
- Test portfolio row display and formatting
- Validate currency-wise aggregation across entities
- Check cross-entity summation accuracy
- Verify portfolio-level calculations

**Acceptance Criteria**:
- Portfolio row displays correctly
- Currency aggregation is accurate
- Cross-entity summation works properly
- Portfolio calculations are correct

---

### **Phase 4: View Management & Filtering (Week 2-3 - 3 days)**

#### **Task 4.1: Default Views & Navigation**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test default view functionality and basic view navigation.

**Legacy Reference**: View management scenarios in view_manager.feature

**Deliverables**:
- "All Entities" view testing
- Default view loading validation
- View switching functionality
- View state persistence testing

**Technical Tasks**:
- Test "All Entities" view display and functionality
- Validate default view loading behavior
- Check view switching mechanics
- Verify view state persistence across sessions

**Acceptance Criteria**:
- Default views load correctly
- View switching works smoothly
- View states persist properly
- Navigation is intuitive and reliable

---

#### **Task 4.2: Custom View Creation & Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test custom view creation, saving, and management functionality.

**Legacy Reference**: Custom view scenarios and view validation

**Deliverables**:
- Custom view creation testing
- View saving and naming functionality
- View modification and deletion
- View management interface testing

**Technical Tasks**:
- Test custom view creation workflow
- Validate view saving and naming mechanisms
- Check view modification and deletion capabilities
- Verify view management interface functionality

**Acceptance Criteria**:
- Custom views can be created successfully
- View saving and naming works correctly
- View modifications persist properly
- View management interface is functional

---

#### **Task 4.3: Entity Filtering & Filter Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test entity filtering functionality and filter management interface.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/entityMatrix/filter_manager.feature` lines 7-24
- **Scenarios**:
  - "Entity Matrix properly reflects the Entity Matrix when filtering out 4 entities" (@US5521-1)
  - "Entity Matrix properly reflects the Entity Matrix when filtering out 4 entities, then selecting all" (@US5521-2)
- **Test Data**: 
  - `selenium3/testFiles/frontend/matrix/entityMatrix/US5521-1a.yaml` (all entities)
  - `selenium3/testFiles/frontend/matrix/entityMatrix/US5521-1b.yaml` (filtered entities)
  - `selenium3/testFiles/frontend/matrix/entityMatrix/US5521-1c.yaml` (re-included entities)
- **Step Definition**: `EntityMatrixFilterManagerSteps.groovy` lines 15-23 - Filter management
- **Page Object**: `EntityMatrixFilterManagerActions.groovy` - Filter operations
- **Tags**: `@US5521`, `@US5521-1`, `@US5521-2`, `@regression03_053`, `@groupTogether`, `@US8036`

**Deliverables**:
- Entity inclusion/exclusion testing
- Filter manager interface validation
- Filter persistence testing
- Complex filter combination testing

**Technical Tasks**:
- Test entity inclusion and exclusion functionality
- Validate filter manager interface operations
- Check filter persistence across sessions
- Verify complex filter combinations

**Acceptance Criteria**:
- Entity filtering works correctly
- Filter manager interface is functional
- Filter persistence is reliable
- Complex filters combine properly

---

### **Phase 5: Column Management & Display (Week 3 - 3 days)**

#### **Task 5.1: Core Column Display**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test core column display and basic column management functionality.

**Legacy Reference**: column_manager.feature scenarios

**Deliverables**:
- Core column display validation
- Column header and formatting testing
- Basic column visibility testing
- Column data accuracy verification

**Technical Tasks**:
- Test core column display (Entity, Domicile, Trade, etc.)
- Validate column headers and formatting
- Check basic column visibility controls
- Verify column data accuracy and consistency

**Acceptance Criteria**:
- Core columns display correctly
- Column headers are accurate and properly formatted
- Column visibility controls work as expected
- Column data is accurate and consistent

---

#### **Task 5.2: Currency Column Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test currency column management and customization functionality.

**Legacy Reference**: Currency column management scenarios

**Deliverables**:
- Currency column show/hide testing
- Currency column customization validation
- Currency column ordering testing
- Currency column persistence verification

**Technical Tasks**:
- Test currency column show/hide functionality
- Validate currency column customization options
- Check currency column ordering and arrangement
- Verify currency column preference persistence

**Acceptance Criteria**:
- Currency columns can be shown/hidden correctly
- Currency column customization works properly
- Column ordering is maintained
- Currency preferences persist across sessions

---

#### **Task 5.3: Column Persistence & User Preferences**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test column persistence and user-specific preference handling.

**Legacy Reference**: Column persistence scenarios

**Deliverables**:
- Column preference persistence testing
- User-specific column configuration validation
- Cross-session column state testing
- Column preference management verification

**Technical Tasks**:
- Test column preference persistence mechanisms
- Validate user-specific column configurations
- Check cross-session column state maintenance
- Verify column preference management functionality

**Acceptance Criteria**:
- Column preferences persist correctly
- User-specific configurations are maintained
- Cross-session behavior is reliable
- Preference management is comprehensive

---

### **Phase 6: Interactive Features & Integration (Week 3-4 - 3 days)**

#### **Task 6.1: Trade Ledger Integration**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test trade ledger integration from entity and portfolio levels.

**Legacy Reference**: Trade ledger integration scenarios

**Deliverables**:
- Entity-level trade ledger access testing
- Portfolio-level trade ledger validation
- Trade ledger navigation verification
- Trade ledger data consistency testing

**Technical Tasks**:
- Test entity-level trade ledger access and functionality
- Validate portfolio-level trade ledger integration
- Check trade ledger navigation and user experience
- Verify trade ledger data consistency and accuracy

**Acceptance Criteria**:
- Entity-level trade ledger access works correctly
- Portfolio-level integration is functional
- Navigation is smooth and intuitive
- Data consistency is maintained

---

#### **Task 6.2: Report Integration & T+ Functionality**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test report integration and T+ (Transparency Plus) functionality.

**Legacy Reference**: Report and T+ integration scenarios

**Deliverables**:
- Entity-specific report access testing
- Portfolio-level report validation
- T+ functionality verification
- External account integration testing

**Technical Tasks**:
- Test entity-specific report access and generation
- Validate portfolio-level report functionality
- Check T+ functionality for external accounts
- Verify external account integration features

**Acceptance Criteria**:
- Entity reports are accessible and accurate
- Portfolio reports function correctly
- T+ functionality works as expected
- External account integration is reliable

---

#### **Task 6.3: Contact Integration & User Experience**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test contact integration and overall user experience features.

**Legacy Reference**: Contact and user experience scenarios

**Deliverables**:
- Contact integration testing
- User experience validation
- Navigation flow verification
- Error handling and user feedback testing

**Technical Tasks**:
- Test contact integration functionality
- Validate overall user experience and workflows
- Check navigation flow and usability
- Verify error handling and user feedback mechanisms

**Acceptance Criteria**:
- Contact integration works correctly
- User experience is smooth and intuitive
- Navigation flows are logical
- Error handling is comprehensive

---

### **Phase 7: Specialized Account Types & Edge Cases (Week 4 - 3 days)**

#### **Task 7.1: FICA & Time Deposit Accounts**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test FICA and Time Deposit account handling and display.

**Legacy Reference**: FICA and Time Deposit specific scenarios

**Deliverables**:
- FICA account display testing
- Time deposit account validation
- Specialized account type verification
- Account type indicator testing

**Technical Tasks**:
- Test FICA account display and functionality
- Validate time deposit account handling
- Check specialized account type features
- Verify account type indicators and formatting

**Acceptance Criteria**:
- FICA accounts display correctly
- Time deposits are handled properly
- Specialized features work as expected
- Account type indicators are accurate

---

#### **Task 7.2: Demand Deposits & External Accounts**
**Duration**: 1 day
**Story Points**: 4

**Description**: Test demand deposit and external account functionality.

**Legacy Reference**: Demand deposit and external account scenarios

**Deliverables**:
- Demand deposit account testing
- External account validation
- Account integration verification
- Specialized account feature testing

**Technical Tasks**:
- Test demand deposit account display and features
- Validate external account integration
- Check account integration functionality
- Verify specialized account features

**Acceptance Criteria**:
- Demand deposits work correctly
- External accounts integrate properly
- Account features function as expected
- Integration is seamless

---

#### **Task 7.3: Disabled Funds & Edge Cases**
**Duration**: 1 day
**Story Points**: 3

**Description**: Test disabled fund handling and edge case scenarios.

**Legacy Reference**: disabled_funds.feature and edge case scenarios

**Deliverables**:
- Disabled fund display testing
- Edge case scenario validation
- Error condition handling verification
- Data consistency testing

**Technical Tasks**:
- Test disabled fund identification and display
- Validate edge case scenario handling
- Check error condition handling
- Verify data consistency in edge cases

**Acceptance Criteria**:
- Disabled funds are properly identified
- Edge cases are handled gracefully
- Error conditions are managed correctly
- Data consistency is maintained

---

## Implementation Strategy

### **Consolidation Opportunities**
- **Parameterized Tests**: Use data-driven testing for entity and currency variations
- **Shared Validation Logic**: Common entity and sub-grid validation across scenarios
- **Reusable Components**: Matrix interaction patterns shared with other matrix pages
- **YAML Conversion**: Automated conversion of 246+ legacy YAML files to TypeScript test data

### **Quality Assurance**
- **Data Accuracy**: 100% validation against 246+ legacy YAML test files
- **Sub-Grid Validation**: Comprehensive validation of account-level detail data
- **Multi-Currency Testing**: Thorough testing across all 20+ supported currencies
- **Cross-Browser Testing**: Chrome, Firefox, Safari compatibility across all features

### **Risk Mitigation**
- **Incremental Delivery**: Each phase delivers working, testable functionality
- **Continuous Regression**: Ongoing validation against existing legacy tests
- **Comprehensive Data Validation**: Detailed comparison with legacy expected results
- **Business Stakeholder Validation**: Regular review of critical entity matrix features

## Success Metrics

### **Coverage Metrics**
- **Scenario Coverage**: 100% of positive test scenarios migrated (30+ scenarios)
- **Feature Coverage**: All entity matrix features implemented and tested
- **Data Validation**: All 246+ YAML test data files converted and validated
- **Sub-Grid Coverage**: Complete sub-grid functionality tested and validated

### **Quality Metrics**
- **Test Reliability**: >99% test pass rate across all scenarios
- **Performance**: Sub-grid expansion and data loading within 3 seconds
- **Maintainability**: Page object methods reused across 90% of tests
- **Documentation**: 100% of test scenarios documented with clear acceptance criteria

### **Business Value**
- **Risk Reduction**: Critical entity matrix functionality protected by automation
- **Manual Testing Reduction**: 90% reduction in manual testing effort
- **Release Confidence**: Automated validation of all entity matrix features
- **Maintenance Efficiency**: Modern test framework reduces long-term maintenance overhead

## Timeline Summary

| Week | Phase | Duration | Story Points | Key Deliverables |
|------|-------|----------|--------------|------------------|
| 1 | Infrastructure + Entity Display | 6 days | 18 SP | Core foundation, entity display, sub-grids |
| 2 | Multi-Currency + Views | 6 days | 19 SP | Currency display, view management, filtering |
| 3 | Columns + Interactive Features | 6 days | 17 SP | Column management, integrations, user experience |
| 4 | Specialized Types + Edge Cases | 3 days | 11 SP | FICA, time deposits, edge cases |
| **Total** | **4 Weeks** | **21 days** | **65 SP** | **Complete entity matrix migration** |

**Note**: All tasks are scoped to 3 days or less, with most individual tasks being 1 day efforts to enable flexible resource allocation and incremental delivery. The entity matrix migration is complex due to the hierarchical sub-grid structure and extensive multi-currency validation requirements, but benefits from existing comprehensive page object foundation.
