*** Settings ***
Documentation  This Robot Suite Contains All The Negative Scenarios Associated With A Customer Contact From Different Origin Systems

Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/CRM/CRMAPILibrary.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource    ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource    ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot
Resource    ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources
Library    Collections

*** Variables ***

#${BROWSER}                                    Chrome
#${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${My_Project_URL}                             https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                        102
${MY_Project_Password}                        102
${MY_Project_Store}                           104

*** Test Cases ***
Verify Customer Registration Flow Through Ecomm With Duplicate Email Id
    [Documentation]  User able to register in ecomm with same email address which already exists in CRM/SF, We should not create new contact in CRM .
    [Tags]  test_duplicate_email  Regression_Customer_Negative

    Initialize Test Data  Test_Duplicate_Email
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Set To Dictionary  ${Cust_Data_Create_Dict}   State=TX
    Register A Customer In Ecomm Through Catalog Request As Homeowner  ${Cust_Data_Create_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In ES CRM For The Contact With Duplicate EmailID  ${Cust_Data_Create_Dict}
    Validate The Customer Data In SF For The Contact With Duplicate EmailID  ${Customer_Number}  ${Cust_Data_Create_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

Verify Customer Registration Flow Through Ecomm Design Appointment With Duplicate Phone Number
    [Documentation]  Automate Customer registration flow through ecomm design appointment with duplicate phone number
    [Tags]  test_duplicate_phone    Regression_Customer_Negative

    Initialize Test Data  Test_Duplicate_Phone
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Update_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

Verify Customer Registration Flow Through Ecomm Design Appointment With Duplicate Email Id
    [Documentation]  User able to register in ecomm through design appointment with same email address which already exists in CRM/SF, We should not create new contact in CRM .
    [Tags]  test_duplicate_email_design
    Initialize Test Data  Test_Duplicate_Email_Design
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Update_Dict}
    #Delete The Customer From CRM Through Through API    ${Customer_Number}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}

*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Negative Scenarios
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}


    IF  '${Scenario}' == 'Test_Duplicate_Email'

        ${Cust_First_Name} =  Catenate	SEPARATOR=	testHOFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testHOLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}
        ${Cust_CompanyName_Expected} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name}  Household
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_OriginSystem} =  Catenate	 SEPARATOR=   MyProject - Add Customer Page
        ${Cust_LastSystemUpdated} =  Catenate	 SEPARATOR=   Website - Catalog
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Address1} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City} =  Set Variable    Dallas
        ${Cust_Zipcode} =  Set Variable    75234
        ${Cust_State} =  Set Variable    Texas

        &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name}
                                 ...    LastName        ${Cust_Last_Name}
                                 ...    Email           ${Cust_Email_Id}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    CompanyName     ${Cust_CompanyName_Expected}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                                 ...    PhoneNumber     972${Cust_PhoneNumber}
                                 ...    Name            ${Cust_Name}
                                 ...    Address1        ${Cust_Address1}
                                 ...    City            ${Cust_City}
                                 ...    State           ${Cust_State}
                                 ...    Zipcode         ${Cust_Zipcode}
                                 ...    OriginSystem    ${Cust_OriginSystem}
                                 ...    LastUpdatedSystem  ${Cust_LastSystemUpdated}
                                 ...    Password        TestAutomation123!

        Set Test Variable    ${Cust_Data_Create_Dict}
    END

    IF  '${Scenario}' == 'Test_Duplicate_Phone'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Email_Updated} =  Catenate	    SEPARATOR=@  testhots${Timestamp}  test.com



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
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Updated}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    LastUpdatedSystem   Website - Designer Scheduler
                             ...    OriginSystem    MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Test_Duplicate_Email_Design'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testhots${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Phone_Updated} =  Generate Random String    length=10  chars=[NUMBERS]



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
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_Phone_Updated}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    LastUpdatedSystem   Website - Designer Scheduler
                             ...    OriginSystem    MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	18 seconds
    set global variable  ${Implicit_Wait_Time}


Cleanup Resources
    close all browsers

Create A New Customer On MyProject
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    RETURN  ${Customer_Number_MyProject}