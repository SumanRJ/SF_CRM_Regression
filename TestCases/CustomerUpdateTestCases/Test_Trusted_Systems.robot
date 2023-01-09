*** Settings ***

Documentation       Validate Different Trusted Systems To Make The Updates and Verify The Customer Data Validations

Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../Resources/CRM/CRMMyProjectValidations.robot
Resource               ../../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource    ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource    ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource    ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

${BROWSER}                                     Chrome
${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104

*** Test Cases ***

TC1: Verify Trusted System For MyProject
    [Documentation]  Verify Trusted System Validations For MyProject
    [Tags]    test_trustedsystem_myproject  Regression_Customer_Update

    Initialize Test Data  Test_MyProject
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}

TC2: Verify Trusted System For Ecomm Account Page Update
    [Documentation]  Verify Trusted System Validations For Ecomm Account Page Update
    [Tags]  test_trustedsystem_webaccountupdate
    Initialize Test Data  Test_WebAccountUpdate
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    30 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer Personal Details On The Account Edit Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    30 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number}  ${Cust_Data_Update_Dict}
    Delete The Customer From Salesforce Through API    ${Customer_Number}
    Delete The Customer From CRM Through Through API  ${Customer_Number}

TC3: Verify Trusted System For Web Guest Checkout
    [Documentation]  Verify Trusted System Validations For Web Guest Checkout
    [Tags]  test_trustedsystem_webguestcheckout
    Initialize Test Data  Web_Checkout
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Sleep  15 seconds
    Open The Staging Ecomm
    Register A Customer In Ecomm Website Through Guest Checkout  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Delete The Customer From Salesforce Through API    ${Customer_Number}
    Delete The Customer From CRM Through Through API  ${Customer_Number}

TC4: Verify Trusted System For Web Authenticated Checkout
    [Documentation]  Verify Trusted System Validations For Web Autenticated Checkout.Login with existing customer without contact number,first name in ecomm with type as Pro and email flag as optout.
    ...  Make sure user updated First name, last name, email address, phone number, customer type and optin flag on checkout billing page.
    ...  Validate in CRM/SF only email optin flag,First name and contact number should update and none of the existing data should be updated.
    [Tags]  test_trustedsystem_webauthcheckout

    Initialize Test Data  Web_Auth_Checkout
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Get The Customer Number From Account Overview Page
    Sleep    15 seconds

    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response

    Update The Customer Contact Details In SF  ${Customer_Number_Pro}  ${Cust_Update_Body_SF}
    Sleep    30 seconds

    Update The Customer On Ecomm Through Billing Checkout Page  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_Pro}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number_Pro}  ${Cust_Data_Expected_Dict}
    Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    Delete The Customer From CRM Through Through API  ${Customer_Number_Pro}

TC5: Verify Trusted System For Website Design Scheduler
    [Documentation]  Existing customer is available in CRM/SF with customer type as pro and email is blank and a phone number.
    ...   create a design appointment with  email id  and same phone number from SF. Update Pro subtype and company name  to different values from values on contact.
    ...  Validate in CRM/SF email, pro subtype and company should be updated.
    [Tags]  test_trustedsystem_design
    Initialize Test Data  Web_Design_Scheduler
    ${Customer_Number_Pro} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 3  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 3  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}

*** Keywords ***
Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Test_MyProject'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    General Contractor
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  False

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    Password        ${Cust_Password}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_Pro_SubType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     update ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_Pro_SubType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     469${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Test_WebAccountUpdate'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  False
        ${Cust_Email_Id_Updated} =  Catenate	    SEPARATOR=@  testfntsupdate${Timestamp}  test.com
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    General Contractor

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    Pro
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_Pro_SubType}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Web_Checkout'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    General Contractor

        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_Pro_SubType}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_Data_Create_Dict['PhoneNumber']}

        Set Test Variable    ${Cust_Data_Expected_Dict}

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone    ${EMPTY}

        Set Test Variable    ${Cust_Update_Body_SF}
    END

    IF  '${Scenario}' == 'Web_Auth_Checkout'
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

        ${Cust_Address1} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City} =  Set Variable    Dallas
        ${Cust_Zipcode} =  Set Variable    75234
        ${Cust_State_Ecomm} =  Set Variable    Texas
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Homeowner

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone    ${EMPTY}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Updated
                             ...    LastName        ${Cust_Last_Name} Updated
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    Zipcode         ${Cust_Zipcode}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_Data_Update_Dict['PhoneNumber']}

        Set Test Variable    ${Cust_Data_Expected_Dict}
        Set Test Variable    ${Cust_Data_Create_Dict}
        Set Test Variable    ${Cust_Data_Update_Dict}
        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}
        Set Test Variable    ${Cust_Update_Body_SF}
    END

    IF  '${Scenario}' == 'Web_Design_Scheduler'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType_MyProject} =  Set Variable    General Contractor
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Email_Updated} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_Pro_SubType_Updated} =  Set Variable    Flooring Installer
        ${Cust_CompanyName_Updated} =  Set Variable    Flooring Installer Company



        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    ProSubType      ${Cust_Pro_SubType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     628${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Updated}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_Updated}
                             ...    ProSubType      ${Cust_Pro_SubType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     628${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END


Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 18 seconds
    set global variable  ${Implicit_Wait_Time}

Cleanup Resources
    Close All Browsers

Create A New Customer On MyProject
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    [Return]  ${Customer_Number_MyProject}