*** Settings ***

Documentation         Automate  Customer details update Scenarios from Billing checkout page

Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../Resources/CRM/CRMMyProjectValidations.robot
Resource              ../../Resources/Ecomm/GuestCheckoutLibrary.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources
Test Teardown         Close All Browsers

*** Variables ***

#${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}      102
${MY_Project_Password}      102
${MY_Project_Store}         104

*** Test Cases ***

Verify Customer Update For Homeowner Customer With Email Optout
    [Documentation]  Login with existing customer in ecomm with type as Homeowner and email flag as optout.
    ...  Make sure user updated First name, last name, email address, phone number, customer type and optin flag on checkout billing page.
    ...  Validate in CRM/SF only email optin flag should update and none of the existing data should be updated.
    [Tags]    test_homeowner  Regression_Customer_Update  Regression_Update  CRM_Regression

    Initialize Test Data  Scenario_1
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    #Update The Customer Contact Details In SF  ${Customer_Number_HO}  ${Cust_Update_Body_SF}
    Sleep    10 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On Ecomm Through Billing Checkout Page  ${Cust_Data_Update_Dict}
    Sleep    30 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_HO}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number_HO}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_HO}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_HO}

Verify Customer Update For Pro Customer With Email Optin
    [Documentation]  Login with existing customer in ecomm with type as Pro and email flag as optin.
    ...  Make sure user updated First name, last name, email address, phone number, customer type and optin flag on checkout billing page.
    ...  Validate in CRM/SF only email optin flag should update and none of the existing data should be updated.
    [Tags]    test_pro  Regression_Customer_Update1

    Initialize Test Data  Scenario_2
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Get The Customer Number From Account Overview Page
    #Update The Customer Contact Details In SF  ${Customer_Number_Pro}  ${Cust_Update_Body_SF}
    Sleep    10 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On Ecomm Through Billing Checkout Page  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_Pro}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Create_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}
    Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    Delete The Customer From CRM Through Through API  ${Customer_Number_Pro}

Verify Customer Update For Pro Customer With Email Optout And Blank Phone Number
    [Documentation]  Login with existing customer without contact number,first name in ecomm with type as Pro and email flag as optout.
    ...  Make sure user updated First name, last name, email address, phone number, customer type and optin flag on checkout billing page.
    ...  Validate in CRM/SF only email optin flag,First name and contact number should update and none of the existing data should be updated.
    [Tags]    test_pro_2  Regression_Customer_Update  Regression_Update  CRM_Regression

    Initialize Test Data  Scenario_3
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Get The Customer Number From Account Overview Page
    Sleep    10 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    Update The Customer Contact Details In SF  ${Customer_Number_Pro}  ${Cust_Update_Body_SF}
    Sleep    15 s
    Update The Pro Customer On Ecomm Through Billing Checkout Page  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_Pro}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number_Pro}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_Pro}

*** Keywords ***
Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Scenario_1'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name}  Household
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone    628${Cust_PhoneNumber}

        ${Cust_Address1} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City} =  Set Variable    Dallas
        ${Cust_Zipcode} =  Set Variable    75234
        ${Cust_State_Ecomm} =  Set Variable    TX
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Pro
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=7  chars=[NUMBERS]

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Updated
                             ...    LastName        ${Cust_Last_Name} Updated
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Updated}
                             ...    Name            ${Cust_Name}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    State           ${Cust_State_Ecomm}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    Address1        ${Cust_Address1}
                             ...    OriginSystem    Website - Account Creation


        Set Test Variable    ${Cust_Data_Expected_Dict}
        Set Test Variable    ${Cust_Data_Create_Dict}
        Set Test Variable    ${Cust_Update_Body_SF}
        Set Test Variable    ${Cust_Data_Update_Dict}
        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}
    END

    IF  '${Scenario}' == 'Scenario_2'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     628${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone    214${Cust_PhoneNumber}

        ${Cust_Address1} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City} =  Set Variable    Dallas
        ${Cust_Zipcode} =  Set Variable    75234
        ${Cust_State_Ecomm} =  Set Variable    Texas
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  False
        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=7  chars=[NUMBERS]

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Updated
                             ...    LastName        ${Cust_Last_Name} Updated
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Updated}
                             ...    Name            ${Cust_Name}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    Zipcode         ${Cust_Zipcode}

        Set Test Variable    ${Cust_Data_Create_Dict}
        Set Test Variable    ${Cust_Update_Body_SF}
        Set Test Variable    ${Cust_Data_Update_Dict}
        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}
    END

    IF  '${Scenario}' == 'Scenario_3'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    Address1        11700 Luna Road
                             ...    City            Dallas
                             ...    State           TX
                             ...    Zipcode         75234
                             ...    HomeStore       104

        ${Cust_Address1} =  Set Variable  11700 Luna Road
        ${Cust_City} =  Set Variable    Dallas
        ${Cust_Zipcode} =  Set Variable    75234
        ${Cust_State_Ecomm} =  Set Variable    Texas
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=7  chars=[NUMBERS]

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone    ${EMPTY}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Updated
                             ...    LastName        ${Cust_Last_Name} Updated
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    State           TX


        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    Address1        ${Cust_Address1}
                             ...    OriginSystem    Website - Account Creation

        Set Test Variable    ${Cust_Data_Expected_Dict}
        Set Test Variable    ${Cust_Data_Create_Dict}
        Set Test Variable    ${Cust_Data_Update_Dict}
        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}
        Set Test Variable    ${Cust_Update_Body_SF}
    END


Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	10 seconds
    set global variable  ${Implicit_Wait_Time}

Cleanup Resources
    Close All Browsers

