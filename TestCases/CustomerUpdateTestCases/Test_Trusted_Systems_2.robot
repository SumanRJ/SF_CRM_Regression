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
Resource              ../../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource              ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource              ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot
Resource    ../../Resources/IME/IMEAPI_Customer_Creation.robot
Resource    ../../Resources/Salesforce/SalesforceLibrary.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

#${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104

*** Test Cases ***

TC13: Verify Trusted System For A HO Contact From Website Design Appointment
    [Documentation]  Automate update scenario for a homeowner from website design appointment and validate CRM/SF as per trusted guidelines doc(Values should update only when they are blank in CRM/SF)
    [Tags]  test_trustedsystem_EcommDS_Ho
    Initialize Test Data  Web_Design_Scheduler_Ho
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC14: Verify Trusted System For A PRO PPR Contact From Website Design Appointment
    [Documentation]  Automate update scenario for a Pro PPR account from website design appointment and validate CRM/SF as per trusted guidelines doc(Values should update only when they are blank in CRM/SF)
    [Tags]  test_trustedsystem_EcommDS_ProPPR
    Initialize Test Data  Web_Design_Scheduler_ProPPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Delete The Customer From Salesforce Through API    ${Customer_Number}
    Delete The Customer From CRM Through Through API  ${Customer_Number}

TC15: Verify Trusted System For IME API For A HO Contact With Blank Email Id
    [Documentation]  Create a Homeowner account without email id and with phone number then using IME add email id for that phone number.Should update email address on existing contact in CRM/SF
    [Tags]  test_trustedsystem_IMEAPI_HO_1  CRM_Regression
    Initialize Test Data  IMEAPI_HO_Email_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Make The Post Request To The IME API Endpoint For Customer Update  ${Post_Body_IME_API}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API    ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's   ${Customer_Number}   ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

TC16: Verify Trusted System For IME API For A HO Contact With Blank Phone Number
    [Documentation]  Create a Homeowner account without Phone number and with email id then using IME add phone number for that email id.Should update phone number on existing contact in CRM/SF
    [Tags]  test_trustedsystem_IMEAPI_HO_2  CRM_Regression

    Initialize Test Data  IMEAPI_HO_Phone_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Make The Post Request To The IME API Endpoint For Customer Update  ${Post_Body_IME_API}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API    ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's   ${Customer_Number}   ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

TC17: Verify Trusted System For IME API For A HO Contact Without Any Blank Values
    [Documentation]  Create a contact with email id and phone number. Update first name,last name, email id on existing contact and validate contact info is not updated in CRM/SF
    [Tags]  test_trustedsystem_IMEAPI_HO_3  CRM_Regression

    Initialize Test Data  IMEAPI_HO_Without_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Make The Post Request To The IME API Endpoint For Customer Update   ${Post_Body_IME_API}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API    ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's   ${Customer_Number}   ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

TC18: Verify Trusted System For IME API For A HO Contact With Blank Email Id And C2P Enrolled
    [Documentation]  Create a Homeowner account without email id and with phone number then using IME add email id for that phone number.Should update email address on existing contact in CRM/SF
    [Tags]  test_trustedsystem_IMEAPI_HO_1_C2P  CRM_Regression  C2P_IME_Blank_Email
    Initialize Test Data  IMEAPI_HO_Email_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Sleep    8 s


    Make The Post Request To The IME API Endpoint For Customer Update  ${Post_Body_IME_API}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API    ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's   ${Customer_Number}   ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

TC19: Verify Trusted System For IME API For A HO Contact With Blank Phone Number And C2P Enrolled
    [Documentation]  Create a Homeowner account without Phone number and with email id then using IME add phone number for that email id.Should update phone number on existing contact in CRM/SF
    [Tags]  test_trustedsystem_IMEAPI_HO_2  CRM_Regression  C2P_IME_Blank_Phone

    Initialize Test Data  IMEAPI_HO_Phone_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Sleep    8 s

    Make The Post Request To The IME API Endpoint For Customer Update  ${Post_Body_IME_API}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API    ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's   ${Customer_Number}   ${Cust_Data_Expected_Dict}
    Delete The Customer From CRM Through Through API    ${Customer_Number}
    Delete The Customer From Salesforce Through API    ${Customer_Number}

*** Keywords ***
Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Web_Design_Scheduler_Ho'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Email_Id_MyProject_Updated} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com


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
                             ...    FirstName       Update ${Cust_First_Name_MyProject}
                             ...    LastName        Update ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject_Updated}
                             ...    CustomerType    Homeowner
                             ...    CompanyName     Updated ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject_Updated}
                             ...    CustomerType     Homeowner
                             ...    CompanyName      ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber      972${Cust_PhoneNumber_MyProject}
                             ...    LastUpdatedSystem   Website - Designer Scheduler
                             ...    OriginSystem     MyProject - Add Customer Page
        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Web_Design_Scheduler_ProPPR'
        ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  False
        ${Cust_Pro_PPR_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_CompanyName} =  Set Variable  Johnson Flooring Services
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String  length=7  chars=[NUMBERS]
        ${Cust_HomeStore_Zipcode_Ecomm} =  Set Variable  75234
        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  TX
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
                             ...    PPRMarketingOptIn   ${Cust_PPR_Marketing_OptIn}
                             ...    PrimaryStore    104
        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_Marketing_Opt_In_Updated} =  Convert To Boolean    True
        ${Cust_PPR_Opt_In_Updated} =  Convert To Boolean    False

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       Update ${Cust_First_Name_Ecomm}
                             ...    LastName        Update ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    Pro
                             ...    CompanyName     Updated ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber_Ecomm}
                             ...    ProSubType      Property Manager
        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_Ecomm}
                             ...    LastName         ${Cust_Last_Name_Ecomm}
                             ...    Email            ${Cust_Email_Id_Ecomm}
                             ...    CustomerType     Pro
                             ...    CompanyName      ${Cust_CompanyName}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber      214${Cust_PhoneNumber_Ecomm}
                             ...    LastUpdatedSystem   Website - Designer Scheduler
                             ...    OriginSystem     Website - Account Creation
                             ...    ProSubType       Property Manager

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'IMEAPI_HO_Email_Blank'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Email_Id_MyProject_Updated} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com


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

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name_MyProject}
                             ...    LastName                ${Cust_Last_Name_MyProject}
                             ...    Email                   972${Cust_PhoneNumber_MyProject}

        Set Test Variable    ${Cust_SF_Dict}

        ${Cust_ID_IME} =  Generate Random String    length=9  chars=[NUMBERS]
        ${Cust_OriginSystem_IME} =  Catenate	 SEPARATOR=   IME
        ${Cust_PhoneNumber_IME} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Address1_IME} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City_IME} =  Set Variable    Dallas
        ${Cust_Zipcode_IME} =  Set Variable    75234
        ${Cust_State_IME} =  Set Variable    TX

        &{Post_Body_IME_API} =  Create Dictionary
                                ...     customerId=${Cust_ID_IME}
                                ...     firstName=${Cust_First_Name_MyProject} Update
                                ...     lastName=${Cust_Last_Name_MyProject} Update
                                ...     company=${Cust_CompanyName_MyProject} Update
                                ...     phone=972${Cust_PhoneNumber_MyProject}
                                ...     email=${Cust_Email_Id_MyProject_Updated}
                                ...     billingAddress1=${Cust_Address1_IME}
                                ...     billingCity=${Cust_City_IME}
                                ...     billingState=${Cust_State_IME}
                                ...     billingZip=${Cust_Zipcode_IME}
                                ...     shippingAddress1=${Cust_Address1_IME}
                                ...     shippingCity=${Cust_City_IME}
                                ...     shippingState=${Cust_State_IME}
                                ...     shippingZip=${Cust_Zipcode_IME}

        Set Test Variable    ${Post_Body_IME_API}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject_Updated}
                             ...    CustomerType     Homeowner
                             ...    CompanyName      ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber      972${Cust_PhoneNumber_MyProject}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'IMEAPI_HO_Phone_Blank'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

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

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name_MyProject}
                             ...    LastName                ${Cust_Last_Name_MyProject}
                             ...    Email                   ${Cust_Email_Id_MyProject}

        Set Test Variable    ${Cust_SF_Dict}

        ${Cust_ID_IME} =  Generate Random String    length=9  chars=[NUMBERS]
        ${Cust_OriginSystem_IME} =  Catenate	 SEPARATOR=   IME
        ${Cust_PhoneNumber_IME} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Address1_IME} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City_IME} =  Set Variable    Dallas
        ${Cust_Zipcode_IME} =  Set Variable    75234
        ${Cust_State_IME} =  Set Variable    TX
        ${Cust_Phone_MyProject_Updated} =  Generate Random String    length=10  chars=[NUMBERS]

        &{Post_Body_IME_API} =  Create Dictionary
                                ...     customerId=${Cust_ID_IME}
                                ...     firstName=${Cust_First_Name_MyProject} Update
                                ...     lastName=${Cust_Last_Name_MyProject} Update
                                ...     company=${Cust_CompanyName_MyProject} Update
                                ...     phone=${Cust_Phone_MyProject_Updated}
                                ...     email=${Cust_Email_Id_MyProject}
                                ...     billingAddress1=${Cust_Address1_IME}
                                ...     billingCity=${Cust_City_IME}
                                ...     billingState=${Cust_State_IME}
                                ...     billingZip=${Cust_Zipcode_IME}
                                ...     shippingAddress1=${Cust_Address1_IME}
                                ...     shippingCity=${Cust_City_IME}
                                ...     shippingState=${Cust_State_IME}
                                ...     shippingZip=${Cust_Zipcode_IME}

        Set Test Variable    ${Post_Body_IME_API}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject}
                             ...    CustomerType     Homeowner
                             ...    CompanyName      ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber      ${Cust_Phone_MyProject_Updated}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'IMEAPI_HO_Without_Blank'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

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

        ${Cust_ID_IME} =  Generate Random String    length=9  chars=[NUMBERS]
        ${Cust_OriginSystem_IME} =  Catenate	 SEPARATOR=   IME
        ${Cust_PhoneNumber_IME} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Address1_IME} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City_IME} =  Set Variable    Dallas
        ${Cust_Zipcode_IME} =  Set Variable    75234
        ${Cust_State_IME} =  Set Variable    TX

        &{Post_Body_IME_API} =  Create Dictionary
                                ...     customerId=${Cust_ID_IME}
                                ...     firstName=${Cust_First_Name_MyProject} Update
                                ...     lastName=${Cust_Last_Name_MyProject} Update
                                ...     company=${Cust_CompanyName_MyProject} Update
                                ...     phone=${Cust_PhoneNumber_MyProject}
                                ...     email=update${Cust_Email_Id_MyProject}
                                ...     billingAddress1=${Cust_Address1_IME}
                                ...     billingCity=${Cust_City_IME}
                                ...     billingState=${Cust_State_IME}
                                ...     billingZip=${Cust_Zipcode_IME}
                                ...     shippingAddress1=${Cust_Address1_IME}
                                ...     shippingCity=${Cust_City_IME}
                                ...     shippingState=${Cust_State_IME}
                                ...     shippingZip=${Cust_Zipcode_IME}

        Set Test Variable    ${Post_Body_IME_API}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject}
                             ...    CustomerType     Homeowner
                             ...    CompanyName      ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber      ${Cust_PhoneNumber_MyProject}

        Set Test Variable    ${Cust_Data_Expected_Dict}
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
    RETURN  ${Customer_Number_MyProject}