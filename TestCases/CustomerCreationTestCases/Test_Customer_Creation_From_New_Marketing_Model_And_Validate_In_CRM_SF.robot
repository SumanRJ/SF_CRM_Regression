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

Test Setup           Open Marketing Model Connect App
Test Teardown        Close All Browsers

*** Variables ***

#${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${ECOMM_URL_WITHOUT_CREDS}                     https://staging-web-flooranddecor.demandware.net


*** Test Cases ***
Verify Customer Registration As Homeowner In Marketing Model
    [Documentation]  Register a new customer as homeowner and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner  C_To_Connect  Smoke_Suite  Regression_Update1

    Initialize Test Data Homeowner
    Register Or Update A Customer On New Marketing Model    ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Verify The HO Customer Contact Details Created In Marketing Model In CRM    ${Cust_Data_Expected_Dict}
    Verify The HO Customer Contact Details Created In Marketing Model In SF    ${Customer_Number}  ${Cust_Data_Expected_Dict}




Verify Customer Registration As Pro In Marketing Model
    [Documentation]  Register a new customer as Pro and verify the details in CRM and Salesforce Through API's
    [Tags]    test_pro  C_To_Connect  Smoke_Suite  Regression_Update1

    Initialize Test Data Pro
    Register Or Update A Customer On New Marketing Model    ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Verify The Customer Contact Details Created In Marketing Model In CRM    ${Cust_Data_Expected_Dict}
    Verify The Customer Contact Details Created In Marketing Model In SF    ${Customer_Number}  ${Cust_Data_Expected_Dict}


*** Keywords ***

Initialize Test Data Homeowner
    [Documentation]    Creates All The Test Data For Creating The Homeowner Customer 

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}


    ${Cust_Email_Id_MediaMarketing} =  Catenate	    SEPARATOR=@  testctohots${Timestamp}  gmail.com
    ${Cust_CustType_MediaMarketing} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Marketing_Opt_In_MediaMarketing} =  convert to boolean  True
    ${Cust_Media_Marketing_Opt_In_MediaMarketing} =  convert to boolean  True



    &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    Email           ${Cust_Email_Id_MediaMarketing}
                             ...    CustomerType    ${Cust_CustType_MediaMarketing}

    Set Test Variable    ${Cust_Data_Create_Dict}

    &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    Email           ${Cust_Email_Id_MediaMarketing}
                             ...    CustomerType    ${Cust_CustType_MediaMarketing}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MediaMarketing}
                             ...    MediaOptIn      ${Cust_Media_Marketing_Opt_In_MediaMarketing}
                             ...    OriginSystem    Website - MarketingSignup
                             ...    LastUpdatedSystem   Website - MarketingSignup

    Set Test Variable    ${Cust_Data_Expected_Dict}

Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_MediaMarketing} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_MediaMarketing} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_MediaMarketing} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_CustType_MediaMarketing} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Name_MediaMarketing} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MediaMarketing}  ${Cust_Last_Name_MediaMarketing}
    ${Cust_Marketing_Opt_In_MediaMarketing} =  convert to boolean  True
    ${Cust_Media_Marketing_Opt_In_MediaMarketing} =  convert to boolean  True

    ${Cust_CompanyName} =  Set Variable   Flooring Services Inc
    ${Cust_PhoneNumber_MediaMarketing} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_ProSubType} =  Set Variable  Property Manager

    &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MediaMarketing}
                             ...    LastName        ${Cust_Last_Name_MediaMarketing}
                             ...    Email           ${Cust_Email_Id_MediaMarketing}
                             ...    CustomerType    ${Cust_CustType_MediaMarketing}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MediaMarketing}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MediaMarketing}
                             ...    Name            ${Cust_Name_MediaMarketing}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_ProSubType}

    Set Test Variable    ${Cust_Data_Create_Dict}
    
    &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MediaMarketing}
                             ...    LastName        ${Cust_Last_Name_MediaMarketing}
                             ...    Email           ${Cust_Email_Id_MediaMarketing}
                             ...    CustomerType    ${Cust_CustType_MediaMarketing}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MediaMarketing}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MediaMarketing}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_ProSubType}
                             ...    MediaOptIn      ${Cust_Media_Marketing_Opt_In_MediaMarketing}
                             ...    OriginSystem    Website - MarketingSignup
                             ...    LastUpdatedSystem   Website - MarketingSignup

    Set Test Variable    ${Cust_Data_Expected_Dict}
Cleanup Resources
    close all browsers
    
