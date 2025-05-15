*** Settings ***
Library               RequestsLibrary
#Resource               ../Resources/IME/IMEAPI_Quote_Creation.robot
Resource              ../../Resources/IME/IMEAPI_Quote_Creation.robot

*** Variables ***
${expected_customerid}=   910004648

*** Test Cases ***

IME Quote creation with Generic SKUs for a Homeowner

    [Documentation]  IME Quote creation with Generic SKUs only for a Homeowner
    [Tags]  GenericSKU  Regression_Customer_Quote

    Create IME Quote with generic SKU's using API
    Validate IME Generic Quote response from SF with expected values

IME Quote creation with Generic and Specific SKUs for a Homeowner

    [Documentation]  IME Quote creation with Generic and Specific SKUs for a Homeowner
    [Tags]  GenericspecificSKU  Regression_Customer_Quote

    Create IME Quote with generic and specific SKU's using API   ${expected_customerid}
    Validate Quote response from SF with expected values