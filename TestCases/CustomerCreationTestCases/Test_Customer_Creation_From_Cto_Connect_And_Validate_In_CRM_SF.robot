*** Settings ***


Documentation    Verify Customer Registered From Cto Connect Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Ecomm/CtoConnectLibrary.robot
Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot

Test Setup           Open Cto Connect App
Test Teardown        Close All Browsers
Force Tags              c_to_connect

*** Variables ***

${BROWSER}                                     Chrome
# When username and password passed in the url for authentication pop up, C to Connect account creation is not working,
# need to implement solution to enter username and password on authentication pop up
${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${ECOMM_URL_WITHOUT_CREDS}                     https://staging-web-flooranddecor.demandware.net


*** Test Cases ***
Verify Customer Registration As Homeowner In Cto Connect
    [Documentation]  Register a new customer as homeowner and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner  C_To_Connect  Smoke_Suite  Regression_Update

    Initialize Test Data Homeowner
    #Open The Staging Ecomm
    #Register A Customer On Cto Connect As  "Homeowner"
    #Login Into Ecomm    ${Cust_Email_Id_CtoConnect}    ${Cust_Password_CtoConnect}
    #${Customer_Number_CtoConnect} =  Get The Customer Number From Account Overview Page
    #Open Cto Connect App
    Register Or Update A Customer On Cto Connect    ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Get The Home Store Of The Customer
    Logout From Ecomm
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Email_Id_CtoConnect}
    ${Customer_Number_CtoConnect} =  Get The Customer Number Of The Customer From The Response
    Verify The Customer Contact Details In CRM Matches With Values Created In Cto Connect    ${Customer_Number_CtoConnect}
    Validate The Customer Contact Details Created In CtoConnect In Salesforce Through API's    ${Customer_Number_CtoConnect}
    #Delete The Customer From Salesforce Through API  ${Customer_Number_CtoConnect}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_CtoConnect}

Verify Customer Registration As Pro In Cto Connect
    [Documentation]  Register a new customer as Pro and verify the details in CRM and Salesforce Through API's
    [Tags]    test_pro  C_To_Connect  Smoke_Suite  Regression_Update
    Initialize Test Data Pro
    #Register A Customer On Cto Connect As  "Pro"
    #Login Into Ecomm    ${Cust_Email_Id_CtoConnect}    ${Cust_Password_CtoConnect}
    #${Customer_Number_CtoConnect} =  Get The Customer Number From Account Overview Page
    Register Or Update A Customer On Cto Connect    ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Get The Home Store Of The Customer
    Logout From Ecomm
    Sleep    15 s
    #Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_CtoConnect}
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Email_Id_CtoConnect}
    ${Customer_Number_CtoConnect} =  Get The Customer Number Of The Customer From The Response

    Verify The Customer Contact Details In CRM Matches With Values Created In Cto Connect    ${Customer_Number_CtoConnect}
    Validate The Customer Contact Details Created In CtoConnect In Salesforce Through API's    ${Customer_Number_CtoConnect}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CtoConnect}
    Delete The Customer From CRM Through Through API    ${Customer_Number_CtoConnect}

*** Keywords ***

Initialize Test Data Homeowner
    [Documentation]    Creates All The Test Data For Creating The Homeowner Customer 

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_CtoConnect} =  Catenate	SEPARATOR=	testCtoHOFN
    ${Cust_Last_Name_CtoConnect} =  Catenate	SEPARATOR=  testCtoHOLN
    ${Cust_Email_Id_CtoConnect} =  Catenate	    SEPARATOR=@  testctohots${Timestamp}  gmail.com
    ${Cust_CustType_CtoConnect} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_CtoConnect} =  convert to boolean  False
    ${Cust_Name_CtoConnect} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_CtoConnect}  ${Cust_Last_Name_CtoConnect}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_CtoConnect}  Household
    ${Cust_Password_CtoConnect} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_CtoConnect} =  convert to boolean  False
    ${Cust_PhoneNumber_CtoConnect} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_OriginSystem_CtoConnect} =  Catenate	 SEPARATOR=	  C to Connect
    ${Cust_ProSubType_CtoConnect} =  Set Variable  ${EMPTY}

    set suite variable  ${Cust_First_Name_CtoConnect}
    set suite variable  ${Cust_Last_Name_CtoConnect}
    set suite variable  ${Cust_Email_Id_CtoConnect}
    set suite variable  ${Cust_Password_CtoConnect}
    set suite variable  ${Cust_Is_Pro_CtoConnect}
    set suite variable  ${Cust_CustType_CtoConnect}
    set suite variable  ${Cust_Marketing_Opt_In_CtoConnect}
    set suite variable  ${Cust_Name_CtoConnect}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_PhoneNumber_CtoConnect}
    Set Suite Variable  ${Cust_OriginSystem_CtoConnect}
    Set Suite Variable    ${Cust_ProSubType_CtoConnect}

    &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_CtoConnect}
                             ...    LastName        ${Cust_Last_Name_CtoConnect}
                             ...    Email           ${Cust_Email_Id_CtoConnect}
                             ...    CustomerType    ${Cust_CustType_CtoConnect}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_CtoConnect}
                             ...    PhoneNumber     ${Cust_PhoneNumber_CtoConnect}
                             ...    Name            ${Cust_Name_CtoConnect}
                             ...    Password        ${Cust_Password_CtoConnect}
                             ...    IsPro           ${Cust_Is_Pro_CtoConnect}

    Set Test Variable    ${Cust_Data_Create_Dict}

    

Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_CtoConnect} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_CtoConnect} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_CtoConnect} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_CustType_CtoConnect} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_CtoConnect} =  convert to boolean  True
    ${Cust_Name_CtoConnect} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_CtoConnect}  ${Cust_Last_Name_CtoConnect}
    ${Cust_Password_CtoConnect} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_CtoConnect} =  convert to boolean  True
    ${Cust_CompanyName} =  Set Variable   Flooring Services Inc
    ${Cust_PhoneNumber_CtoConnect} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_OriginSystem_CtoConnect} =  Catenate	 SEPARATOR=	  C to Connect
    ${Cust_ProSubType} =  Set Variable  General Contractor
    ${Cust_ProSubType_CtoConnect} =  Set Variable  General Contractor

    set suite variable  ${Cust_First_Name_CtoConnect}
    set suite variable  ${Cust_Last_Name_CtoConnect}
    set suite variable  ${Cust_Email_Id_CtoConnect}
    set suite variable  ${Cust_Password_CtoConnect}
    set suite variable  ${Cust_Is_Pro_CtoConnect}
    set suite variable  ${Cust_CustType_CtoConnect}
    set suite variable  ${Cust_Marketing_Opt_In_CtoConnect}
    set suite variable  ${Cust_Name_CtoConnect}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_PhoneNumber_CtoConnect}
    Set Suite Variable  ${Cust_OriginSystem_CtoConnect}
    Set Suite Variable    ${Cust_ProSubType_CtoConnect}

    &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_CtoConnect}
                             ...    LastName        ${Cust_Last_Name_CtoConnect}
                             ...    Email           ${Cust_Email_Id_CtoConnect}
                             ...    CustomerType    ${Cust_CustType_CtoConnect}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_CtoConnect}
                             ...    PhoneNumber     ${Cust_PhoneNumber_CtoConnect}
                             ...    Name            ${Cust_Name_CtoConnect}
                             ...    Password        ${Cust_Password_CtoConnect}
                             ...    IsPro           ${Cust_Is_Pro_CtoConnect}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_ProSubType}

    Set Test Variable    ${Cust_Data_Create_Dict}
    

Cleanup Resources
    close all browsers
    
