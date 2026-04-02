# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Robot Framework regression test suite for Floor & Decor's Salesforce ecosystem. Tests validate end-to-end customer flows across Ecommerce, CRM (Elasticsearch), Salesforce, MyProject, IME, and Internal Design Scheduler systems.

## Tech Stack

- **Robot Framework 7.4.1** with Python 3.12.9
- **SeleniumLibrary** for browser automation (Chrome)
- **RequestsLibrary** for API testing
- **Custom Python library** at `Lib/CustomLib.py` for Selenium element helpers
- **CI**: Jenkins pipeline with Kubernetes pod (`buildPod.yml`), container image `robot-selenium-chrome-standalone`

## Running Tests

```bash
# Run full regression suite
robot -d test-results -N Regression_Test_Suite --variable ROBOT_CI:True TestCases/Customer**/*.robot

# Run a single test file
robot -d test-results TestCases/CustomerCreationTestCases/Test_Customer_Creation_From_Ecomm_Through_Guest_Checkout.robot

# Run tests by tag
robot -d test-results --include Smoke_Suite TestCases/Customer**/*.robot
robot -d test-results --include CRM_Regression TestCases/Customer**/*.robot
robot -d test-results --include Regression_Ecomm TestCases/Customer**/*.robot

# Run a specific test case by name
robot -d test-results --test "Verify Customer Registration As Homeowner*" TestCases/
```

Key tags: `Smoke_Suite`, `Regression_Ecomm`, `CRM_Regression`, `Regression_Customer_Quote`, `Regression_Update`, `Regression_Customer_Negative`, `C2P_*`, `QAERP`

## Architecture

### Directory Structure

- **TestCases/** - Test suites organized by workflow type (CustomerCreation, CustomerUpdate, CustomerOpportunity, CustomerQuote, CustomerMOPOFlows, CustomerNegative, POSSaleTests, UserATCTests)
- **PageObjects/** - Page Object Model classes for UI automation (EcommPageObjects, SalesforcePageObjects, MyProjectPageObjects, InternalDesignScheduler)
- **Resources/** - Reusable keyword libraries and API wrappers organized by system (CRM, Salesforce, Ecomm, MyProject, IME, ATC, DesignScheduler, PostgresSQLDatabase)
- **Lib/** - Custom Python library (`CustomLib.py`) providing `get_wd_element`, `get_wd_elements`, and `select_drop_down` keywords

### Test Flow Pattern

Tests follow a consistent multi-system integration pattern:
1. **Create/Update** - Customer action via Ecomm UI, MyProject API, or IME API
2. **CRM Validation** - Query Elasticsearch CRM API to verify customer data propagated
3. **Salesforce Validation** - Query Salesforce REST/APEX APIs to verify contact/opportunity/quote records
4. Customer types: Homeowner and Pro, with sub-type variations

### Configuration

- **`Resources/FD_Global_Environment_Variables.robot`** - All environment URLs, API endpoints, and credential references
- Credentials use `%{ENV_VAR}` syntax (Robot Framework environment variable access) backed by environment variables
- Required env vars: `ECOMM_USERNAME`, `ECOMM_PASSWORD`, `SF_PASSWORD`, `OCP_APIM_SUBSCRIPTION_KEY`, `SF_AUTH_TOKEN_USERNAME`, `SF_AUTH_TOKEN_PASSWORD`, `SF_AUTH_TOKEN_CLIENT_ID`, `SF_AUTH_TOKEN_CLIENT_SECRET`, `DB_PASSWORD`, `SFTP_PASSWORD`

### Conventions

- Test files use `Test_` prefix with descriptive names
- Test data is generated dynamically using timestamps and `Generate Random String`
- Suite-level variables are initialized in `Initialize Suite Variables` / `Initialize Test Data *` keywords
- All test suites use `Suite Setup` and `Suite Teardown  Close All Browsers`
- Resource imports use relative paths with `../../Resources/` pattern
- Salesforce API calls require OAuth token generation via `SalesforceLibrary.robot`

### Dev Container

The `.devcontainer/` is configured to use the same `robot-selenium-chrome-standalone` Docker image used in CI. Use this for consistent local development.
