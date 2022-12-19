*** Settings ***
Documentation    Verify All Customer Update Scenarios Through Website CtoConnect

Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Ecomm/CtoConnectLibrary.robot

Suite Setup     Intialize Setup
Suite Teardown  Close All Browsers
Force Tags              c_to_connect

*** Variables ***
${My_Project_URL}           https://myproject-qa.app-dev.floordecor.com/login
${BROWSER}                  Chrome
${MY_Project_Username}      102
${MY_Project_Password}      102
${MY_Project_Store}         104
${ECOMM_URL}                https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account

*** Test Cases ***

TC1: Verify Customer Update From Ecomm Through CtoConnect-Scenario 1
    [Documentation]  Existing customer is available in CRM/SF with customer type as Pro and PPR opted in and email opted in.
     ...    Now through Ctoconnect,using same email id select customer type as Homeowner and email flag as optout.
     ...    Make sure First name and last name is different from SF data.
     ...    Validate in CRM/SF that contact updated only email optin flag and other fields first name,last name,email should not be updated.
    [Tags]  Scenario_1
    #Initialize Test Data  Scenario_1
    Initialize Test Data  Pro_Enroll_PPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Open Cto Connect App
    Register Or Update A Customer On Cto Connect    ${Cust_Data_Update_Dict}
    Sleep    30 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email   ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Data In CRM After The Customer Is Updated In CtoConnect    ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In CtoConnect    ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

TC2: Verify Customer Update From Ecomm Through CtoConnect-Scenario 2
    [Documentation]  Existing customer is available in CRM/SF with customer type as Homeowner and email opted out.
    ...  Now through Ctoconnect,  using same email id select customer type as pro and email flag as optin with different first name and last name.
    ...  Validate in CRM/SF that contact with email id is updated only  email optin flag.
    [Tags]  Scenario_2
    #Initialize Test Data  Scenario_1
    Initialize Test Data  Scenario_2
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open Cto Connect App
    Register Or Update A Customer On Cto Connect    ${Cust_Data_Update_Dict}
    Sleep    30 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In CtoConnect    ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In CtoConnect    ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

TC3: Verify Customer Update From Ecomm Through CtoConnect-Scenario 3
    [Documentation]  Existing customer is available in CRM/SF with customer type as pro and email is blank and with a valid phone number.
    ...  Now through Ctoconnect add different first name, last name, email address, customer type as Homeowner with  same phone number (as in SF).
    ...  Validate in CRM/SF only email should be updated.
    [Tags]  Scenario_3
    #Initialize Test Data  Scenario_1
    Initialize Test Data  Scenario_3
    ${Customer_Number_Pro} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open Cto Connect App
    Register Or Update A Customer On Cto Connect    ${Cust_Data_Update_Dict}
    Sleep    30 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_Pro}
    Validate The Customer Data In CRM After The Customer Is Updated In CtoConnect    ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In CtoConnect    ${Customer_Number_Pro}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}

TC4: Verify Customer Update From Ecomm Through CtoConnect-Scenario 4
    [Documentation]  Existing Homeowner customer is available in CRM/SF with blank First name, valid last name, blank phone number, valid email address and opted in.
     ...    Now through create a contact with first name, different last name, email address and valid phone number, customer type to Pro.
     ...    Validate in CRM/SF, first name, phone number are updated, last name and customer type should not be changed.
    [Tags]  Scenario_4
    #Initialize Test Data  Scenario_1
    Initialize Test Data  Scenario_4
    ${Customer_Number_Ho} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Sleep    5 seconds
    Update The Customer Contact Details In SF  ${Customer_Number_Ho}  ${Cust_Update_Body_SF}
    Sleep    15 seconds
    Open Cto Connect App
    Register Or Update A Customer On Cto Connect    ${Cust_Data_Update_Dict}
    Sleep    30 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_Ho}
    Validate The Customer Data In CRM After The Customer Is Updated In CtoConnect    ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In CtoConnect    ${Customer_Number_Ho}  ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number_Ho}
    Delete The Customer From Salesforce Through API    ${Customer_Number_Ho}

*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Pro_Enroll_PPR'
        ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_Pro_PPR_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_CompanyName} =  Set Variable  Johnson Flooring Services
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String  length=7  chars=[NUMBERS]
        ${Cust_HomeStore_Zipcode_Ecomm} =  Set Variable  75234
        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  Texas
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033
        ${Cust_General_Opt_In} =  convert to boolean  True
        ${Cust_PPR_Marketing_OptIn} =  convert to boolean  True

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       ${Cust_HomeStore_Zipcode_Ecomm}
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem   Website - Preference Center
                             ...    PPRMarketingOptIn   ${Cust_PPR_Marketing_OptIn}
                             ...    PrimaryStore    104

        ${EmailOptIn_Updated} =  Convert To Boolean    False

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} update
                             ...    LastName        ${Cust_Last_Name_Ecomm} update
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    Homeowner
                             ...    EmailOptIn      ${EmailOptIn_Updated}
                             ...    PhoneNumber     469${Cust_PhoneNumber_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    EmailOptIn      ${EmailOptIn_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Scenario_2'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_MyProject}  Household
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject} update
                             ...    LastName        ${Cust_Last_Name_MyProject} update
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Password        ${Cust_Password_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Password        ${Cust_Password_Ecomm}

        Set Test Variable    ${Cust_Data_Expected_Dict}

    END

    IF  '${Scenario}' == 'Scenario_3'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType_MyProject} =  Set Variable    General Contractor
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Email_Updated} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_Pro_SubType_Updated} =  Set Variable    Flooring Installer
        ${Cust_CompanyName_Updated} =  Set Variable    Flooring Installer Company
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    ProSubType      ${Cust_Pro_SubType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject} Update
                             ...    LastName        ${Cust_Last_Name_MyProject} Update
                             ...    Email           ${Cust_Email_Updated}
                             ...    CustomerType    Homeowner
                             ...    EmailOptIn      False
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Password        ${Cust_Password_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Updated}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    EmailOptIn      False
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Password        ${Cust_Password_Ecomm}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Scenario_4'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_MyProject}  Household
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  firstName  ${EMPTY}

        Set Test Variable    ${Cust_Update_Body_SF}
        
        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=10  chars=[NUMBERS]
        
        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject} update
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_Updated}
                             ...    Password        ${Cust_Password_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject} update
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_Updated}
                             ...    Password        ${Cust_Password_Ecomm}

        Set Test Variable    ${Cust_Data_Expected_Dict}

    END


Create A New Customer On MyProject
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    [Return]  ${Customer_Number_MyProject}

Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 20 seconds
    set suite variable  ${Implicit_Wait_Time}
    #Delete All Cookies