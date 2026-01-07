# Reports Test Migration Plan

## Executive Summary

This document provides a detailed breakdown of all tasks required to migrate **positive** (not negative/error condition testing) reports functionality test scenarios from the legacy `selenium3` project to the new `portal-tests` project. The migration covers report scheduler functionality, report request management, email configuration, and various report types including dividend accrual, fund company, and T+ comprehensive reports.

## Reports Feature Analysis

### Current State Assessment

**Legacy Implementation:**
- **Feature Files Location**: `selenium3/src/test/resources/features/frontEnd/reports/`
  - `report_scheduler_general.feature` - Core report scheduler functionality
  - `report_scheduler_create_edit_form.feature` - Report creation and editing forms
  - `multi_report_scheduler_create_edit.feature` - Multi-report scheduler functionality
  - `multi_scheduled_reports_summary_table.feature` - Summary table management
  - `scheduled_reports_summary_table.feature` - Single report summary management
  - `report_scheduler_emails.feature` - Email configuration and delivery
  - `report_scheduler_auto_trigger.feature` - Automated report triggering
  - `report_scheduler_form_errors.feature` - Form validation and error handling
  - `report_status.feature` - Report status management and display
  - `custody_dividend_accrual_report_support.feature` - Custody-specific reporting
- **Additional Feature Files**:
  - `selenium3/src/test/resources/features/frontEnd/userRIghts/user_rights.feature` - User rights audit reports
  - `selenium3/src/test/resources/features/frontEnd/accountMatrix/fund_company_report.feature` - Fund company reporting
  - `selenium3/src/test/resources/features/frontEnd/entityMatrix/dividend_accrual_report.feature` - Entity dividend accrual
  - `selenium3/src/test/resources/features/Other/tools/report_tests.feature` - Load testing for reports
  - `selenium3/src/test/resources/features/reportRunner/report_runner_t_plus.feature` - T+ report runner
  - `selenium3/src/test/resources/features/admin/customerConsole/reports/reports_popup_admin.feature` - Admin reports interface
- **Step Definitions**: `selenium3/src/test/groovy/steps/frontEnd/reports/ReportsSchedulerSteps.groovy` (293 lines)
- **Page Objects**: `selenium3/src/main/groovy/pages/frontend/ReportRequestsPage.groovy` (704 lines of comprehensive functionality)
- **Test Data Location**: `selenium3/testFiles/reportScheduler/schedulerData/`
  - **Main YAML Files**: 85+ configuration files for various report scenarios
  - **Report Types**: Dividend Accrual, Fund Company, T+ Comprehensive, Dashboard reports
  - **Perspectives**: Accounts, Entities, Fund Companies
  - **Frequencies**: Daily, Weekly, Monthly, Quarterly
- **Legacy Tags**: `@2gP`, `@frontend`, `@reportsScheduler`, `@scheduledReports`, `@multiReportScheduler`, `@reportStatus`, `@reportRunner`, `@transparencyPlus`, `@tplusReports`, `@US11525`, `@US11933`, `@US12157`, `@US12568`, `@US13264`, `@US14073`, `@US17561`, `@US17723`

**New Implementation Status:**
- **Location**: `portal-tests/src/page/customer/popup/reportRequestsPopup.ts`
- **Current State**: Basic popup navigation (33 lines) - very minimal implementation
- **Modal Support**: `portal-tests/src/page/customer/modal/reportModal.ts` - basic close functionality only
- **Test Coverage**: No existing report-specific tests in portal-tests

**Complexity Assessment**: **VERY HIGH** 
- **Reason**: Extensive multi-report scheduler functionality, complex form validation, email configuration, multiple report types, database integration, and automated triggering systems.

---

## Migration Strategy & Scope

### **Scope Definition**
**Included**: All positive test scenarios for:
- Report scheduler creation and management
- Multi-report scheduler functionality
- Report request management and status tracking
- Email configuration and recipient management
- Report format and perspective selection
- Automated scheduling and triggering
- Report type-specific functionality (Dividend Accrual, Fund Company, T+)
- User rights and permissions for reporting
- Admin report management interface

**Excluded**: 
- Negative test scenarios (form validation errors, invalid data)
- Database failure scenarios
- Network connectivity issues
- Performance/load testing scenarios

### **Migration Phases Overview**
1. **Phase 1**: Foundation & Core Infrastructure (Week 1 - 4 days)
2. **Phase 2**: Basic Report Scheduler UI (Week 1-2 - 4 days)
3. **Phase 3**: Multi-Report Scheduler Functionality (Week 2-3 - 4 days)
4. **Phase 4**: Report Types & Perspectives (Week 3-4 - 4 days)
5. **Phase 5**: Email Configuration & Management (Week 4-5 - 3 days)
6. **Phase 6**: Report Status & Request Management (Week 5-6 - 3 days)
7. **Phase 7**: Admin Interface & Advanced Features (Week 6-7 - 4 days)
8. **Phase 8**: Integration & End-to-End Testing (Week 7-8 - 4 days)

**Total Estimated Duration**: 8 weeks (30 tasks)
**Total Story Points**: 120 points

---

## Detailed Migration Tasks

### **Phase 1: Foundation & Core Infrastructure (Week 1 - 4 days)**

#### **Task 1.1: Enhanced Report Requests Popup**
**Duration**: 1 day
**Story Points**: 4

**Description**: Enhance the existing basic report requests popup with comprehensive functionality for tab management, form interactions, and data validation.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/reports/report_scheduler_general.feature` lines 8-17
- **Scenario**: "A user can fill out the report scheduler form" (@US11525-1)
- **Test Data**: `selenium3/testFiles/reportScheduler/schedulerData/US11525-1.yaml`
- **Step Definition**: `ReportsSchedulerSteps.groovy` lines 22-32 - Popup navigation methods
- **Page Object**: `ReportRequestsPage.groovy` lines 122-139 - Tab switching and navigation
- **Tags**: `@2gP`, `@reportsScheduler`, `@scheduledReports`, `@US11525`, `@US11525-1`, `@regression04_005`, `@US11933`, `@US12568`

**Deliverables**:
- Enhanced ReportRequestsPopup with comprehensive tab management
- Form field interaction methods
- Validation state handling
- Error message display capabilities

---

#### **Task 1.2: Report Data Models & Types**
**Duration**: 1 day
**Story Points**: 3

**Description**: Create TypeScript data models for various report types, configurations, and scheduler data structures.

**Legacy References**:
- **Data Models**: Referenced in `ReportsSchedulerSteps.groovy` lines 3-6
  - `MultiReportSchedulerData`
  - `ReportSchedulerData`
  - `ReportRequestData`
- **Test Data Examples**:
  - `selenium3/testFiles/reportScheduler/schedulerData/US12157-1.yaml` (Fund Company report)
  - `selenium3/testFiles/reportScheduler/schedulerData/US13264-1.yaml` (T+ Comprehensive report)
  - `selenium3/testFiles/reportScheduler/schedulerData/US11525-1.yaml` (Dividend Accrual report)
- **Report Types**: Dividend Accrual, Fund Company, T+ Comprehensive, Dashboard
- **Perspectives**: Accounts, Entities, Fund Companies
- **Frequencies**: Daily, Weekly, Monthly, Quarterly

**Deliverables**:
- TypeScript interfaces for all report data structures
- Enum definitions for report types, formats, frequencies
- Validation schemas for form data
- Test data factory methods

---

#### **Task 1.3: Report Scheduler Form Components**
**Duration**: 1 day
**Story Points**: 4

**Description**: Create reusable form components for report scheduler including dropdowns, multi-select fields, and form validation.

**Legacy References**:
- **Page Object Methods**: `ReportRequestsPage.groovy` lines 173-310
  - `enterMultiReportName()`, `selectFrequency()`, `selectSchedulerReportType()`
  - `selectSchedulerReportFormat()`, `selectSchedulerDashboardView()`
  - `selectSchedulerEnabled()`, `selectSchedulerShouldEmail()`
- **Form Fields**: Report name, frequency, report type, format, perspective, currency, page size
- **Multi-Select**: Account IDs, Entity names, Fund company names, Email recipients
- **Checkboxes**: Enabled status, Email reports, Custom email text

**Deliverables**:
- Form component library for report scheduler
- Multi-select dropdown components
- Form validation utilities
- Accessibility compliance for form elements

---

#### **Task 1.4: Report Summary Table Component**
**Duration**: 1 day
**Story Points**: 4

**Description**: Create comprehensive table component for displaying scheduled reports with expand/collapse functionality and inline editing capabilities.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/reports/scheduled_reports_summary_table.feature`
- **Page Object**: `ReportRequestsPage.groovy` lines 371-431 - Summary table validation methods
- **Expandable Rows**: `ReportRequestsPage.groovy` lines 621-643 - `verifyExpandedSchedulerReportSummary()`
- **Table Headers**: Report Name, Type, Format, Perspective, Frequency, Next Run, Status
- **Actions**: Edit, Delete, Enable/Disable, Expand details

**Deliverables**:
- Interactive summary table component
- Expandable row functionality
- Inline editing capabilities
- Sorting and filtering options

---

### **Phase 2: Basic Report Scheduler UI (Week 1-2 - 4 days)**

#### **Task 2.1: Create Scheduled Report Form**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement the create scheduled report form with all basic fields and validation.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/reports/report_scheduler_create_edit_form.feature` lines 6-17
- **Scenario**: "A user with rebate rights can see the Dividend and Rebates in the dropdown" (@US11933-1)
- **Step Definition**: `ReportsSchedulerSteps.groovy` lines 44-58 - Form field entry methods
- **Page Object**: `ReportRequestsPage.groovy` lines 168-171 - `clickCreateNewReport()`
- **Form Fields**: Report name, report type, report format, frequency, perspective, enabled status
- **Tags**: `@US11933`, `@US11933-1`, `@regression01_026`, `@US12568`

**Deliverables**:
- Create scheduled report form implementation
- Field validation and error handling
- Dynamic dropdown population based on user rights
- Form submission and success messaging

---

#### **Task 2.2: Report Type Selection & Configuration**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement report type selection with dynamic form fields based on selected report type.

**Legacy References**:
- **Report Types**: From various YAML files
  - Dividend Accrual (`US11525-1.yaml`)
  - Fund Company (`US12157-1.yaml`)
  - T+ Comprehensive Report (`US13264-1.yaml`)
- **Dynamic Fields**: `ReportRequestsPage.groovy` lines 240-253 - Report period selection
- **Conditional Logic**: `ReportRequestsPage.groovy` lines 455-461 - FICA deposit disclaimer
- **User Rights**: `report_scheduler_create_edit_form.feature` lines 19-25 - Rights-based dropdown filtering

**Deliverables**:
- Dynamic report type selection
- Conditional field display based on report type
- User rights-based field filtering
- Report-specific configuration options

---

#### **Task 2.3: Perspective & Entity Selection**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement perspective selection (Accounts/Entities/Fund Companies) with multi-select functionality for specific items.

**Legacy References**:
- **Page Object**: `ReportRequestsPage.groovy` lines 529-545 - `selectPrefixedSchedulerSpecifics()`
- **Multi-Select**: `ReportRequestsPage.groovy` lines 473-476 - `getMultiSelectMatcher()`
- **Perspectives**: Accounts (`accountIds`), Entities (`entityNames`), Fund Companies (`fundCoNames`)
- **Test Data**: Account IDs like '752-48680', '613-48581' from `US11525-1.yaml`
- **Clear Functionality**: `ReportRequestsPage.groovy` lines 547-559 - Clear selection methods

**Deliverables**:
- Perspective selection dropdown
- Multi-select components for accounts/entities/fund companies
- Search and filter functionality within selectors
- Clear and reset selection capabilities

---

#### **Task 2.4: Report Format & Scheduling Options**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement report format selection, currency options, page size, and scheduling frequency configuration.

**Legacy References**:
- **Format Options**: XLS, PDF from various YAML files
- **Currency**: USD, EUR, GBP from test data
- **Page Size**: LTR, A4 options
- **Frequencies**: Daily, Weekly, Monthly, Quarterly
- **Page Object**: `ReportRequestsPage.groovy` lines 315-329 - Currency and page size validation
- **Scheduling**: `ReportRequestsPage.groovy` lines 435-441 - Report period selection

**Deliverables**:
- Format selection dropdown (XLS, PDF)
- Currency selection with validation
- Page size configuration options
- Frequency scheduling interface

---

### **Phase 3: Multi-Report Scheduler Functionality (Week 2-3 - 4 days)**

#### **Task 3.1: Multi-Report Group Creation**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement multi-report scheduler functionality allowing users to create groups of related reports with shared scheduling.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/reports/multi_report_scheduler_create_edit.feature` lines 7-19
- **Scenario**: "User can save a new multi sched report" (@US17561-1)
- **Test Data**: `selenium3/testFiles/reportScheduler/schedulerData/US17561-1.yaml`
- **Step Definition**: `ReportsSchedulerSteps.groovy` lines 60-94 - Multi-report data entry
- **Page Object**: `ReportRequestsPage.groovy` lines 173-189 - Multi-report name and frequency
- **Tags**: `@US17561`, `@US17561-1`, `@tp-77`, `@lastOfMonthFailure`, `@regression03_010`

**Deliverables**:
- Multi-report group creation interface
- Shared frequency and scheduling configuration
- Group naming and description functionality
- Individual report management within groups

---

#### **Task 3.2: Individual Report Management**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement functionality to add, edit, and remove individual reports within a multi-report group.

**Legacy References**:
- **Page Object**: `ReportRequestsPage.groovy` lines 187-289 - Individual report methods
  - `clickAddIndividualReport()`, `removeIndividualScheduledReport()`
  - `enterIndividualReportName()`, `selectIndividualReportType()`
  - `selectIndividualReportFormat()`, `selectIndividualReportPerspective()`
- **Dynamic Sections**: `ReportRequestsPage.groovy` lines 195-197 - `individualReportSectionExists()`
- **Index-based Management**: `ReportRequestsPage.groovy` lines 602-604 - `getIndividualReportIndex()`

**Deliverables**:
- Add/remove individual reports within groups
- Individual report configuration forms
- Dynamic form sections for multiple reports
- Report ordering and management interface

---

#### **Task 3.3: Multi-Report Editing & Updates**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement editing functionality for existing multi-report groups including adding/removing reports and updating configurations.

**Legacy References**:
- **Feature File**: `multi_report_scheduler_create_edit.feature` lines 21-36
- **Scenario**: "User can edit a multi sched report" (@US17723-1)
- **Test Data**: `US17723-1a.yaml`, `US17723-1b.yaml` (before/after edit states)
- **Page Object**: `ReportRequestsPage.groovy` lines 606-620 - Edit functionality
- **Step Definition**: `ReportsSchedulerSteps.groovy` lines 246-252 - Edit report methods
- **Tags**: `@US17723`, `@US17723-1`, `@tp-77`, `@regression03_010`

**Deliverables**:
- Edit existing multi-report groups
- Update group and individual report settings
- Remove reports from existing groups
- Validation for report name conflicts

---

#### **Task 3.4: Multi-Report Summary & Validation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement summary table functionality for multi-report groups with expansion, validation, and status management.

**Legacy References**:
- **Page Object**: `ReportRequestsPage.groovy` lines 371-405 - Multi-report summary validation
- **Expansion Logic**: `ReportRequestsPage.groovy` lines 385-393 - `checkSchedReportMatchers()`
- **Summary Table**: `ReportRequestsPage.groovy` lines 395-405 - `getMultiScheduledReportSummaryRowMatcher()`
- **Step Definition**: `ReportsSchedulerSteps.groovy` lines 224-232 - Summary table verification

**Deliverables**:
- Multi-report summary table with expansion
- Group-level status and configuration display
- Individual report details within groups
- Summary validation and error handling

---

### **Phase 4: Report Types & Perspectives (Week 3-4 - 4 days)**

#### **Task 4.1: Dividend Accrual Reports**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement Dividend Accrual report type with specific configuration options and validation.

**Legacy References**:
- **Test Data**: `selenium3/testFiles/reportScheduler/schedulerData/US11525-1.yaml`
- **Report Type**: 'Dividend Accrual'
- **Supported Formats**: XLS, PDF
- **Perspectives**: Accounts, Entities
- **Special Features**: FICA deposit disclaimer, rebate rights validation
- **Feature Files**: `report_scheduler_create_edit_form.feature`, `custody_dividend_accrual_report_support.feature`

**Deliverables**:
- Dividend Accrual report configuration
- FICA-specific validation and disclaimers
- Rebate rights integration
- Account/Entity perspective support

---

#### **Task 4.2: Fund Company Reports**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement Fund Company report type with fund company selection and account/entity perspectives.

**Legacy References**:
- **Test Data**: `selenium3/testFiles/reportScheduler/schedulerData/US12157-1.yaml`, `US12157-2.yaml`
- **Report Type**: 'Fund Company'
- **Fund Companies**: 'Aviva Investors', 'BlackRock Liquidity Funds'
- **Perspectives**: Accounts (`752-00812`, `613-09302`), Entities
- **Feature File**: `report_scheduler_general.feature` lines 30-54
- **Tags**: `@US12157`, `@US12157-1`, `@US12157-2`, `@regression03_009`, `@US12568`

**Deliverables**:
- Fund Company report configuration
- Fund company multi-select functionality
- Account and entity perspective support
- Format restrictions (no PDF for fund company reports)

---

#### **Task 4.3: T+ Comprehensive Reports**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement T+ (Transparency Plus) Comprehensive report type with specialized configuration options.

**Legacy References**:
- **Test Data**: `selenium3/testFiles/reportScheduler/schedulerData/US13264-1.yaml`
- **Report Type**: 'T+ Comprehensive Report'
- **Currency Options**: '$USD', EUR, GBP
- **Page Size**: 'LTR', A4
- **Perspectives**: Accounts (`752-13264`, `752-23264`, `13264FICA01`)
- **Feature Files**: `report_runner_t_plus.feature`, `transparency_plus.feature`
- **Tags**: `@US13264`, `@US13264-1`, `@regression04_053`, `@transparencyPlus`, `@tplusReports`

**Deliverables**:
- T+ Comprehensive report configuration
- Currency and page size options
- T+ specific account validation
- Integration with Transparency Plus functionality

---

#### **Task 4.4: Dashboard Reports**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement Dashboard report type with view selection and current period reporting.

**Legacy References**:
- **Page Object**: `ReportRequestsPage.groovy` lines 443-453 - Dashboard view selection
- **Dashboard Views**: Various view options from test data
- **Report Period**: Always "Current" for dashboard reports
- **No Expansion**: `ReportRequestsPage.groovy` lines 411-416 - Dashboard reports don't expand
- **Step Definition**: `ReportsSchedulerSteps.groovy` lines 52-54 - Dashboard view selection

**Deliverables**:
- Dashboard report configuration
- Dashboard view selection dropdown
- Current period validation
- Non-expandable summary table entries

---

### **Phase 5: Email Configuration & Management (Week 4-5 - 3 days)**

#### **Task 5.1: Email Recipients Selection**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement email recipient selection with multi-select functionality and email validation.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/reports/report_scheduler_emails.feature` lines 6-17
- **Page Object**: `ReportRequestsPage.groovy` lines 478-527 - Email recipient methods
- **Multi-Select**: `ReportRequestsPage.groovy` lines 478-488 - `selectEmailRecipients()`
- **Validation**: `ReportRequestsPage.groovy` lines 504-520 - Email existence validation
- **Clear Functionality**: `ReportRequestsPage.groovy` lines 522-527 - `clearEmailRecipients()`
- **Tags**: `@US11711`, `@US11711-1`, `@regression03_029`, `@US12568`

**Deliverables**:
- Email recipient multi-select component
- Email address validation
- Recipient search and filtering
- Clear and reset recipient selections

---

#### **Task 5.2: Custom Email Configuration**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement custom email text configuration with rich text editor and email template management.

**Legacy References**:
- **Page Object**: `ReportRequestsPage.groovy` lines 490-502 - Custom email text methods
- **Rich Text Editor**: `ReportRequestsPage.groovy` lines 493-496 - Quill editor integration
- **Checkbox Control**: `ReportRequestsPage.groovy` lines 499-502 - Custom email checkbox
- **Validation**: `ReportRequestsPage.groovy` lines 568-583 - Custom email verification
- **Test Data**: Custom email scenarios in scheduler YAML files

**Deliverables**:
- Custom email text editor integration
- Email template functionality
- Custom email checkbox control
- Email preview capabilities

---

#### **Task 5.3: Email Scheduling & Delivery Options**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement email scheduling options and delivery configuration for scheduled reports.

**Legacy References**:
- **Feature File**: `report_scheduler_emails.feature` lines 32-56
- **Scenario**: "User can save scheduled report emails, db table is populated correctly" (@US14767-1)
- **Email Checkbox**: `ReportRequestsPage.groovy` lines 468-471 - `selectSchedulerShouldEmail()`
- **Database Integration**: Email recipient storage in `SCHED_REPORT_EMAIL` table
- **Test Data**: `US14767-1a.yaml`, `US14767-1b.yaml`
- **Tags**: `@US14767`, `@US14767-1`, `@regression01_044`, `@tp-550`

**Deliverables**:
- Email scheduling configuration
- Email delivery options (immediate, scheduled)
- Email notification settings
- Integration with report generation workflow

---

### **Phase 6: Report Status & Request Management (Week 5-6 - 3 days)**

#### **Task 6.1: Report Request Status Display**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement report request status display with refresh functionality and status filtering.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/reports/report_status.feature` lines 7-23
- **Page Object**: `ReportRequestsPage.groovy` lines 40-52 - `waitForReportToBeReady()`
- **Status Types**: Ready, AwaitingDateTransitions, No Available Balances, Processing
- **Refresh Button**: `ReportRequestsPage.groovy` lines 70-72 - `refreshButtonIsVisible()`
- **Status Validation**: `ReportRequestsPage.groovy` lines 97-113 - `validateReportRequestsRow()`
- **Tags**: `@US12488`, `@US12488-1`, `@reportStatus`, `@reportRunner`, `@scheduledReports`

**Deliverables**:
- Report status display table
- Real-time status refresh functionality
- Status filtering and search capabilities
- Status-based actions (download, retry, cancel)

---

#### **Task 6.2: Report Request Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement report request management including download links, file management, and request history.

**Legacy References**:
- **Page Object**: `ReportRequestsPage.groovy` lines 66-68 - `getReportUrl()`
- **File Management**: `ReportRequestsPage.groovy` lines 74-95 - Report request validation
- **Headers**: REQUEST DATE, REPORT TYPE, FILE NAME, STATUS
- **Download Links**: Direct file access for ready reports
- **History**: 31-day automatic deletion notice

**Deliverables**:
- Report download functionality
- File management and cleanup
- Request history tracking
- Bulk operations for report requests

---

#### **Task 6.3: Report Request Filtering & Search**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement filtering and search functionality for report requests with date range and status filters.

**Legacy References**:
- **Status Filtering**: Various status types from test scenarios
- **Date Range**: Automatic 31-day retention from `ReportRequestsPage.groovy` lines 82-94
- **Report Type Filtering**: Different report types (Dividend Accrual, Fund Company, T+)
- **User-Specific**: `ReportRequestsPage.groovy` lines 85-95 - Customer-specific validation

**Deliverables**:
- Advanced filtering interface
- Date range selection
- Report type and status filters
- Search functionality across report requests

---

### **Phase 7: Admin Interface & Advanced Features (Week 6-7 - 4 days)**

#### **Task 7.1: Admin Reports Interface**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement admin-specific reports interface with customer-specific report management.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/admin/customerConsole/reports/reports_popup_admin.feature`
- **Step Definition**: `ReportsSchedulerSteps.groovy` lines 26-28 - Admin reports popup
- **Customer-Specific**: `ReportRequestsPage.groovy` lines 32-38 - Customer ID-based constructor
- **Admin Rights**: Different report types available to admin users
- **Customer Selection**: Admin can manage reports for specific customers

**Deliverables**:
- Admin reports management interface
- Customer selection for report management
- Admin-specific report types and options
- Bulk report operations for administrators

---

#### **Task 7.2: User Rights Integration**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement user rights audit reports and permissions-based report access.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/userRIghts/user_rights.feature` lines 5-15
- **Report Types**: User Rights Audit Report
- **Formats**: PDF, XLS (XLSX)
- **Direct Download**: `user_rights.feature` lines 8-9, 14-15
- **Validation**: File type validation for downloaded reports
- **Tags**: `@US7583`, `@US7583-2`, `@US7628`, `@US7628-3`, `@regression04_005`, `@regression03_028`

**Deliverables**:
- User rights audit report functionality
- Permissions-based report access control
- Direct download capabilities for audit reports
- User rights report validation and verification

---

#### **Task 7.3: Report Auto-Triggering & Scheduling**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement automated report triggering and advanced scheduling functionality.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/reports/report_scheduler_auto_trigger.feature`
- **Triggering Logic**: `ReportRequestsPage.groovy` lines 667-693 - `getNextRunExpectedString()`
- **Frequencies**: Daily, Weekly, Monthly, Quarterly scheduling
- **Time Zones**: Kiritimati time zone handling for scheduling
- **Next Run Calculation**: Complex date calculation for various frequencies

**Deliverables**:
- Automated report scheduling engine
- Next run time calculation and display
- Time zone handling for global scheduling
- Schedule validation and conflict resolution

---

#### **Task 7.4: Advanced Report Configuration**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced report configuration options including include all options, custom date ranges, and specialized settings.

**Legacy References**:
- **Include All Options**: `report_scheduler_general.feature` lines 56-135
- **Scenarios**: Include all accounts (@US13298-1), Include all entities (@US13298-2), Include all fund companies (@US13298-3)
- **Database Integration**: `INCLUDE_ALL_ACCOUNTS`, `INCLUDE_ALL_ENTITIES`, `INCLUDE_ALL_FUND_COMPANIES` flags
- **Dynamic Updates**: Rights-based automatic inclusion/exclusion
- **Tags**: `@US13298`, `@US13298-1`, `@US13298-2`, `@US13298-3`, `@regression01_039`

**Deliverables**:
- Include all accounts/entities/fund companies options
- Dynamic rights-based inclusion
- Custom date range selection
- Advanced configuration validation

---

### **Phase 8: Integration & End-to-End Testing (Week 7-8 - 4 days)**

#### **Task 8.1: End-to-End Report Workflows**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement comprehensive end-to-end testing for complete report workflows from creation to delivery.

**Legacy References**:
- **Complete Workflows**: Multiple feature files showing full report lifecycle
- **Integration Points**: Database validation, email delivery, file generation
- **Multi-Step Scenarios**: Create → Schedule → Generate → Deliver → Validate
- **Cross-Feature Integration**: Reports with matrix pages, user rights, admin functions

**Deliverables**:
- End-to-end workflow test suites
- Integration testing between report components
- Cross-feature compatibility validation
- Performance testing for report generation

---

#### **Task 8.2: Data Validation & Report Content**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement data validation for generated reports and content verification functionality.

**Legacy References**:
- **Report Content**: Various validation files in `testFiles/reportRunner/`
- **Data Accuracy**: Report content matches source data
- **Format Validation**: XLS, PDF format verification
- **Content Structure**: Headers, data rows, calculations validation

**Deliverables**:
- Report content validation utilities
- Data accuracy verification methods
- Format-specific validation logic
- Automated content comparison tools

---

#### **Task 8.3: Performance & Load Testing**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement performance testing for report generation and scheduler functionality.

**Legacy References**:
- **Load Testing**: `selenium3/src/test/resources/features/Other/tools/report_tests.feature`
- **Scenario**: "Validate a Dividend Accrual Report with all data present" (@accrualTest-1)
- **Large Data Sets**: Complex channel closing balances and fund rates setup
- **Performance Tags**: `@accrualTest`, `@neverGroup`

**Deliverables**:
- Performance test suites for report generation
- Load testing for scheduler functionality
- Response time validation
- Resource usage monitoring

---

#### **Task 8.4: Documentation & Migration Cleanup**
**Duration**: 1 day
**Story Points**: 2

**Description**: Complete documentation, code cleanup, and final migration validation.

**Legacy References**:
- **Complete Feature Coverage**: All positive scenarios from legacy feature files
- **Tag Mapping**: Legacy tags mapped to new test structure
- **Data Migration**: All test data successfully converted
- **Validation**: All legacy functionality replicated in new framework

**Deliverables**:
- Complete migration documentation
- Test coverage report comparing legacy vs new implementation
- Performance benchmarks and improvements
- Migration validation and sign-off

---

## Migration Timeline Summary

| **Week** | **Phase** | **Tasks** | **Story Points** | **Key Deliverables** |
|----------|-----------|-----------|------------------|---------------------|
| **1** | Foundation & Core Infrastructure | 4 tasks | 15 points | Enhanced popup, data models, form components, summary table |
| **1-2** | Basic Report Scheduler UI | 4 tasks | 16 points | Create form, report types, perspectives, formats & scheduling |
| **2-3** | Multi-Report Scheduler | 4 tasks | 18 points | Multi-report groups, individual management, editing, validation |
| **3-4** | Report Types & Perspectives | 4 tasks | 15 points | Dividend accrual, fund company, T+, dashboard reports |
| **4-5** | Email Configuration | 3 tasks | 10 points | Recipients, custom emails, scheduling & delivery |
| **5-6** | Report Status & Requests | 3 tasks | 11 points | Status display, request management, filtering & search |
| **6-7** | Admin Interface & Advanced | 4 tasks | 15 points | Admin interface, user rights, auto-triggering, advanced config |
| **7-8** | Integration & End-to-End | 4 tasks | 14 points | E2E workflows, data validation, performance, documentation |

**Total: 8 weeks, 30 tasks, 114 story points**

## Quality Assurance & Testing Strategy

### **Test Data Migration**
- **Legacy YAML Files**: 85+ scheduler configuration files
- **Report Types**: Dividend Accrual, Fund Company, T+ Comprehensive, Dashboard
- **User Scenarios**: Various user types with different rights and permissions
- **Data Validation**: All test data scenarios migrated and validated

### **Cross-Browser Compatibility**
- **Playwright Support**: Chrome, Firefox, Safari, Edge
- **Responsive Design**: Desktop and tablet form factors
- **Accessibility**: WCAG compliance for all form elements

### **Performance Requirements**
- **Form Response Time**: < 2 seconds for all form interactions
- **Report Generation**: Baseline performance matching legacy system
- **Concurrent Users**: Support for multiple simultaneous report creations

## Business Value & Risk Mitigation

### **Business Value**
- **Complete Report Functionality**: Full feature parity with legacy system
- **Enhanced User Experience**: Modern UI with improved usability
- **Better Maintainability**: TypeScript and Playwright framework benefits
- **Comprehensive Coverage**: All positive scenarios migrated and tested

### **Risk Mitigation**
- **Incremental Migration**: Phased approach allows for early validation
- **Legacy Reference**: Detailed mapping ensures no functionality is lost
- **Comprehensive Testing**: End-to-end validation of all workflows
- **Performance Validation**: Ensures no regression in report generation speed

### **Success Criteria**
- All positive report scenarios successfully migrated
- Performance matches or exceeds legacy system
- User acceptance testing passes for all report types
- Complete test coverage for all migrated functionality

---

**Migration Complexity**: VERY HIGH - Complex multi-report scheduler with extensive form validation, email integration, and multiple report types requiring careful attention to user rights, database integration, and automated scheduling systems.

