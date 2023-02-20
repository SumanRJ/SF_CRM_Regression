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
Resource              ../../Resources/IME/IMEAPI_Customer_Creation.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

${BROWSER}                                     Chrome
${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104
${IME_URL}                                     https://fdazapidev.azure-api.net/ime-customer-feed-service/v1.0.0/customer/update
${TPP_URL}                                     https://flooranddecor--devint.sandbox.my.salesforce.com/services/apexrest/v1/thirdPartyPickup

*** Test Cases ***

TC1: Verify Trusted System For Web Authenticated Checkout For A HomeOwner Contact
    [Documentation]  Verify Trusted System Validations For Web Autenticated Checkout.Login with existing customer without contact number,first name in ecomm with type as Pro and email flag as optout.
    ...  Make sure user updated First name, last name, email address, phone number, customer type and optin flag on checkout billing page.
    ...  Validate in CRM/SF only email optin flag,First name and contact number should update and none of the existing data should be updated.
    [Tags]  test_trustedsystem_webauthcheckout

    Initialize Test Data  Test_Web_Auth_Checkout_HO
    #${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_MyProject_Create_Dict}

    Open The Staging Ecomm
    #Login Into Ecomm    ${Cust_Data_MyProject_Create_Dict['Email']}    ${Cust_Data_MyProject_Create_Dict['Password']}
    Register A Customer From Account Registration Page  ${Cust_Data_Ecomm_Create_Dict}
    Sleep    5 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Ecomm_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On Ecomm Through Billing Checkout Page  ${Cust_Data_AuthCheckout_Dict}
    Sleep    10 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_Pro}

TC2: Verify Trusted System For Web Authenticated Checkout For A Pro PPR Contact
    [Documentation]  Create a PRO PPR contact with email id and phone number.Update first name,last name,email id and address fields,
    ...  optin flag on existing contact number through authenticated checkout and validate only optin flag should be updated and other info should not updated in CRM/SF.
    ...  Validate First name, last name, email id, phone number,email optin, address fields (address1, address2, postal code, city and state) origin system and last updated system fields.
    [Tags]  test_trustedsystem_webauthcheckout_proppr
    Initialize Test Data  Test_Web_Auth_Checkout_ProPPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    10 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On Ecomm Through Billing Checkout Page  ${Cust_Data_AuthCheckout_Dict}
    Sleep    45 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}

TC3: Verify Trusted System For Web Guest Checkout For A HomeOwner Contact
    [Documentation]  Create a Homeowner account without email id and with phone number through myproject,
    ...  then using guest checkout  add email id for that phone number.Should update email address on existing contact in CRM/SF.
    ...  Validate First name, last name, email id, phone number, origin system and last updated system fields.
    [Tags]  test_trustedsystem_guest_checkout

    Initialize Test Data  Test_Web_Guest_Checkout_HO
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_MyProject_Create_Dict}
    Open The Staging Ecomm
    Register A Customer In Ecomm Website Through Guest Checkout  ${Cust_Data_GuestCheckout_Dict}
    Sleep    30 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC4: Verify Trusted System For Web Guest Checkout For A Pro PPR Contact
    [Documentation]  Create a  PRO PPR contact with email id and phone number.Update first name,last name,email id and address fields,
    ...  optin flag on existing contact number and validate only address info and optin flag should be updated and other info should not updated in CRM/SF.
    ...  Validate First name, last name, email id, phone number,email optin, address fields (address1, address2, postal code, city and state) origin system and last updated system fields.
    [Tags]  test_trustedsystem_webguestcheckout_proppr
    Initialize Test Data  Test_Web_Guest_Checkout_ProPPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    10 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Open The Staging Ecomm
    Register A Customer In Ecomm Website Through Guest Checkout  ${Cust_Data_GuestCheckout_Dict}
    Sleep    15 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

*** Keywords ***
Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Test_Web_Auth_Checkout_HO'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testmpfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Data_MyProject_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Password        TestAutomation123!

        Set Test Variable    ${Cust_Data_MyProject_Create_Dict}

        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!

        &{Cust_Data_Ecomm_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}

        Set Test Variable    ${Cust_Data_Ecomm_Create_Dict}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033
        ${Cust_PhoneNumber_AuthCheckout_Updated} =  Generate Random String    length=10  chars=[NUMBERS]

        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}

        &{Cust_Data_AuthCheckout_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject} Update
                             ...    LastName        ${Cust_Last_Name_MyProject} Update
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_PhoneNumber_AuthCheckout_Updated}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Name            ${Cust_First_Name_MyProject}

        Set Test Variable    ${Cust_Data_AuthCheckout_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName           ${Cust_First_Name_MyProject}
                             ...    LastName            ${Cust_Last_Name_MyProject}
                             ...    Email               ${Cust_Email_Id_MyProject}
                             ...    CustomerType        ${Cust_CustType_MyProject}
                             ...    EmailOptIn          ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber         ${Cust_PhoneNumber_MyProject}
                             ...    Address1            ${Cust_Address1}
                             ...    City                ${Cust_City}
                             ...    OriginSystem        Website - Account Creation
                             ...    LastUpdatedSystem   Website - Billing Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_Web_Auth_Checkout_ProPPR'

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
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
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

        &{Cust_Data_AuthCheckout_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} Update
                             ...    LastName        ${Cust_Last_Name_Ecomm} Update
                             ...    Email           update${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Address1        update ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    Name            ${Cust_First_Name_Ecomm}

        Set Test Variable    ${Cust_Data_AuthCheckout_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName           ${Cust_First_Name_Ecomm}
                             ...    LastName            ${Cust_Last_Name_Ecomm}
                             ...    Email               ${Cust_Email_Id_Ecomm}
                             ...    CustomerType        ${Cust_CustType_Ecomm}
                             ...    EmailOptIn          ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber         214${Cust_PhoneNumber_Ecomm}
                             ...    Address1            ${Cust_Address1_Ecomm}
                             ...    City                ${Cust_City_Ecomm}
                             ...    OriginSystem        Website - Account Creation
                             ...    LastUpdatedSystem   Website - Billing Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_Web_Guest_Checkout_HO'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Data_MyProject_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Password        TestAutomation123!

        Set Test Variable    ${Cust_Data_MyProject_Create_Dict}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}
        ${Cust_Email_Id_Updated} =  Catenate	    SEPARATOR=@  testmpfnts${Timestamp}  test.com

        &{Cust_Data_GuestCheckout_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject} Update
                             ...    LastName        ${Cust_Last_Name_MyProject} Update
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Name            ${Cust_First_Name_MyProject}

        Set Test Variable    ${Cust_Data_GuestCheckout_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName           ${Cust_First_Name_MyProject}
                             ...    LastName            ${Cust_Last_Name_MyProject}
                             ...    Email               ${Cust_Email_Id_Updated}
                             ...    CustomerType        ${Cust_CustType_MyProject}
                             ...    EmailOptIn          ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber         ${Cust_PhoneNumber_MyProject}
                             ...    Address1            ${Cust_Address1}
                             ...    City                ${Cust_City}
                             ...    OriginSystem        MyProject - Add Customer Page
                             ...    LastUpdatedSystem   Website - Billing Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_Web_Guest_Checkout_ProPPR'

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
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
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

        &{Cust_Data_GuestCheckout_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} Update
                             ...    LastName        ${Cust_Last_Name_Ecomm} Update
                             ...    Email           update${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Address1        update ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    Name            ${Cust_First_Name_Ecomm}

        Set Test Variable    ${Cust_Data_GuestCheckout_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName           ${Cust_First_Name_Ecomm}
                             ...    LastName            ${Cust_Last_Name_Ecomm}
                             ...    Email               ${Cust_Email_Id_Ecomm}
                             ...    CustomerType        ${Cust_CustType_Ecomm}
                             ...    EmailOptIn          ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber         214${Cust_PhoneNumber_Ecomm}
                             ...    Address1            ${Cust_Address1_Ecomm}
                             ...    City                ${Cust_City_Ecomm}
                             ...    OriginSystem        Website - Account Creation
                             ...    LastUpdatedSystem   Website - Billing Page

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
    [Return]  ${Customer_Number_MyProject}

Create A New Customer On MyProject With Address Data
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project With Address Data    ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    [Return]  ${Customer_Number_MyProject}