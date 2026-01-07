# 2gP Application Test Analysis Report

## Summary Statistics

- **Total Test Files**: 1,143
- **Total Tests**: 11,102

## Test Categories Overview

| Category | Files | Tests | Average Tests/File |
|----------|-------|-------|-------------------|
| Js Unit Tests | 109 | 737 | 6.8 |
| Groovy Unit Tests | 189 | 2061 | 10.9 |
| Groovy Integration Tests | 41 | 124 | 3.0 |
| Admin Js Tests | 83 | 519 | 6.3 |
| Admin Groovy Unit Tests | 445 | 6127 | 13.8 |
| Admin Groovy Integration Tests | 276 | 1534 | 5.6 |
| **TOTAL** | **1143** | **11102** | **9.7** |

## Detailed Test Breakdown

### Js Unit Tests
- **Total Files**: 109
- **Total Tests**: 737

**Test Distribution by Directory:**
| Directory | Files | Tests |
|-----------|-------|-------|
| src/main/webapp/2gP/components/__tests__ | 2 | 7 |
| src/main/webapp/2gP/components/allocationProfiles | 4 | 19 |
| src/main/webapp/2gP/components/allocationProfiles/profilesList | 4 | 13 |
| src/main/webapp/2gP/components/compliance/__tests__ | 10 | 21 |
| src/main/webapp/2gP/components/compliance/wizard/__tests__ | 8 | 53 |
| src/main/webapp/2gP/components/contact/__tests__ | 1 | 13 |
| src/main/webapp/2gP/components/customeruseradmin/__tests__ | 16 | 127 |
| src/main/webapp/2gP/components/dataconsent/__tests__ | 1 | 11 |
| src/main/webapp/2gP/components/directSecurities | 1 | 2 |
| src/main/webapp/2gP/components/directSecurities/txport | 2 | 23 |
| src/main/webapp/2gP/components/externaluserdataconsent/_tests_ | 1 | 1 |
| src/main/webapp/2gP/components/mainbanner/__tests__ | 1 | 5 |
| src/main/webapp/2gP/components/mainbanner/buttons/__tests__ | 1 | 2 |
| src/main/webapp/2gP/components/mainbanner/menus/__tests__ | 1 | 2 |
| src/main/webapp/2gP/components/managerebates/__tests__ | 2 | 14 |
| ... and 11 more directories | | |

**Sample Test Files:**
  - `src/main/webapp/2gP/components/externaluserdataconsent/_tests_/ExternalUserDataConsent.test.js` (1 tests)
    - ExternalUserDataConsent render
  - `src/main/webapp/2gP/components/contact/__tests__/Contact.test.js` (13 tests)
    - Contact bannerLogoUrl
    - Contact backgroundColor
    - Contact disabledSubmit initial create is always false
  - `src/main/webapp/2gP/components/password/__tests__/ForgotPasswordMaxAttempts.test.js` (1 tests)
    - onClick
  - `src/main/webapp/2gP/components/password/__tests__/ForgotPasswordSuccessPage.test.js` (1 tests)
    - sending page is visible
  - `src/main/webapp/2gP/components/password/__tests__/ForgotPasswordFormInput.test.js` (1 tests)
    - clickShowHide
  - `src/main/webapp/2gP/components/password/__tests__/SetPasswordAssistance.test.js` (1 tests)
    - onClick
  - `src/main/webapp/2gP/components/password/__tests__/ForgotPassword.test.js` (7 tests)
    - default state
    - attemptSecurityPrompt no success
    - attemptSecurityPrompt success
  - `src/main/webapp/2gP/components/password/__tests__/SetPassword.test.js` (32 tests)
    - default state
    - isLegitUser
    - isLegitToken
  - `src/main/webapp/2gP/components/dataconsent/__tests__/DataConsent.test.js` (11 tests)
    - DataConsent getParams
    - DataConsent getParams no params
    - DataConsent defaults
  - `src/main/webapp/2gP/components/managerebates/__tests__/ManageRebates.test.js` (2 tests)
    - ManageRebates constructor
    - ManageRebates fetchManageRebatesData changes state.rowData
  - ... and 99 more test files

### Groovy Unit Tests
- **Total Files**: 189
- **Total Tests**: 2061

**Test Distribution by Directory:**
| Directory | Files | Tests |
|-----------|-------|-------|
| src/test/groovy/accountHistory | 1 | 19 |
| src/test/groovy/aclprotected | 1 | 29 |
| src/test/groovy/auto/pay | 4 | 70 |
| src/test/groovy/auto/verify | 1 | 24 |
| src/test/groovy/channel | 2 | 55 |
| src/test/groovy/compliance | 1 | 4 |
| src/test/groovy/config/activemq | 4 | 28 |
| src/test/groovy/config/cutoff | 4 | 12 |
| src/test/groovy/config/demanddeposit | 1 | 1 |
| src/test/groovy/config/email | 4 | 22 |
| src/test/groovy/config/est | 4 | 12 |
| src/test/groovy/config/kubernetes | 1 | 3 |
| src/test/groovy/config/misc/stacktrace | 4 | 8 |
| src/test/groovy/config/okta | 4 | 72 |
| src/test/groovy/config/saml | 4 | 9 |
| ... and 46 more directories | | |

**Sample Test Files:**
  - `src/test/groovy/viewmanager/ViewManagerControllerSpec.groovy` - ViewManagerControllerSpec (6 tests)
  - `src/test/groovy/externaluserdataconsent/ExternalUserDataConsentControllerSpec.groovy` - ExternalUserDataConsentControllerSpec (1 tests)
  - `src/test/groovy/dataConsent/DataConsentControllerSpec.groovy` - DataConsentControllerSpec (2 tests)
  - `src/test/groovy/dataConsent/DataConsentServiceSpec.groovy` - DataConsentServiceSpec (1 tests)
  - `src/test/groovy/portal/BannerControllerSpec.groovy` - BannerControllerSpec (3 tests)
  - `src/test/groovy/portal/BannerServiceSpec.groovy` - BannerServiceSpec (4 tests)
  - `src/test/groovy/portal/ContactControllerSpec.groovy` - ContactControllerSpec (1 tests)
  - `src/test/groovy/portal/IcdPortalInterceptorSpec.groovy` - IcdPortalInterceptorSpec (15 tests)
  - `src/test/groovy/portal/UrlMappingsSpec.groovy` - UrlMappingsSpec (0 tests)
  - `src/test/groovy/core/TradeStates_DualAuthorizationAndApprovalRequiredPolicy_ComponentSpec.groovy` - TradeStates_DualAuthorizationAndApprovalRequiredPolicy_ComponentSpec (0 tests)
  - ... and 179 more test files

### Groovy Integration Tests
- **Total Files**: 41
- **Total Tests**: 124

**Test Distribution by Directory:**
| Directory | Files | Tests |
|-----------|-------|-------|
| src/integration-test/groovy/abc | 1 | 1 |
| src/integration-test/groovy/aclprotected | 1 | 3 |
| src/integration-test/groovy/compliance | 10 | 29 |
| src/integration-test/groovy/core | 2 | 2 |
| src/integration-test/groovy/dashboard | 1 | 1 |
| src/integration-test/groovy/event/bombardier | 1 | 5 |
| src/integration-test/groovy/event/transformer/ticket/approved | 1 | 22 |
| src/integration-test/groovy/externaluser | 1 | 2 |
| src/integration-test/groovy/fundmatrix | 10 | 13 |
| src/integration-test/groovy/fundmatrix/report | 1 | 1 |
| src/integration-test/groovy/integration | 1 | 1 |
| src/integration-test/groovy/login | 1 | 3 |
| src/integration-test/groovy/matrix | 1 | 6 |
| src/integration-test/groovy/meta | 1 | 0 |
| src/integration-test/groovy/portaluser | 2 | 9 |
| ... and 4 more directories | | |

**Sample Test Files:**
  - `src/integration-test/groovy/abc/EasyPortalSpec.groovy` - EasyPortalSpec (1 tests)
  - `src/integration-test/groovy/core/TradeTicketServiceIntegrationSpec.groovy` - TradeTicketServiceIntegrationSpec (0 tests)
  - `src/integration-test/groovy/core/TradeTransactionServiceIntegrationSpec.groovy` - TradeTransactionServiceIntegrationSpec (2 tests)
  - `src/integration-test/groovy/aclprotected/FundProfileAclServiceIntegrationSpec.groovy` - FundProfileAclServiceIntegrationSpec (3 tests)
  - `src/integration-test/groovy/externaluser/ExternalUserServicePortalIntegrationSpec.groovy` - ExternalUserServicePortalIntegrationSpec (2 tests)
  - `src/integration-test/groovy/integration/ExportServicePortalSpec.groovy` - ExportServicePortalSpec (1 tests)
  - `src/integration-test/groovy/fundmatrix/FundNavtypeConfigIntegrationSpec.groovy` - FundNavtypeConfigIntegrationSpec (0 tests)
  - `src/integration-test/groovy/fundmatrix/AccountMatrixIntegrationSpec.groovy` - AccountMatrixIntegrationSpec (0 tests)
  - `src/integration-test/groovy/fundmatrix/FundMOIntegrationSpec.groovy` - FundMOIntegrationSpec (1 tests)
  - `src/integration-test/groovy/fundmatrix/FundFilterIntegrationSpec.groovy` - FundFilterIntegrationSpec (2 tests)
  - ... and 31 more test files

### Admin Js Tests
- **Total Files**: 83
- **Total Tests**: 519

**Test Distribution by Directory:**
| Directory | Files | Tests |
|-----------|-------|-------|
| src/main/webapp/admin/components/__tests__ | 7 | 28 |
| src/main/webapp/admin/components/integration/__tests__ | 2 | 18 |
| src/main/webapp/admin/util/__tests__ | 1 | 2 |
| src/main/webapp/adminCustomers/components/__tests__ | 2 | 7 |
| src/main/webapp/discrepantDataConsole/components/__tests__ | 1 | 3 |
| src/main/webapp/discrepantDataConsole/utils/__tests__ | 1 | 6 |
| src/main/webapp/dst/components/__tests__ | 1 | 12 |
| src/main/webapp/externalrights/actions/__tests__ | 1 | 1 |
| src/main/webapp/externalrights/components/__tests__ | 4 | 8 |
| src/main/webapp/externalrights/reducers/__tests__ | 1 | 9 |
| src/main/webapp/externalrights/util/__tests__ | 1 | 2 |
| src/main/webapp/fixMessages/components/__tests__ | 6 | 75 |
| src/main/webapp/impactSummary/components/__tests__ | 8 | 12 |
| src/main/webapp/impactSummary/util/__tests__ | 1 | 4 |
| src/main/webapp/integration/components/__tests__ | 2 | 5 |
| ... and 10 more directories | | |

**Sample Test Files:**
  - `src/main/webapp/adminCustomers/components/__tests__/UserAuditReportDialog.test.js` (5 tests)
    - visible is passed
    - submit with default value
    - submit with checkbox checked
  - `src/main/webapp/adminCustomers/components/__tests__/UserAuditReportDialogContainer.test.js` (2 tests)
    - open the dialog on each new event
    - trigger report download
  - `src/main/webapp/externalrights/util/__tests__/ExternalRightsService.test.js` (2 tests)
    - ExternalRightsService findAccountRights
    - ExternalRightsService findUser
  - `src/main/webapp/externalrights/components/__tests__/ExternalRightsControlsComponent.test.js` (2 tests)
    - save test data sent
    - save test save message set
  - `src/main/webapp/externalrights/components/__tests__/ExternalRightsComponent.test.js` (1 tests)
    - getCustomerUserData
  - `src/main/webapp/externalrights/components/__tests__/ExternalRightsAccountRowComponent.test.js` (1 tests)
    - onChange
  - `src/main/webapp/externalrights/components/__tests__/ExternalRightsUserRowComponent.test.js` (4 tests)
    - expandUser
    - onUserRightsChange
    - isUserRightsPartial
  - `src/main/webapp/externalrights/actions/__tests__/externalRightsActions.test.js` (1 tests)
    - ExternalRightsActions setData
  - `src/main/webapp/externalrights/reducers/__tests__/rootReducer.test.js` (9 tests)
    - rootReducer initial state
    - rootReducer set data
    - rootReducer set save message
  - `src/main/webapp/txConsole/util/__tests__/TxConsoleService.test.js` (19 tests)
    - TxConsoleService.getRowStyle nulls
    - TxConsoleService.getRowStyle isCanceled
    - TxConsoleService.getRowStyle isNotToday
  - ... and 73 more test files

### Admin Groovy Unit Tests
- **Total Files**: 445
- **Total Tests**: 6127

**Test Distribution by Directory:**
| Directory | Files | Tests |
|-----------|-------|-------|
| src/test/groovy/admin | 25 | 171 |
| src/test/groovy/admin/customeraccount | 1 | 46 |
| src/test/groovy/admin/springmvc | 2 | 5 |
| src/test/groovy/auto/pay | 6 | 92 |
| src/test/groovy/autotd | 1 | 3 |
| src/test/groovy/bnym/parse/positions | 1 | 17 |
| src/test/groovy/clearing/jpm/statements | 2 | 34 |
| src/test/groovy/com/icd/swift | 1 | 0 |
| src/test/groovy/common | 1 | 1 |
| src/test/groovy/config/activemq | 4 | 24 |
| src/test/groovy/config/adminConsoles | 1 | 1 |
| src/test/groovy/config/autotd | 4 | 32 |
| src/test/groovy/config/bnym | 4 | 24 |
| src/test/groovy/config/custody | 4 | 16 |
| src/test/groovy/config/cutoff | 4 | 12 |
| ... and 105 more directories | | |

**Sample Test Files:**
  - `src/test/groovy/reconciliation/DirectAprDuplicatesNotificationServiceSpec.groovy` - DirectAprDuplicatesNotificationServiceSpec (43 tests)
  - `src/test/groovy/reconciliation/ClearingReconciliationJobSpec.groovy` - ClearingReconciliationJobSpec (9 tests)
  - `src/test/groovy/reconciliation/DirectBnymDuplicatesNotificationServiceSpec.groovy` - DirectBnymDuplicatesNotificationServiceSpec (43 tests)
  - `src/test/groovy/reconciliation/DirectAprReconciliationJobSpec.groovy` - DirectAprReconciliationJobSpec (3 tests)
  - `src/test/groovy/reconciliation/DirectAprReconciliationNotificationServiceSpec.groovy` - DirectAprReconciliationNotificationServiceSpec (15 tests)
  - `src/test/groovy/reconciliation/DirectReconciliationJobSpec.groovy` - DirectReconciliationJobSpec (9 tests)
  - `src/test/groovy/reconciliation/DirectBnymReconciliationJobSpec.groovy` - DirectBnymReconciliationJobSpec (3 tests)
  - `src/test/groovy/reconciliation/FicaReconciliationJobSpec.groovy` - FicaReconciliationJobSpec (9 tests)
  - `src/test/groovy/interceptors/IcdAdminInterceptorSpec.groovy` - IcdAdminInterceptorSpec (9 tests)
  - `src/test/groovy/managefunddetails/CollectionCharacterizationSpec.groovy` - CollectionCharacterizationSpec (5 tests)
  - ... and 435 more test files

### Admin Groovy Integration Tests
- **Total Files**: 276
- **Total Tests**: 1534

**Test Distribution by Directory:**
| Directory | Files | Tests |
|-----------|-------|-------|
| src/integration-test/groovy/abc | 1 | 1 |
| src/integration-test/groovy/admin | 4 | 13 |
| src/integration-test/groovy/admin/customeraccount | 1 | 2 |
| src/integration-test/groovy/auto/pay | 8 | 39 |
| src/integration-test/groovy/autotd | 2 | 4 |
| src/integration-test/groovy/bnym | 2 | 4 |
| src/integration-test/groovy/bnym/dvr | 1 | 2 |
| src/integration-test/groovy/bnym/parse/dvr | 2 | 5 |
| src/integration-test/groovy/bnym/parse/fpi | 3 | 16 |
| src/integration-test/groovy/channel | 7 | 26 |
| src/integration-test/groovy/com/icd/swift | 1 | 0 |
| src/integration-test/groovy/compliance | 1 | 1 |
| src/integration-test/groovy/concurrency | 1 | 0 |
| src/integration-test/groovy/core | 1 | 0 |
| src/integration-test/groovy/custody/unionbank | 12 | 80 |
| ... and 81 more directories | | |

**Sample Test Files:**
  - `src/integration-test/groovy/reconciliation/DirectBnymReconciliationServiceIntegrationSpec.groovy` - DirectBnymReconciliationServiceIntegrationSpec (1 tests)
  - `src/integration-test/groovy/reconciliation/DirectBnymReconciliationDuplicateServiceIntegrationSpec.groovy` - DirectBnymReconciliationDuplicateServiceIntegrationSpec (13 tests)
  - `src/integration-test/groovy/reconciliation/CustodyReconciliationServiceIntegrationSpec.groovy` - CustodyReconciliationServiceIntegrationSpec (3 tests)
  - `src/integration-test/groovy/reconciliation/FicaReconciliationJobIntegrationSpec.groovy` - FicaReconciliationJobIntegrationSpec (13 tests)
  - `src/integration-test/groovy/reconciliation/ClearingReconciliationJobIntegrationSpec.groovy` - ClearingReconciliationJobIntegrationSpec (13 tests)
  - `src/integration-test/groovy/reconciliation/BalanceReconciliationLogIntegrationSpec.groovy` - BalanceReconciliationLogIntegrationSpec (1 tests)
  - `src/integration-test/groovy/reconciliation/DirectAprReconciliationJobIntegrationSpec.groovy` - DirectAprReconciliationJobIntegrationSpec (10 tests)
  - `src/integration-test/groovy/reconciliation/CustodyReconciliationServiceIntegration2Spec.groovy` - CustodyReconciliationServiceIntegration2Spec (2 tests)
  - `src/integration-test/groovy/reconciliation/DirectAprReconciliationServiceIntegrationSpec.groovy` - DirectAprReconciliationServiceIntegrationSpec (1 tests)
  - `src/integration-test/groovy/reconciliation/DirectAprReconciliationDuplicateServiceIntegrationSpec.groovy` - DirectAprReconciliationDuplicateServiceIntegrationSpec (13 tests)
  - ... and 266 more test files

## 2gP vs Admin Test Comparison

| Application | Unit Tests | Integration Tests | Total |
|-------------|------------|-------------------|-------|
| 2gP | 2798 | 124 | 2922 |
| Admin | 6646 | 1534 | 8180 |
| **Total** | **9444** | **1658** | **11102** |