# Portal Tests ID Audit - XPath Selector Refactoring

## Overview
This document identifies all XPath selectors in the portal-tests project that need to be replaced with more resilient selectors (data-test-id, semantic selectors, or other stable identifiers). The audit covers both the 2gP and admin applications.

## Summary Statistics
- **Total XPath Selectors Found:** 29
- **Admin Application Selectors:** 4
- **2gP Application Selectors:** 25
- **Files Requiring Updates:** 9

## Refactoring Priority
All XPath selectors listed below are considered brittle and should be replaced with more stable selectors in priority order:
1. Absolute position-based XPaths (highest priority)
2. Complex nested XPaths
3. Dynamic content-based XPaths

---

## Admin Application Updates Required

### 1. Customer Entity Console Page
**Portal Test File:** `portal-tests/src/page/admin/customerEntityConsolePage.ts`
**Admin View File:** `2gP/admin/grails-app/views/adminCustomerEntities/list.gsp` (estimated)

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 23 | `//*[@id="pageWrapper"]/div[3]/table` | Add `data-test-id="customer-entity-table"` | Customer entity table |

**Action Required:**
- Add data-test-id attribute to the table element in the admin view

---

### 2. Admin Login Page
**Portal Test File:** `portal-tests/src/page/admin/adminLoginPage.ts`
**Admin View File:** `2gP/admin/grails-app/views/login/*.gsp` (needs investigation)

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 18 | `//*[@id="pageWrapper"]/div[2]/div` | Add `data-test-id="login-error-message"` | Login error message div |

**Action Required:**
- Add data-test-id attribute to the error message container

---

### 3. Create Customer Popup
**Portal Test File:** `portal-tests/src/page/admin/popup/createCustomerPopup.ts`
**Admin View File:** `2gP/admin/grails-app/views/manageCustomer/manageCustomer.gsp`

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 33 | `//html/body/div[4]/form/table/tbody/tr[7]/td[2]` | Add `data-test-id="saml-enabled-value"` | SAML Enabled field value |
| 34 | `//html/body/div[4]/form/table/tbody/tr[8]/td[2]` | Add `data-test-id="saml-url-value"` | SAML URL field value |

**Action Required:**
- These are absolute position-based XPaths (CRITICAL to fix)
- Add data-test-id attributes to the SAML-related table cells in the customer creation form
- Note: The comment in the code already indicates "xpath not great"

---

## 2gP Application Updates Required

### 4. Dashboard Page
**Portal Test File:** `portal-tests/src/page/customer/dashboardPage.ts`
**2gP View File:** `2gP/2gP/grails-app/views/matrix/dashboardTab.gsp` and dashboard component files

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 18 | `//div[@widget-id]` | Add `data-test-id="dashboard-widget"` with widget-id as additional attribute | Widget list container |
| 27 | `//body` | Use more specific selector or add `data-test-id="dashboard-body"` | Dashboard body |
| 67 | `//div[@widget-id=${id}]` | Add `data-test-id="widget-${id}"` | Specific widget by ID |
| 77 | `//div[@widget-id="${id}"]` | Add `data-test-id="widget-${id}"` | Specific widget location |

**Action Required:**
- Add data-test-id attributes to widget containers in the dashboard implementation
- The dashboard appears to be in an iframe, so the implementation might be in separate JavaScript/React components

---

### 5. Trade Ticket Page
**Portal Test File:** `portal-tests/src/page/customer/tradeTicketPage.ts`
**2gP Component File:** Needs investigation in 2gP trade components

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 34 | `//div[@name='orderVerify_${orderId}']` | Keep name attribute but add `data-test-id="order-verify-${orderId}"` | Order verification div |

**Action Required:**
- Add data-test-id to order verification elements

---

### 6. Transparency Widget
**Portal Test File:** `portal-tests/src/page/customer/widgets/transparencyWidget.ts`
**2gP Component File:** Dashboard widget components (needs investigation)

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 41 | `//*[@id="innerToolTip"]/div[1]/strong` | Add `data-test-id="tooltip-sponsor"` | Tooltip sponsor info |
| 42 | `//*[@id="innerToolTip"]/div[2]/strong` | Add `data-test-id="tooltip-domicile"` | Tooltip domicile info |

**Action Required:**
- Add data-test-id attributes to tooltip elements in the transparency widget component

---

### 7. Balance Widget
**Portal Test File:** `portal-tests/src/page/customer/widgets/balanceWidget.ts`
**2gP Component File:** Dashboard widget components (needs investigation)

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 17 | `//*[@id="innerToolTip"]/strong` | Add `data-test-id="tooltip-account"` | Tooltip account info |
| 18 | `//*[@id="innerToolTip"]/div[1]` | Add `data-test-id="tooltip-type"` | Tooltip type info |

**Action Required:**
- Add data-test-id attributes to tooltip elements in the balance widget component

---

### 8. Trade Ledger Popup
**Portal Test File:** `portal-tests/src/page/customer/popup/tradeLedgerPopup.ts`
**2gP Component File:** Trade ledger components (needs investigation)

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 27 | `//div[@role="row"][div[contains(normalize-space(.), "${accountId}")]]` | Add `data-test-id="trade-ledger-row"` with account-id attribute | Trade ledger rows |

**Action Required:**
- Add data-test-id attributes to trade ledger row elements

---

### 9. Account History Popup
**Portal Test File:** `portal-tests/src/page/customer/popup/accountHistoryPopup.ts`
**2gP Component File:** Account history components (needs investigation)

| Line | Current XPath | Suggested Fix | Element Purpose |
|------|--------------|---------------|-----------------|
| 50 | `//tr[td[contains(normalize-space(.), "${tradeDate}")]]` | Add `data-test-id="history-row"` with trade-date attribute | History rows by trade date |
| 70 | `//tr[td[contains(normalize-space(.), "${fundId}")]]` | Add `data-test-id="history-row"` with fund-id attribute | History rows by fund ID |

**Action Required:**
- Add data-test-id attributes to account history table rows

---

### 10. Fund Matrix Page (Multiple Methods)
**Portal Test File:** `portal-tests/src/page/customer/fundMatrixPage.ts`
**2gP View/Component Files:** Fund matrix related views and components

This file has the most XPath selectors (12 occurrences) that need updating:

| Line | Method | Current XPath | Suggested Fix | Element Purpose |
|------|--------|--------------|---------------|-----------------|
| 87-88 | getFundData | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Add `data-test-id="fund-row"` with fund-name attribute | Fund row by name |
| 98 | getFirstFundRowWithZeroBalance | `//tr[td[@aria-describedby="fundmatrix_currentBalance"]//span[normalize-space() = "$ 0.00"]]` | Add `data-test-id="fund-row-zero-balance"` | Fund with zero balance |
| 109 | verifyProspectusDownload | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 118 | verifyFactSheetDownload | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 127 | verifyFundHoldingsDownload | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 136 | viewFundHistory | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 153 | getAccountsForFundLinkText | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 160 | openFund | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 168 | isPurchaseLinkVisible | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 175 | isRedemptionLinkVisible | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 182 | clickPurchaseLink | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |
| 190 | clickRedemptionLink | `//tr[td[@aria-describedby="fundmatrix_name"]//div[normalize-space() = "${fundName}"]]` | Reuse `data-test-id="fund-row"` | Fund row |

**Action Required:**
- Add `data-test-id="fund-row"` to each fund matrix table row
- Consider adding additional data attributes for fund name to make selection easier
- Add specific test IDs for zero-balance rows if needed

---

## Implementation Recommendations

### Priority 1 - Critical (Absolute Position XPaths)
1. **Admin - Create Customer Popup** (lines 33-34): These use absolute position from html root - most brittle
2. **Admin - Customer Entity Console** (line 23): Uses ID with nested position
3. **Admin - Login Error** (line 18): Uses ID with nested position

### Priority 2 - High (Complex Content-Based XPaths)
1. **Fund Matrix Page**: 12 similar XPaths that could benefit from a single solution
2. **Account History Popup**: Content-based row selection
3. **Trade Ledger Popup**: Complex nested content matching

### Priority 3 - Medium (Widget-Related XPaths)
1. **Dashboard Widgets**: Widget selection by ID
2. **Transparency Widget Tooltips**: Tooltip content access
3. **Balance Widget Tooltips**: Tooltip content access

### Best Practices for Fixes

1. **Use data-test-id attributes** as the primary solution
2. **Keep existing attributes** (name, id, etc.) for backward compatibility
3. **Use semantic HTML** where possible (getByRole, getByText)
4. **Avoid position-based selectors** entirely
5. **Add meaningful test IDs** that describe the element's purpose

### Testing Strategy

After implementing the changes:
1. Run existing portal-tests to ensure backward compatibility
2. Update page objects to use new selectors
3. Verify all test scenarios still pass
4. Document any breaking changes

## Next Steps

1. **Immediate Action**: Fix Priority 1 items (absolute XPaths)
2. **Sprint Planning**: Include Priority 2 and 3 items in upcoming sprints
3. **Code Review**: Ensure all new UI code includes appropriate test IDs
4. **Documentation**: Update development guidelines to require test IDs for testable elements

## Notes

- The dashboard implementation appears to use an iframe (`dashboard_frame`), which may require special handling
- Some components may be implemented in React/JavaScript rather than GSP templates
- Widget IDs are dynamically generated, so the solution should handle dynamic IDs gracefully
- Consider implementing a consistent naming convention for test IDs across the application
