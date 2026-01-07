# Test Coverage Instructions for 2gP Repository

## Overview
This document provides instructions for generating test coverage reports for both backend (Groovy/Spock) and frontend (JavaScript/TypeScript) tests in the 2gP, admin, and icd-common applications.

## Backend Test Coverage (Groovy/Spock)

### Configuration Status
✅ **JaCoCo plugin has been enabled** in all applications:
- `2gP/build.gradle` - JaCoCo v0.8.11 (with known Groovy closure limitations for 965 closures)
- `admin/build.gradle` - JaCoCo v0.8.11 (with known Groovy closure limitations for 1,519 closures)  
- `icd-common/build.gradle` - JaCoCo v0.8.11 (with known Groovy closure limitations for 3,651 closures)

⚠️ **Important**: OpenClover plugins have compatibility issues with Gradle 7.6.2. See `jacoco-vs-openclover-analysis.md` for details.

### Running Backend Tests with Coverage

JaCoCo automatically generates coverage reports when tests complete (via `finalizedBy jacocoTestReport`).

#### For 2gP Application:
```bash
cd 2gP/2gP
# Run tests with automatic coverage report generation
./gradlew clean test

# Or explicitly run the report task
./gradlew clean test jacocoTestReport
```

#### For Admin Application:
```bash
cd 2gP/admin
# Run tests with automatic coverage report generation
./gradlew clean test

# Or explicitly run the report task  
./gradlew clean test jacocoTestReport
```

#### For icd-common:
```bash
cd 2gP/icd-common
# Run tests with automatic coverage report generation
./gradlew clean test

# Or explicitly run the report task
./gradlew clean test jacocoTestReport
```

#### Running Specific Test Subsets:
```bash
# Run only tests matching a pattern
./gradlew test --tests "*ServiceSpec"

# Run tests from a specific package
./gradlew test --tests "fundmatrix.*"

# Run integration tests with coverage
./gradlew integrationTest jacocoTestReport
```

### Coverage Report Locations

After running tests, JaCoCo reports will be generated in:

**2gP Application:**
- XML Report: `2gP/2gP/build/reports/jacoco/test/jacocoTestReport.xml`
- HTML Report: `2gP/2gP/build/reports/jacoco/test/html/index.html`

**Admin Application:**
- XML Report: `2gP/admin/build/reports/jacoco/test/jacocoTestReport.xml`
- HTML Report: `2gP/admin/build/reports/jacoco/test/html/index.html`

**icd-common:**
- XML Report: `2gP/icd-common/build/reports/jacoco/test/jacocoTestReport.xml`
- HTML Report: `2gP/icd-common/build/reports/jacoco/test/html/index.html`

### Viewing HTML Reports:
```bash
# For 2gP
open 2gP/2gP/build/reports/jacoco/test/html/index.html

# For Admin
open 2gP/admin/build/reports/jacoco/test/html/index.html

# For icd-common
open 2gP/icd-common/build/reports/jacoco/test/html/index.html
```

### Coverage Verification

JaCoCo can also verify that coverage meets minimum thresholds:
```bash
# Run tests and verify coverage meets minimum (60% by default)
./gradlew test jacocoTestCoverageVerification
```

### Important: JaCoCo Limitations with Groovy Closures

⚠️ **JaCoCo underreports coverage by ~12-18%** for this Groovy-heavy codebase due to:
- **6,135 Groovy closures** across all modules that aren't tracked accurately
- **Bytecode instrumentation limitations** with Groovy's dynamic features
- **Synthetic method confusion** from Groovy compiler

**Mitigation**: Add 12-18% to reported coverage for realistic estimates. Focus on **trends** rather than absolute numbers.

## Frontend Test Coverage (JavaScript/TypeScript)

### Running Frontend Tests with Coverage

#### For 2gP Application:
```bash
cd 2gP/2gP
npx jest --coverage

# Or using yarn
yarn run jest --coverage
```

#### For Admin Application:
```bash
cd 2gP/admin
npx jest --coverage

# Or using yarn
yarn run jest --coverage
```

#### Running Specific Test Files:
```bash
# Run tests matching a pattern
npx jest --coverage Button

# Run tests in a specific directory
npx jest --coverage src/components

# Run with watch mode
npx jest --coverage --watch
```

### Coverage Report Locations

**2gP Application:**
- Coverage Summary: Console output
- HTML Report: `2gP/2gP/coverage/lcov-report/index.html`
- XML Report: `2gP/2gP/coverage/cobertura-coverage.xml`
- LCOV Report: `2gP/2gP/coverage/lcov.info`

**Admin Application:**
- Coverage Summary: Console output
- HTML Report: `2gP/admin/coverage/lcov-report/index.html`
- XML Report: `2gP/admin/coverage/cobertura-coverage.xml`
- LCOV Report: `2gP/admin/coverage/lcov.info`

### Coverage Thresholds

The applications have configured minimum coverage thresholds:

**2gP Application (package.json):**
- Branches: 50%
- Functions: 60%
- Lines: 65%
- Statements: 65%

**Admin Application (package.json):**
- Branches: 70%
- Functions: 70%
- Lines: 75%
- Statements: 75%

Tests will fail if coverage falls below these thresholds.

## Combined Coverage Commands

### Generate All Coverage Reports for 2gP:
```bash
cd 2gP/2gP
./gradlew clean test cobertura && npx jest --coverage
```

### Generate All Coverage Reports for Admin:
```bash
cd 2gP/admin
./gradlew clean test cobertura && npx jest --coverage
```

## Troubleshooting

### If Gradle tasks fail:
1. Ensure you have Java 17 installed (check `.java-version` file)
2. Try running with `--stacktrace` for more details
3. Clear Gradle cache: `./gradlew clean --refresh-dependencies`

### If Jest tests fail:
1. Ensure Node.js is installed (check `.nvmrc` file)
2. Install dependencies: `yarn install`
3. Clear Jest cache: `npx jest --clearCache`

### If Cobertura reports are not generated:
1. Check that tests are actually running (not skipped)
2. Verify the Cobertura plugin is properly configured in build.gradle
3. Look for errors in the console output

## Continuous Integration

The CI/CD pipeline runs tests automatically:
- **Groovy tests**: See `.github/workflows/Groovy-unit.yml`
- **JavaScript tests**: See `.github/workflows/JS-unit.yml`

Note: The CI currently runs tests but doesn't generate Cobertura coverage reports for backend tests. Only Jest coverage is generated for frontend tests.

## Quick Reference

| Task | 2gP Command | Admin Command | icd-common Command |
|------|-------------|---------------|-------------------|
| Backend Tests | `./gradlew test` | `./gradlew test` | `./gradlew test` |
| Backend Coverage Report | `./gradlew test jacocoTestReport` | `./gradlew test jacocoTestReport` | `./gradlew test jacocoTestReport` |
| Coverage Verification | `./gradlew jacocoTestCoverageVerification` | `./gradlew jacocoTestCoverageVerification` | `./gradlew jacocoTestCoverageVerification` |
| Frontend Tests | `npx jest` | `npx jest` | `npx jest` |
| Frontend Coverage | `npx jest --coverage` | `npx jest --coverage` | `npx jest --coverage` |
| View Backend Coverage | `open build/reports/jacoco/test/html/index.html` | `open build/reports/jacoco/test/html/index.html` | `open build/reports/jacoco/test/html/index.html` |
| View Frontend Coverage | `open coverage/lcov-report/index.html` | `open coverage/lcov-report/index.html` | `open coverage/lcov-report/index.html` |

## Notes

- The existing coverage files in `2gP/2gP/coverage/` and `2gP/admin/coverage/` are from frontend (Jest) tests
- Backend coverage reports will be generated in `build/reports/jacoco/test/` after running Gradle tests
- JaCoCo reports are automatically generated after tests complete (configured with `finalizedBy jacocoTestReport`)
- Both XML and HTML formats are generated for easier integration with CI tools and manual review
- JaCoCo is actively maintained and is the standard code coverage tool for Java/Groovy projects
- **Important**: JaCoCo underreports coverage by ~12-18% for this Groovy codebase due to 6,135 closures
- See `jacoco-vs-openclover-analysis.md` for detailed analysis of coverage tool limitations
