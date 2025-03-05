*** Settings ***

Documentation    Verify Customer Registered From Ecomm Through Design Scheduler Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime

Suite Teardown        Close All Browsers
Resource    ../Resources/CRM/CRMAPILibrary.robot
Resource    ../PageObjects/SalesforcePageObjects/SalesforceLoginPage.robot

*** Variables ***

${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://staging-web-flooranddecor.demandware.net/
${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104 Dallas

${TAX_APi}                                      https://tax-mapping-service-cloud.api-dev.floordecor.com/stores
${ROBOT_CI}       False
*** Test Cases ***
Verify Customer Registration As Homeowner In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as homeowner In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner  Regression_Customer_Creation  Smoke_Suite   CRM_Regression

    Open Chrome And Navigate To The Salesforce Dev Site
    Enter Devint SF UserName  qaautomation@flooranddecor.com.devint
    Enter Devint SF Password  y<L-m5[\\08]:123123
    Click On Devint SF Login
    Go To    https://flooranddecor--devint.sandbox.lightning.force.com/lightning/r/Case/500TI00000ECDuIYAX/view
    Sleep    9 s
    Click Element    xpath=//li[3]/a/span[2]
    Sleep    5 s
    Scroll Element Into View    xpath=//*/text()[normalize-space(.)='Details']/parent::*
    Click Element    xpath=//*/text()[normalize-space(.)='Details']/parent::*
*** Keywords ***

