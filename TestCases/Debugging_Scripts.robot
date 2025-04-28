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
Resource    ../Resources/Salesforce/SalesforceContactAPI.robot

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

    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     900000456

*** Keywords ***

