# Dashboard Test Migration Plan

## Executive Summary

This document provides a detailed breakdown of all tasks required to migrate **positive** (not negative/error condition testing) dashboard functionality test scenarios from the legacy `selenium3` project to the new `portal-tests` project. The migration covers comprehensive dashboard widget management, view persistence, templates, performance testing, and various widget types including Balances, Transparency, History, Compliance, and Tickets widgets.

## Dashboard Feature Analysis

### Current State Assessment

**Legacy Implementation:**
- **Feature Files Location**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/`
  - `dashboard_general.feature` - General dashboard functionality and persistence
  - `dashboard_views.feature` - View management (save/load/delete)
  - `dashboard_delete_views.feature` - View deletion functionality
  - `dashboard_export_data.feature` - Dashboard data export capabilities
  - `dashboard_matrix.feature` - Core dashboard matrix functionality
  - `dashboard_performance.feature` - Performance and load testing
  - **Widget-Specific Features**:
    - `widgets/dashboard_balances_widget.feature` - Balance widgets with contexts and currencies
    - `widgets/dashboard_transparency_widget.feature` - Transparency Plus integration
    - `widgets/dashboard_history_widget.feature` - Historical data widgets
    - `widgets/dashboard_compliance_widget.feature` - Compliance monitoring widgets
    - `widgets/dashboard_tickets_widget.feature` - Trade ticket widgets
  - **Template Features**:
    - `templates/dashboard_templates.feature` - Template management system
    - `templates/executive_dashboard_template.feature` - Executive dashboard layouts
    - `templates/performance_dashboard_template.feature` - Performance monitoring layouts
    - `templates/risk_management_dashboard_template.feature` - Risk management layouts
  - **API Integration Features**:
    - `widgetApis/dashboard_api_balance_by_widget.feature` - Balance API integration
    - `widgetApis/dashboard_api_compliance_widget.feature` - Compliance API integration
    - `widgetApis/dashboard_api_tickets_widget.feature` - Tickets API integration
    - `widgetApis/dashboard_api_transparency_widget.feature` - Transparency API integration
- **Additional Feature Files**:
  - `selenium3/src/test/resources/features/Other/tools/production/dashboard.feature` - Production dashboard testing
  - `selenium3/src/test/resources/features/Other/tools/dashboard/dashboard-load.feature` - Load testing scenarios
  - `selenium3/src/test/resources/features/Other/tools/salesDemo/dashboard.feature` - Sales demo scenarios
  - `selenium3/src/test/resources/features/mobile/mobile_views.feature` - Mobile dashboard views
- **Step Definitions**: 
  - `selenium3/src/test/groovy/steps/frontEnd/dashboard/DashboardSteps.groovy` (243 lines)
  - `selenium3/src/test/groovy/steps/frontEnd/dashboard/DashboardTemplatesSteps.groovy` (46 lines)
  - `selenium3/src/test/groovy/steps/mobile/MobileDashboardWidgetSteps.groovy` (50 lines)
  - `selenium3/src/test/groovy/steps/mobile/MobileDashboardViewSteps.groovy` (52 lines)
- **Page Objects**: `selenium3/src/main/groovy/pages/frontend/DashboardMatrixPage.groovy` (1,200+ lines of comprehensive functionality)
- **Test Data Location**: `selenium3/testFiles/dashboard/`
  - **API Data**: `api/` subdirectory with JSON validation files
    - `balanceby/US14161-102.json` - Balance widget API responses
    - `compliance/US14161-2.json` - Compliance widget API responses  
    - `transparency/US14085-2.json` - Transparency widget API responses (347 lines)
  - **Export Data**: `exportData/` subdirectory with CSV validation files
    - `US11981-1.csv`, `US11981-2.csv`, `US11981-3.csv` - Dashboard export validation
- **Legacy Tags**: `@2gP`, `@frontend`, `@dashboard`, `@balanceWidget`, `@transparencyWidget`, `@historyWidget`, `@complianceWidget`, `@ticketWidget`, `@dashboardTemplates`, `@dashboardLoadTest`, `@prodDash`, `@prodDemoDash`, `@generalDriver`, `@tradeCreator`, `@regression04_035`, `@regression04_037`, `@regression04_005`, `@regression03_026`, `@regression02_055`, `@regression04_048`, `@regression04_029`, `@regression01_002`, `@regression04_018`

**New Implementation Status:**
- **Location**: `portal-tests/src/page/customer/dashboardPage.ts`
- **Current State**: Well-developed page object (101 lines) with good foundation
- **Widget Support**: Basic widget classes implemented
  - `portal-tests/src/page/customer/widgets/widget.ts` (67 lines) - Base widget functionality
  - `portal-tests/src/page/customer/widgets/balanceWidget.ts` (21 lines) - Balance widget specialization
  - `portal-tests/src/page/customer/widgets/transparencyWidget.ts` (74 lines) - Transparency widget with advanced features
- **Test Coverage**: Several test files with comprehensive widget testing
  - `portal-tests/src/test/customer/dashboard/dashboardGeneral.spec.ts` - General dashboard tests (skipped)
  - `portal-tests/src/test/customer/dashboard/balanceWidget.spec.ts` - Balance widget tests (skipped)
  - `portal-tests/src/test/customer/dashboard/transparencyWidget.spec.ts` - Transparency widget tests (skipped)
- **Fixtures**: `portal-tests/src/fixture/customer/dashboardFixture.ts` - Test fixture setup

**Complexity Assessment**: **VERY HIGH** 
- **Reason**: Extensive widget ecosystem, complex iframe interactions, view persistence, template system, API integrations, performance testing, mobile support, and comprehensive data validation across multiple chart types and contexts.

---

## Migration Strategy & Scope

### **Scope Definition**
**Included**: All positive test scenarios for:
- Dashboard widget management (add, delete, update, reorder)
- Widget types (Balances, Transparency, History, Compliance, Tickets)
- View management (save, load, delete, persistence)
- Template system (Executive, Performance, Risk Management)
- Context switching (Account, Entity, Product, Sponsor, etc.)
- Currency and chart type management
- Data export functionality
- Performance and load testing
- API integration validation
- Mobile dashboard functionality

**Excluded**: 
- Negative test scenarios (invalid widget configurations, API failures)
- Database corruption scenarios
- Network connectivity issues during widget loading
- Memory leak and browser crash scenarios
- Complex multi-user concurrent editing conflicts

### **Migration Phases Overview**
1. **Phase 1**: Foundation & Core Infrastructure (Week 1 - 4 days)
2. **Phase 2**: Basic Widget Management (Week 1-2 - 4 days)
3. **Phase 3**: Balance Widget Implementation (Week 2-3 - 4 days)
4. **Phase 4**: Transparency Widget Implementation (Week 3-4 - 4 days)
5. **Phase 5**: History & Compliance Widgets (Week 4-5 - 4 days)
6. **Phase 6**: Tickets Widget & Trade Integration (Week 5-6 - 3 days)
7. **Phase 7**: View Management & Persistence (Week 6-7 - 4 days)
8. **Phase 8**: Template System & Advanced Features (Week 7-8 - 4 days)
9. **Phase 9**: Performance, Mobile & API Integration (Week 8-9 - 4 days)
10. **Phase 10**: Export, Validation & Final Integration (Week 9-10 - 3 days)

**Total Estimated Duration**: 10 weeks (38 tasks)
**Total Story Points**: 150 points

---

## Detailed Migration Tasks

### **Phase 1: Foundation & Core Infrastructure (Week 1 - 4 days)**

#### **Task 1.1: Enhanced Dashboard Page & Frame Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Enhance the existing dashboard page with comprehensive iframe management, widget loading detection, and frame switching capabilities.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/dashboard_general.feature` lines 6-42
- **Scenario**: "Dashboard - Persist View - Maintained during session" (@US10027-1)
- **Page Object**: `DashboardMatrixPage.groovy` lines 27-65
  - `DASHBOARD_FRAME = "dashboard_frame"` - Frame identifier
  - `switchToDashboardFrame()` - Frame switching logic
  - `assertDashboardMatrixLoaded()` - Loading validation
- **Step Definition**: `DashboardSteps.groovy` lines 35-39 - Dashboard loading
- **Tags**: `@US10027`, `@US10027-1`, `@regression04_035`

**Deliverables**:
- Enhanced iframe management with robust frame switching
- Widget loading detection and validation
- Dashboard state management utilities
- Error handling for frame operations

---

#### **Task 1.2: Widget Data Models & Types**
**Duration**: 1 day
**Story Points**: 3

**Description**: Create comprehensive TypeScript data models for all widget types, configurations, and dashboard state management.

**Legacy References**:
- **Data Models**: Referenced in `DashboardSteps.groovy` lines 3-7
  - `DashboardData` - Widget configuration data
  - `DashboardViewManagerWarningData` - View management warnings
  - `WidgetFilterData` - Widget filtering options
  - `WidgetPosition` - Widget positioning data
- **Widget Types**: Balances, Transparency, History, Compliance, Tickets
- **Contexts**: Account, Entity, Product, Sponsor, Sponsor Domicile, Fund, etc.
- **Chart Types**: Bar, Pie, Donut, Tabular, Map
- **Currencies**: USD, EUR, GBP, JPY, CAD, AUD

**Deliverables**:
- TypeScript interfaces for all widget data structures
- Enum definitions for widget types, contexts, chart types
- Dashboard state management models
- Validation schemas for widget configurations

---

#### **Task 1.3: Widget Factory & Base Components**
**Duration**: 1 day
**Story Points**: 4

**Description**: Create widget factory system and enhanced base widget components with common functionality.

**Legacy References**:
- **Page Object**: `DashboardMatrixPage.groovy` lines 101-108 - Widget addition
- **Widget Management**: `DashboardMatrixPage.groovy` lines 141-154 - Widget deletion
- **Widget Validation**: `DashboardMatrixPage.groovy` lines 156-170 - Dashboard validation
- **Widget Types**: Various widget types from feature files

**Deliverables**:
- Widget factory for creating specialized widget instances
- Enhanced base widget class with common operations
- Widget lifecycle management (create, update, delete)
- Widget validation and state verification utilities

---

#### **Task 1.4: Dashboard View Management System**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive view management system for saving, loading, and managing dashboard configurations.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/dashboard_views.feature` lines 6-42
- **Scenario**: "Dashboard - Save View and Load View" (@US8799-1)
- **Page Object**: `DashboardMatrixPage.groovy` lines 67-88
  - `saveView()` - View saving functionality
  - `loadView()` - View loading functionality
  - `validateDuplicateViewMessageDisplayed()` - Duplicate name validation
- **Step Definition**: `DashboardSteps.groovy` lines 95-99 - View loading
- **Tags**: `@US8799`, `@US8799-1`, `@regression04_037`

**Deliverables**:
- View save/load functionality
- View name validation and duplicate handling
- View persistence across browser sessions
- View management UI components

---

### **Phase 2: Basic Widget Management (Week 1-2 - 4 days)**

#### **Task 2.1: Widget Addition & Deletion System**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive widget addition and deletion system with drag-and-drop support and position management.

**Legacy References**:
- **Step Definition**: `DashboardSteps.groovy` lines 101-108 - Widget addition
  - `Given the following dashboard widgets are added:` with DataTable support
- **Widget Deletion**: `DashboardSteps.groovy` lines 141-154
  - `Given the following dashboard widgets are deleted:` and `Given all dashboard widgets are deleted`
- **Page Object**: `DashboardMatrixPage.groovy` widget management methods
- **Widget Types**: Balances, Transparency, History, Compliance, Tickets

**Deliverables**:
- Widget addition interface with type and context selection
- Bulk widget deletion functionality
- Widget positioning and reordering capabilities
- Widget count validation and management

---

#### **Task 2.2: Widget Context & Configuration Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement widget context switching and configuration management for all widget types.

**Legacy References**:
- **Context Types**: Account, Entity, Product, Sponsor, Sponsor Domicile, Fund
- **Step Definition**: `DashboardSteps.groovy` lines 172-200 - Widget updates
- **Widget Configuration**: Various context switching scenarios from feature files
- **Page Object**: Widget update and configuration methods

**Deliverables**:
- Context switching interface for all widget types
- Configuration persistence and validation
- Dynamic context loading based on user rights
- Context-specific data validation

---

#### **Task 2.3: Widget Validation & State Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive widget validation system and state management for dashboard consistency.

**Legacy References**:
- **Validation**: `DashboardSteps.groovy` lines 156-170 - Dashboard validation with DataTable
- **State Management**: Widget position, type, context, currency validation
- **Page Object**: `DashboardMatrixPage.groovy` validation methods
- **Expected States**: Various validation scenarios from feature files

**Deliverables**:
- Widget state validation utilities
- Dashboard consistency checking
- Widget configuration verification
- Automated state synchronization

---

#### **Task 2.4: Widget Interaction & Event Handling**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement widget interaction system including clicks, hovers, and event handling.

**Legacy References**:
- **Widget Interactions**: `DashboardSteps.groovy` lines 229-243 - Widget bar interactions
- **Mouse Events**: Hover, click, drag operations
- **Event Handling**: Widget-specific event responses
- **Page Object**: Interactive widget methods

**Deliverables**:
- Widget interaction event system
- Mouse event handling (hover, click, drag)
- Widget-specific interaction patterns
- Event validation and response handling

---

### **Phase 3: Balance Widget Implementation (Week 2-3 - 4 days)**

#### **Task 3.1: Balance Widget Core Functionality**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement core Balance widget functionality with context switching and currency management.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgets/dashboard_balances_widget.feature` lines 8-25
- **Scenario**: "Dashboard - Balances Widget - Change Context" (@US8400-1)
- **Test Data**: Context switching between Account and Entity
- **Page Object**: Balance-specific methods in `DashboardMatrixPage.groovy`
- **Step Definition**: `DashboardSteps.groovy` widget update methods
- **Tags**: `@US8400`, `@US8400-1`, `@regression04_035`, `@balanceWidget`

**Deliverables**:
- Balance widget with Account/Entity/Product contexts
- Context switching functionality
- Balance data display and validation
- Widget-specific configuration options

---

#### **Task 3.2: Balance Widget Currency Management**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement currency switching and multi-currency support for Balance widgets.

**Legacy References**:
- **Feature File**: `dashboard_balances_widget.feature` lines 27-44
- **Scenario**: "Dashboard - Balances Widget - Change Currency" (@US8400-2)
- **Currencies**: USD, CAD, EUR, GBP, JPY, AUD
- **Currency Switching**: Dynamic currency conversion and display
- **Tags**: `@US8400-2`, `@regression04_035`

**Deliverables**:
- Multi-currency support for Balance widgets
- Currency switching interface
- Exchange rate integration
- Currency-specific data formatting

---

#### **Task 3.3: Balance Widget Chart Types & Visualization**
**Duration**: 1 day
**Story Points**: 5

**Description**: Implement multiple chart types for Balance widgets including bar, pie, donut, and tabular views.

**Legacy References**:
- **Chart Types**: Bar, Pie, Donut, Tabular from various scenarios
- **Tabular View**: `dashboard_balances_widget.feature` lines 48-161 (@tp-1584-1)
- **Complex Data Setup**: Channel closing balances, fund rates, EOD prices
- **Data Validation**: Product Balances By Tabular widget validation
- **Tags**: `@tp-1584`, `@tp-1584-1`, `@tp-1690`, `@regression04_035`

**Deliverables**:
- Multiple chart type support (bar, pie, donut, tabular)
- Chart type switching functionality
- Complex data visualization capabilities
- Tabular view with detailed balance information

---

#### **Task 3.4: Balance Widget Advanced Features**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced Balance widget features including historical dates, exposure integration, and interactive elements.

**Legacy References**:
- **Historical Dates**: `dashboard_balances_widget.feature` lines 240-259 (@tp-2052-1)
- **Exposure Integration**: `dashboard_balances_widget.feature` lines 163-171 (@tp-1716-1)
- **Interactive Elements**: Widget resizing, date selection, exposure buttons
- **T+ Integration**: Transparency Plus exposure functionality
- **Tags**: `@tp-2052`, `@tp-1716`, `@regression04_005`

**Deliverables**:
- Historical date selection for balance data
- Transparency Plus exposure integration
- Interactive widget elements (resize, date picker)
- Advanced balance calculations and display

---

### **Phase 4: Transparency Widget Implementation (Week 3-4 - 4 days)**

#### **Task 4.1: Transparency Widget Core Implementation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement core Transparency widget functionality with sponsor and domicile contexts.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgets/dashboard_transparency_widget.feature` lines 10-31
- **Scenario**: "Dashboard - Transparency Widget - Add Sponsor" (@US11582-1)
- **Contexts**: Sponsor, Sponsor Domicile, Rating, Maturity, etc.
- **Test Data**: Complex fund and channel setup with transparency data
- **Tags**: `@US11522`, `@US11582`, `@US11582-1`, `@regression04_005`

**Deliverables**:
- Transparency widget with multiple contexts
- Sponsor and domicile data display
- Context-specific transparency calculations
- Integration with transparency data sources

---

#### **Task 4.2: Transparency Widget Chart Types & Visualization**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement multiple visualization types for Transparency widgets including bar charts and geographic maps.

**Legacy References**:
- **Chart Types**: Bar and Map visualizations
- **Geographic Data**: Country/region-based transparency mapping
- **Interactive Maps**: Click and hover functionality on geographic elements
- **Page Object**: Map interaction methods in `DashboardMatrixPage.groovy`

**Deliverables**:
- Bar chart visualization for transparency data
- Geographic map visualization
- Interactive map elements with country/region selection
- Chart type switching between bar and map views

---

#### **Task 4.3: Transparency Widget Advanced Features**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced Transparency widget features including portfolio percentage display, top limit controls, and result ordering.

**Legacy References**:
- **Advanced Features**: Portfolio percentage calculation and display
- **Top Limit Controls**: User-configurable result limiting
- **Result Ordering**: Sort by various transparency metrics
- **Interactive Elements**: Hover tooltips, click actions
- **API Integration**: Transparency API data validation

**Deliverables**:
- Portfolio percentage calculations and display
- Top limit controls for result filtering
- Result ordering and sorting capabilities
- Advanced interactive features and tooltips

---

#### **Task 4.4: Transparency Widget API Integration**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement Transparency widget API integration with comprehensive data validation.

**Legacy References**:
- **API Integration**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgetApis/dashboard_api_transparency_widget.feature`
- **Test Data**: `selenium3/testFiles/dashboard/api/transparency/US14085-2.json` (347 lines)
- **Data Structure**: Channel data with fund information, account details, entity data
- **Validation**: Comprehensive API response validation

**Deliverables**:
- Transparency API integration
- API response validation and error handling
- Data transformation from API to widget display
- Performance optimization for large datasets

---

### **Phase 5: History & Compliance Widgets (Week 4-5 - 4 days)**

#### **Task 5.1: History Widget Implementation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement History widget with EOD price tracking and historical data visualization.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgets/dashboard_history_widget.feature`
- **Historical Data**: EOD Price context and historical tracking
- **Time Series**: Historical data visualization over time
- **Data Sources**: Fund rates, EOD prices, historical balance data

**Deliverables**:
- History widget with EOD price context
- Time series data visualization
- Historical data range selection
- Integration with historical data sources

---

#### **Task 5.2: Compliance Widget Implementation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement Compliance widget with compliance monitoring and alert functionality.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgets/dashboard_compliance_widget.feature`
- **API Integration**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgetApis/dashboard_api_compliance_widget.feature`
- **Test Data**: `selenium3/testFiles/dashboard/api/compliance/US14161-2.json`
- **Compliance Monitoring**: Rule validation and compliance status tracking

**Deliverables**:
- Compliance widget with monitoring capabilities
- Compliance rule validation and status display
- Alert and notification functionality
- API integration for compliance data

---

#### **Task 5.3: Widget Performance Optimization**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement performance optimization for all widget types including lazy loading and data caching.

**Legacy References**:
- **Performance Testing**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/dashboard_performance.feature`
- **Load Testing**: Widget loading performance and stress testing
- **Memory Management**: Efficient widget lifecycle management
- **Data Caching**: Optimized data loading and caching strategies

**Deliverables**:
- Widget performance optimization
- Lazy loading implementation
- Data caching and memory management
- Performance monitoring and metrics

---

#### **Task 5.4: Widget Data Validation System**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive data validation system for all widget types with automated testing.

**Legacy References**:
- **Data Validation**: Various validation scenarios across all widget types
- **Test Data**: Extensive YAML and JSON validation files
- **Automated Validation**: Comprehensive data accuracy checking
- **Error Handling**: Graceful handling of data validation failures

**Deliverables**:
- Comprehensive widget data validation system
- Automated data accuracy verification
- Error handling and recovery mechanisms
- Validation reporting and logging

---

### **Phase 6: Tickets Widget & Trade Integration (Week 5-6 - 3 days)**

#### **Task 6.1: Tickets Widget Core Implementation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement Tickets widget with trade ticket display and management functionality.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgets/dashboard_tickets_widget.feature` lines 8-18
- **Scenario**: "Dashboard - Tickets Widget - Add widget only" (@US14823-1)
- **Contexts**: Submitted, Approved, Pending, etc.
- **Trade Integration**: Connection to trade ticket system
- **Tags**: `@US14823`, `@US14823-1`, `@dashboardTickets`, `@tradeCreator`, `@ticketWidget`, `@regression03_026`

**Deliverables**:
- Tickets widget with trade ticket display
- Multiple ticket status contexts
- Integration with trade ticket system
- Ticket filtering and management capabilities

---

#### **Task 6.2: Tickets Widget Compliance Integration**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement Tickets widget compliance checking and validation functionality.

**Legacy References**:
- **Feature File**: `dashboard_tickets_widget.feature` lines 20-30
- **Scenario**: "Dashboard - Tickets Widget - Compliance Check" (@US15362-1)
- **Compliance Validation**: Ticket compliance status checking
- **Test Data**: Complex ticket validation scenarios with multiple orders
- **Tags**: `@US15362`, `@US15362-1`, `@US15706`, `@regression02_055`

**Deliverables**:
- Tickets widget compliance checking
- Compliance status validation and display
- Integration with compliance monitoring system
- Automated compliance verification

---

#### **Task 6.3: Tickets Widget API Integration**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement Tickets widget API integration with comprehensive ticket data management.

**Legacy References**:
- **API Integration**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/widgetApis/dashboard_api_tickets_widget.feature`
- **Ticket Data**: Complex ticket information with order details
- **Real-time Updates**: Live ticket status updates
- **Performance**: Efficient handling of large ticket datasets

**Deliverables**:
- Tickets API integration
- Real-time ticket data updates
- Ticket data validation and error handling
- Performance optimization for large datasets

---

### **Phase 7: View Management & Persistence (Week 6-7 - 4 days)**

#### **Task 7.1: Advanced View Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement advanced view management features including view sharing, permissions, and advanced operations.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/dashboard_delete_views.feature`
- **View Operations**: Create, read, update, delete operations for dashboard views
- **View Sharing**: User-specific and shared view management
- **Permissions**: Role-based view access control

**Deliverables**:
- Advanced view CRUD operations
- View sharing and permissions system
- View categorization and organization
- Advanced view management interface

---

#### **Task 7.2: View Persistence & Session Management**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement robust view persistence across browser sessions and user navigation.

**Legacy References**:
- **Session Persistence**: `dashboard_general.feature` scenarios for view persistence
- **Navigation Persistence**: View state maintained during page navigation
- **Browser Storage**: Local storage and session management
- **State Recovery**: Automatic view restoration on login

**Deliverables**:
- Robust view persistence system
- Session state management
- Automatic view restoration
- Cross-browser compatibility for persistence

---

#### **Task 7.3: View Export & Import System**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement view export and import functionality for dashboard configuration sharing.

**Legacy References**:
- **Export Functionality**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/dashboard_export_data.feature`
- **Export Data**: `selenium3/testFiles/dashboard/exportData/` CSV files
- **Configuration Export**: Dashboard configuration export/import
- **Data Portability**: View sharing between users and environments

**Deliverables**:
- Dashboard view export functionality
- View import and configuration restoration
- Data format standardization
- Cross-platform view compatibility

---

#### **Task 7.4: View Validation & Error Handling**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement comprehensive view validation and error handling for dashboard configurations.

**Legacy References**:
- **Validation Scenarios**: Various view validation scenarios from feature files
- **Error Handling**: Graceful handling of invalid view configurations
- **Recovery Mechanisms**: Automatic recovery from view corruption
- **User Feedback**: Clear error messages and resolution guidance

**Deliverables**:
- View configuration validation system
- Error handling and recovery mechanisms
- User-friendly error messaging
- Automated view repair capabilities

---

### **Phase 8: Template System & Advanced Features (Week 7-8 - 4 days)**

#### **Task 8.1: Dashboard Template System**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive dashboard template system with predefined layouts and configurations.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/templates/dashboard_templates.feature` lines 7-17
- **Scenario**: "Modal in light mode" (@US16165-1)
- **Template Types**: Executive, Performance, Risk Management templates
- **Template Modal**: Template selection and application interface
- **Tags**: `@US16165`, `@US16165-1`, `@dashboardTemplates`, `@regression04_048`

**Deliverables**:
- Dashboard template system with predefined layouts
- Template selection modal interface
- Template application and customization
- Template validation and error handling

---

#### **Task 8.2: Executive Dashboard Template**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement Executive Dashboard template with executive-focused widgets and layout.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/templates/executive_dashboard_template.feature`
- **Executive Layout**: Executive-specific widget arrangements
- **Business Metrics**: Key performance indicators and executive dashboards
- **Template Customization**: Executive-specific customization options

**Deliverables**:
- Executive Dashboard template implementation
- Executive-focused widget configurations
- Business metrics integration
- Executive dashboard customization options

---

#### **Task 8.3: Performance & Risk Management Templates**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement Performance and Risk Management dashboard templates.

**Legacy References**:
- **Feature Files**: 
  - `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/templates/performance_dashboard_template.feature`
  - `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/templates/risk_management_dashboard_template.feature`
- **Performance Metrics**: Performance-focused widget configurations
- **Risk Management**: Risk monitoring and compliance dashboards
- **Specialized Layouts**: Template-specific widget arrangements

**Deliverables**:
- Performance Dashboard template
- Risk Management Dashboard template
- Specialized widget configurations for each template
- Template-specific validation and features

---

#### **Task 8.4: Template Management & Customization**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement template management system with customization and user-defined templates.

**Legacy References**:
- **Template Management**: Template CRUD operations
- **Customization**: User-specific template modifications
- **Template Sharing**: Organization-wide template sharing
- **Template Validation**: Template configuration validation

**Deliverables**:
- Template management interface
- Template customization capabilities
- User-defined template creation
- Template sharing and organization features

---

### **Phase 9: Performance, Mobile & API Integration (Week 8-9 - 4 days)**

#### **Task 9.1: Dashboard Performance Testing**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive performance testing for dashboard loading and widget rendering.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/dashboard_performance.feature`
- **Load Testing**: `selenium3/src/test/resources/features/Other/tools/dashboard/dashboard-load.feature`
- **Performance Metrics**: Widget loading times, rendering performance
- **Stress Testing**: Multiple widgets and concurrent users
- **Tags**: `@dashboardLoadTest`, `@neverGroup`

**Deliverables**:
- Dashboard performance testing suite
- Widget loading performance optimization
- Stress testing capabilities
- Performance monitoring and reporting

---

#### **Task 9.2: Mobile Dashboard Implementation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement mobile dashboard functionality with responsive design and touch interactions.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/mobile/mobile_views.feature`
- **Mobile Steps**: `selenium3/src/test/groovy/steps/mobile/MobileDashboardWidgetSteps.groovy` (50 lines)
- **Mobile Views**: `selenium3/src/test/groovy/steps/mobile/MobileDashboardViewSteps.groovy` (52 lines)
- **Touch Interactions**: Mobile-specific widget interactions

**Deliverables**:
- Mobile-responsive dashboard interface
- Touch-optimized widget interactions
- Mobile-specific view management
- Cross-device compatibility testing

---

#### **Task 9.3: Production Dashboard Features**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement production-specific dashboard features and monitoring capabilities.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/Other/tools/production/dashboard.feature` lines 5-11
- **Scenario**: "Dashboard - Loads in Production" (@prodDash-01)
- **Production Monitoring**: Production dashboard health checks
- **Multi-threaded Testing**: Production load testing scenarios
- **Tags**: `@prodDash`, `@prodDemoDash`, `@generalDriver`, `@beatDownProd`

**Deliverables**:
- Production dashboard monitoring
- Health check capabilities
- Production-specific optimizations
- Load testing for production environments

---

#### **Task 9.4: API Integration & Data Management**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive API integration for all widget types with data management and caching.

**Legacy References**:
- **API Features**: All `widgetApis/` feature files
- **API Data**: JSON validation files in `selenium3/testFiles/dashboard/api/`
- **Data Management**: Efficient API data handling and caching
- **Error Handling**: Robust API error handling and recovery

**Deliverables**:
- Comprehensive API integration for all widgets
- Data caching and management system
- API error handling and recovery
- Performance optimization for API calls

---

### **Phase 10: Export, Validation & Final Integration (Week 9-10 - 3 days)**

#### **Task 10.1: Dashboard Export System**
**Duration**: 1 day
**Story Points**: 3

**Description**: Implement comprehensive dashboard export functionality with multiple formats and data validation.

**Legacy References**:
- **Feature File**: `selenium3/src/test/resources/features/frontEnd/dashboardMatrix/dashboard_export_data.feature`
- **Export Data**: CSV validation files in `selenium3/testFiles/dashboard/exportData/`
- **Export Formats**: CSV, PDF, Excel export capabilities
- **Data Validation**: Export data accuracy verification

**Deliverables**:
- Multi-format dashboard export functionality
- Export data validation and verification
- Batch export capabilities
- Export scheduling and automation

---

#### **Task 10.2: Comprehensive Data Validation**
**Duration**: 1 day
**Story Points**: 4

**Description**: Implement comprehensive data validation system for all dashboard components with automated testing.

**Legacy References**:
- **Validation Data**: Extensive JSON and CSV validation files
- **Data Accuracy**: Cross-validation with source systems
- **Automated Testing**: Comprehensive validation test suites
- **Error Reporting**: Detailed validation error reporting

**Deliverables**:
- Comprehensive dashboard data validation system
- Automated validation test suites
- Data accuracy verification tools
- Validation reporting and analytics

---

#### **Task 10.3: Final Integration & End-to-End Testing**
**Duration**: 1 day
**Story Points**: 4

**Description**: Complete final integration testing and end-to-end validation of all dashboard functionality.

**Legacy References**:
- **Integration Testing**: Cross-component integration validation
- **End-to-End Scenarios**: Complete user workflow testing
- **Cross-Browser Testing**: Multi-browser compatibility validation
- **Performance Validation**: Final performance optimization and testing

**Deliverables**:
- Complete end-to-end test suites
- Cross-browser compatibility validation
- Performance benchmarking and optimization
- Final integration validation and sign-off

---

## Migration Timeline Summary

| **Week** | **Phase** | **Tasks** | **Story Points** | **Key Deliverables** |
|----------|-----------|-----------|------------------|---------------------|
| **1** | Foundation & Core Infrastructure | 4 tasks | 15 points | Enhanced dashboard page, data models, widget factory, view management |
| **1-2** | Basic Widget Management | 4 tasks | 15 points | Widget addition/deletion, context management, validation, interactions |
| **2-3** | Balance Widget Implementation | 4 tasks | 16 points | Core balance functionality, currency management, chart types, advanced features |
| **3-4** | Transparency Widget Implementation | 4 tasks | 15 points | Core transparency functionality, chart types, advanced features, API integration |
| **4-5** | History & Compliance Widgets | 4 tasks | 15 points | History widget, compliance widget, performance optimization, data validation |
| **5-6** | Tickets Widget & Trade Integration | 3 tasks | 11 points | Tickets widget core, compliance integration, API integration |
| **6-7** | View Management & Persistence | 4 tasks | 14 points | Advanced view management, persistence, export/import, validation |
| **7-8** | Template System & Advanced Features | 4 tasks | 15 points | Template system, executive template, performance/risk templates, management |
| **8-9** | Performance, Mobile & API Integration | 4 tasks | 15 points | Performance testing, mobile implementation, production features, API integration |
| **9-10** | Export, Validation & Final Integration | 3 tasks | 11 points | Export system, data validation, final integration testing |

**Total: 10 weeks, 38 tasks, 142 story points**

## Quality Assurance & Testing Strategy

### **Test Data Migration**
- **API Data**: JSON validation files for all widget types
- **Export Data**: CSV validation files for dashboard exports
- **Complex Scenarios**: Multi-widget configurations with extensive data setups
- **Performance Data**: Load testing scenarios with multiple concurrent users

### **Cross-Browser & Device Compatibility**
- **Desktop Browsers**: Chrome, Firefox, Safari, Edge
- **Mobile Devices**: iOS Safari, Android Chrome
- **Responsive Design**: Tablet and mobile form factors
- **Touch Interactions**: Mobile-optimized widget interactions

### **Performance Requirements**
- **Widget Loading**: < 3 seconds for individual widgets
- **Dashboard Loading**: < 5 seconds for complete dashboard with 6+ widgets
- **API Response**: < 2 seconds for widget data loading
- **Export Generation**: < 10 seconds for dashboard exports

## Business Value & Risk Mitigation

### **Business Value**
- **Complete Dashboard Functionality**: Full feature parity with legacy system
- **Enhanced User Experience**: Modern, responsive dashboard interface
- **Improved Performance**: Optimized widget loading and rendering
- **Mobile Support**: Full mobile dashboard functionality
- **Advanced Analytics**: Enhanced data visualization and export capabilities

### **Risk Mitigation**
- **Phased Migration**: Incremental delivery allows for early validation
- **Comprehensive Testing**: End-to-end validation of all dashboard workflows
- **Performance Monitoring**: Continuous performance optimization and validation
- **Legacy Reference**: Detailed mapping ensures no functionality is lost

### **Success Criteria**
- All positive dashboard scenarios successfully migrated
- Performance meets or exceeds legacy system benchmarks
- Mobile functionality fully operational
- User acceptance testing passes for all widget types and templates
- Complete test coverage for all migrated dashboard functionality

---

**Migration Complexity**: VERY HIGH - Extensive widget ecosystem with complex iframe interactions, comprehensive view management, template system, API integrations, mobile support, and performance optimization requirements across multiple chart types and data visualization contexts.

