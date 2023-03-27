*** Settings ***
Documentation    Verify Opportunity Validations For A IME Contact

Resource               ../../Resources/IME/IMEAPI_Customer_Creation.robot
Resource               ../../Resources/Salesforce/SalesforceLibrary.robot
Resource               ../../Resources/Salesforce/SalesforceOpportunityAPI.robot

*** Variables ***

${IME_URL}                                     https://fdazapidev.azure-api.net/ime-customer-feed-service/v1.0.0/customer/update

*** Test Cases ***

Verify Opportunity Validation For A New Contact Created Through IME
    [Documentation]  This Test Verifies Opportunity Stage When A IME Contact Is Created
    [Tags]    IME_Contact_Opportunity  Regression_Customer_Opportunity
    Initialize Post Data For Customer Creation To Send The Post Request For The IME API
    Make The Post Request To The IME API Endpoint For Customer Creation  ${IME_URL}  ${Post_Body_IME_API}
    ${Customer_Number_IME} =  Get The Customer Number From The IME Post Response
    Validate The Customer Contact Details Created Through IME API In Salesforce Through API's    ${Customer_Number_IME}
    Validate Opportunity For The IME Contact In Salesforce Through API  ${Customer_Number_IME}

