*** Settings ***
Documentation    Verify All Customer Update Scenarios Through Website Design Appointment

Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource              ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot

Suite Setup     Intialize Setup
Suite Teardown  Close All Browsers

*** Variables ***
${My_Project_URL}           https://myproject-qa.app-dev.floordecor.com/login
${BROWSER}                  Chrome
${MY_Project_Username}      102
${MY_Project_Password}      102
${MY_Project_Store}         104
${ECOMM_URL}                https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account

*** Test Cases ***

TC1: Verify Customer Update From Ecomm Design Appointment-Scenario 1
    [Documentation]  Existing customer is available in CRM/SF with customer type as Pro and email opted in.
    ...  create a design appointment with same email id and phone number and select customer type as Homeowner and email flag as optout.
    ...  Make sure First name and last name is different from SF data.
    ...  Validate in CRM/SF that contact with email id  is updated only with email optout.
    [Tags]  Scenario_1  Regression_Customer_Update
    Initialize Test Data  Scenario_1
    ${Customer_Number_Pro} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Set Variable  910007345
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 1  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 1  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}

TC2: Verify Customer Update From Ecomm Design Appointment-Scenario 2
    [Documentation]  Existing customer is available in CRM/SF with customer type as Homeowner and email opted out.
    ...   create a design appointment with same email id  select customer type as pro, add Pro subtype and company name  and email flag as optin
    ...  Validate in CRM/SF that contact with email id  is updated with customer type, pro subtype, company name and email optin flag.
    [Tags]  Scenario_2  Regression_Customer_Update
    Initialize Test Data  Scenario_2
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 2  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 2  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    #Delete The Customer From CRM Through Through API    ${Customer_Number}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}

TC3: Verify Customer Update From Ecomm Design Appointment-Scenario 3
    [Documentation]  Existing customer is available in CRM/SF with customer type as pro and email is blank and a phone number.
    ...   create a design appointment with  email id  and same phone number from SF. Update Pro subtype and company name  to different values from values on contact.
    ...  Validate in CRM/SF email, pro subtype and company should be updated.
    [Tags]  Scenario_3  Regression_Customer_Update
    Initialize Test Data  Scenario_3
    ${Customer_Number_Pro} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 3  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 3  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}

TC4: Verify Customer Update From Ecomm Design Appointment-Scenario 4
    [Documentation]  Existing customer is available in CRM/SF with customer type as pro and phone number is blank and with a email id.
    ...   Now create a design appointment with  same email id  and a phone number.
    ...  Validate in CRM/SF phone number should be updated.
    [Tags]  Scenario_4  Regression_Customer_Update
    Initialize Test Data  Scenario_4
    ${Customer_Number_Pro} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 4  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 4  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}
    Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}

TC5: Verify Customer Update From Ecomm Design Appointment-Scenario 5
    [Documentation]  Existing customer is available in CRM/SF with customer type as homeowner with email id ,phone number and email opted in
    ...   Create a design appointment with same email id and update first name, last name, phone number, customer type to pro, pro subtype, company name , email optout.
    ...  Validate in CRM/SF customer type, pro subtype, company name, email flag should be updated
    [Tags]  Scenario_5  Regression_Customer_Update
    Initialize Test Data  Scenario_5
    ${Customer_Number} =   Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 5  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 5  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

TC6: Verify Customer Update From Ecomm Design Appointment-Scenario 6
    [Documentation]  Existing customer is available in CRM/SF with customer type as pro with email id ,phone number and email opted out.
    ...   Create a design appointment with same phone number and update first name, last name, email id, customer type to homeowner, email optin.
    ...  Validate in CRM/SF only email flag should be updated and remaining values should not be updated.    [Tags]  Scenario_6
    [Tags]  Scenario_6  Regression_Customer_Update
    Initialize Test Data  Scenario_6
    ${Customer_Number_Pro} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 6  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 6  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}
    Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}

*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Scenario_1'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType_MyProject} =  Set Variable    General Contractor
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_First_Name_Updated} =  Catenate	SEPARATOR=	testProFN Updated
        ${Cust_Last_Name_Updated} =  Catenate	SEPARATOR=	testProLN Updated
        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  False


        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    ProSubType      ${Cust_Pro_SubType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     214${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Updated}
                             ...    LastName        ${Cust_Last_Name_Updated}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    ProSubType      ${Cust_Pro_SubType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Scenario_2'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_MyProject}  Household
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Pro_SubType_Updated} =  Set Variable    General Contractor
        ${Cust_CompanyName_Updated} =  Set Variable    Flooring Services Company


        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     972${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    CompanyName     ${Cust_CompanyName_Updated}
                             ...    ProSubType      ${Cust_Pro_SubType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Scenario_3'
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

    IF  '${Scenario}' == 'Scenario_4'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_MyProject} =   Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType_MyProject} =  Set Variable    General Contractor
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=7  chars=[NUMBERS]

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
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    ProSubType      ${Cust_Pro_SubType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     302${Cust_PhoneNumber_Updated}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Scenario_5'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_MyProject}  Household
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  False
        ${Cust_Pro_SubType_Updated} =  Set Variable    General Contractor
        ${Cust_CompanyName_Updated} =  Set Variable    Flooring Services Company
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=7  chars=[NUMBERS]



        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     972${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    CompanyName     ${Cust_CompanyName_Updated}
                             ...    ProSubType      ${Cust_Pro_SubType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Updated}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Scenario_6'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType_MyProject} =  Set Variable    General Contractor
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_First_Name_Updated} =  Catenate	SEPARATOR=	testProFN Updated
        ${Cust_Last_Name_Updated} =  Catenate	SEPARATOR=	testProLN Updated
        ${Cust_CustType_Updated} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Email_Id_Updated} =  Catenate	    SEPARATOR=@  testhots${Timestamp}  test.com


        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    ProSubType      ${Cust_Pro_SubType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     972${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Updated}
                             ...    LastName        ${Cust_Last_Name_Updated}
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    ProSubType      ${Cust_Pro_SubType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Update_Dict}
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
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 18 seconds
    set suite variable  ${Implicit_Wait_Time}