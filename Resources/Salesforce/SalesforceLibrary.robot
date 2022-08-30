*** Settings ***
Documentation    All The Keywords Related To The Salesforce is Located Here
Resource        ../../PageObjects/SalesforcePageObjects/SalesforceContactDetailsPage.robot
Resource        ../../PageObjects/SalesforcePageObjects/SalesforceLoginPage.robot
Resource    SalesforceContactAPI.robot

*** Variables ***
${SF_Query_URL}             https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/

*** Keywords ***

Login TO Salesforce

    #OPEN BROWSER  ${ECOMM_URL}  ${BROWSER}  alias=chrome
    #Set Selenium Implicit Wait	20 seconds
    Open Chrome And Navigate To The Salesforce Dev Site
    Enter UserName
    Enter Password
    Click On Login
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

Validate Opportunity For The IME Contact In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Contact  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  	Research/Gathering

Get The Opportunity Details For The Contact
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Id,  StageName  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Verify Opportunity Stage Name For The Contact Matches With The Value
    [Arguments]  ${Expected_Stage_Name}
    ${Contact_Opportunity_StageName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["StageName"]}
    log  ${Contact_Opportunity_StageName_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_StageName_SF}  ${Expected_Stage_Name}  ignore_case=True
