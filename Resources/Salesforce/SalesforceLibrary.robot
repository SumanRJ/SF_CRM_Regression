*** Settings ***
Documentation    All The Keywords Related To The Salesforce is Located Here
Resource        ../../PageObjects/SalesforcePageObjects/SalesforceContactDetailsPage.robot
Resource        ../../PageObjects/SalesforcePageObjects/SalesforceLoginPage.robot
Resource    SalesforceContactAPI.robot

*** Variables ***
${SF_Query_URL}             https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/

*** Keywords ***

Login TO Salesforce
    [Arguments]  ${Username}  ${Password}

    #OPEN BROWSER  ${ECOMM_URL}  ${BROWSER}  alias=chrome
    #Set Selenium Implicit Wait	20 seconds
    Open Chrome And Navigate To The Salesforce Dev Site
    Enter Devint SF UserName  ${Username}
    Enter Devint SF Password  ${Password}
    Click On Devint SF Login
    Check Salesforce Classic Page Is Displayed
    Click On Sales Console

Verify Customer Details In SalesForce

    Enter Customer Number In Search
    Click Search Button
    Click On The Contact Link
    Get Customer Details In View
    Get Customer Name And Verify Value Matches With The Ecomm
    Get Customer Email And Verify Value Matches With The Ecomm
    Get Customer Number And Verify Value Matches With The Ecomm
    Get Customer Type And Verify Value Matches With The Ecomm
    Run Keyword If   '${Cust_CustType_Ecomm}' == 'Homeowner'
                        ...   Get IsPro For HO Customer And Verify Value Is Not Checked

    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                        ...   Get IsPro For Pro Customer And Verify Value Is Checked
    Get Customer EcommID Detail In View
    Get Customer EcommID And Verify Value Matches With CRM
    Get Origin System In View
    Get Origin System And Verify Value IS Website Account Creation
    Get Customer Communication Preferences Detail In View
    Get Customer Email Opt In Value And Verify The Value Is Checked

Logout From Salesforce
    Click On The User Profile
    Click The Logout Link
    Verify Salesforce Login Page Is Displayed

Search For The Contact In Salesforce
    [Arguments]  ${Customer_Data_Dict}
    Sleep     3 s
    Enter Customer Number Or Email In Search   ${Customer_Data_Dict['Email']}
    Click Search Button
    Sleep    5 s
    Click On The Contact Link  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Sleep    10 s

Enroll C2P In SF Through C2P Link on Contact
    Click On C2P Enroll Link
    Switch Window  New
    Sleep     5 s
    Click On Confirm2Pay CheckBox
    Click On Submit Button To Enroll Confirm To Pay
    Sleep    10 s

Validate Error Message For C2P Enrollemnt In SF For The Contact With Fraud Flag Set To True
    Click On C2P Enroll Link
    Switch Window  New
    Sleep     5 s
    Verify C2P Enrollemnt Error Message