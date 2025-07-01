*** Settings ***
Documentation    Verify Customer Registered From Ecomm Through Catalog Request Is Validated In Both CRM and Salesforce Through API's

Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/IME/IMEAPI_Customer_Creation.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers
Test Teardown         Close All Browsers
*** Variables ***


*** Test Cases ***

Verify Customer Registration As Homeowner In Ecomm Through Catalog Request
    [Documentation]  Register A New Customer As Homeowner In Ecomm Through Catalog Request And Verify The Details In CRM And Salesforce Through API's
    [Tags]    test_homeowner  Regression_Ecomm  Smoke_Suite  CRM_Regression

    Initialize Test Data
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request   ${Cust_Data_Create_Dict_Homeowner}
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Data_Create_Dict_Homeowner['Email']}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Catalog Request  ${Cust_Data_Create_Dict_Homeowner}
    Validate The Customer Contact Details Created Through Catalog Request In Ecomm In Salesforce Through API's    ${Customer_Number_CRM}  ${Cust_Data_Create_Dict_Homeowner}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration As Pro In Ecomm Through Catalog Request
    [Documentation]  Register A New Customer As Pro In Ecomm Through Catalog Request And Verify The Details In CRM And Salesforce Through API's
    [Tags]    test_pro  Regression_Ecomm  Smoke_Suite  CRM_Regression

    Initialize Test Data
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request   ${Cust_Data_Create_Dict_Pro}
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Data_Create_Dict_Pro['Email']}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Catalog Request    ${Cust_Data_Create_Dict_Pro}
    sleep  15s
    Validate The Customer Contact Details Created Through Catalog Request In Ecomm In Salesforce Through API's    ${Customer_Number_CRM}  ${Cust_Data_Create_Dict_Pro}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration Through IME API
    [Documentation]  Register A New Customer By Making A Post Request Through IME API And Verify Details IN CRM And SF
    [Tags]    IME_Cust_Registration  Regression_Customer_Creation  Smoke_Suite  Regression_Update  CRM_Regression
    Initialize Post Data For Customer Creation To Send The Post Request For The IME API
    Make The Post Request To The IME API Endpoint For Customer Creation  ${Post_Body_IME_API}
    ${Customer_Number_IME} =  Get The Customer Number From The IME Post Response
    Sleep    10 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number_IME}
    Verify The Customer Contact Details In CRM Matches With Values Created Through IME API
    Validate The Customer Contact Details Created Through IME API In Salesforce Through API's    ${Customer_Number_IME}
    Delete The Customer From Salesforce Through API    ${Customer_Number_IME}
    Delete The Customer From CRM Through Through API   ${Customer_Number_IME}


*** Keywords ***

Initialize Test Data

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_CompanyName_Expected} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  Household
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Catalog
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Catalog
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Pro_SubType_CRM_Expected} =  Set Variable    None
    ${Cust_Pro_SubType_SF_Expected} =  Set Variable    None
    ${Cust_Address1_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
    ${Cust_City_Ecomm} =  Set Variable    Dallas
    ${Cust_Zipcode_Ecomm} =  Set Variable    75234
    ${Cust_State_Ecomm} =  Set Variable    TX

    set suite variable  ${Cust_First_Name_Ecomm}
    set suite variable  ${Cust_Last_Name_Ecomm}
    set suite variable  ${Cust_Email_Id_Ecomm}
    set suite variable  ${Cust_Is_Pro_Ecomm}
    set suite variable  ${Cust_CustType_Ecomm}
    set suite variable  ${Cust_Marketing_Opt_In_Ecomm}
    set suite variable  ${Cust_Name_Ecomm}
    set suite variable  ${Cust_CompanyName_Expected}
    Set Suite Variable  ${Cust_OriginSystem_Ecomm}
    Set Suite Variable  ${Cust_LastSystemUpdated_Ecomm}
    Set Suite Variable  ${Cust_PhoneNumber_Ecomm}
    Set Suite Variable  ${Cust_Pro_SubType_CRM_Expected}
    Set Suite Variable  ${Cust_Pro_SubType_SF_Expected}

    Set Suite Variable  ${Cust_Address1_Ecomm}
    Set Suite Variable  ${Cust_City_Ecomm}
    Set Suite Variable  ${Cust_Zipcode_Ecomm}
    Set Suite Variable  ${Cust_State_Ecomm}

    &{Cust_Data_Create_Dict_Homeowner} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    CompanyName     ${Cust_CompanyName_Expected}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    PhoneNumber     ${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    Address1        11700 Luna Road
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    IsPro           ${Cust_Is_Pro_Ecomm}
                             ...    OriginSystem     ${Cust_OriginSystem_Ecomm}
                             ...    LastUpdatedSystem   ${Cust_LastSystemUpdated_Ecomm}
                             ...    ProSubType        None


    Set Test Variable    ${Cust_Data_Create_Dict_Homeowner}

    &{Cust_Data_Create_Dict_Pro} =  Create Dictionary
                             ...    FirstName       ProFirst
                             ...    LastName        ProLast
                             ...    Email           Pro${Cust_Email_Id_Ecomm}
                             ...    CustomerType    Pro
                             ...    CompanyName     ProTestCompany
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    PhoneNumber     ${Cust_PhoneNumber_Ecomm}
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    ProSubType      Installer
                             ...    IsPro           True
                             ...    OriginSystem      ${Cust_OriginSystem_Ecomm}
                             ...    LastUpdatedSystem   ${Cust_LastSystemUpdated_Ecomm}


    Set Test Variable    ${Cust_Data_Create_Dict_Pro}

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}
