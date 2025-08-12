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
Resource    ../../Resources/Salesforce/SalesforceLibrary.robot

Test Setup           Initialize Suite Variables
Test Teardown        Cleanup Resources

*** Variables ***

#${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104
#${ECOMM_URL_WITHOUT_CREDS}                      https://staging-web-flooranddecor.demandware.net/on/demandware.store/Sites-floor-decor-Site/default/Home-Show
*** Test Cases ***

TC1: Verify Trusted System For MyProject
    [Documentation]  Verify Trusted System Validations For MyProject
    [Tags]    test_trustedsystem_myproject  Regression_Customer_Update  CRM_Regression

    Initialize Test Data  Test_MyProject_Pro
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    Sleep    18 s
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}

TC2: Verify Trusted System For Ecomm Account Page Update
    [Documentation]  Verify Trusted System Validations For Ecomm Account Page Update
    [Tags]  test_trustedsystem_webaccountupdate  CRM_Regression

    Initialize Test Data  Test_WebAccountUpdate_HO
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer Personal Details On The Account Edit Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    18 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC3: Verify Trusted System For Web Guest Checkout
    [Documentation]  Verify Trusted System Validations For Web Guest Checkout
    [Tags]  test_trustedsystem_webguestcheckout  CRM_Regression

    Initialize Test Data  Test_Web_Checkout_Pro
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Sleep  18 seconds
    Open The Staging Ecomm
    Register A Customer In Ecomm Website Through Guest Checkout  ${Cust_Data_Update_Dict}

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC4: Verify Trusted System For Web Authenticated Checkout
    [Documentation]  Verify Trusted System Validations For Web Autenticated Checkout.Login with existing customer without contact number,first name in ecomm with type as Pro and email flag as optout.
    ...  Make sure user updated First name, last name, email address, phone number, customer type and optin flag on checkout billing page.
    ...  Validate in CRM/SF only email optin flag,First name and contact number should update and none of the existing data should be updated.
    [Tags]  test_trustedsystem_webauthcheckout  CRM_Regression

    Initialize Test Data  Test_Web_Auth_Checkout_Pro
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Get The Customer Number From Account Overview Page
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    Update The Customer Contact Details In SF  ${Customer_Number_Pro}  ${Cust_Update_Body_SF}
    Sleep    30 seconds
    Update The Pro Customer On Ecomm Through Billing Checkout Page  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_Pro}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page  ${Customer_Number_Pro}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_Pro}

TC5: Verify Trusted System For Website Design Scheduler
    [Documentation]  Existing customer is available in CRM/SF with customer type as pro and email is blank and a phone number.
    ...   create a design appointment with  email id  and same phone number from SF. Update Pro subtype and company name  to different values from values on contact.
    ...  Validate in CRM/SF email, pro subtype and company should be updated.
    [Tags]  test_trustedsystem_design
    Initialize Test Data  Test_Web_Design_Scheduler_Pro
    ${Customer_Number_Pro} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Update Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Update_Dict}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 3  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 3  ${Customer_Number_Pro}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}

TC6: Verify Trusted System For MyProject For A Homeowner
    [Documentation]  Automate update scenario for a homeowner from Myproject and validate CRM/SF as per trusted guidelines doc
    [Tags]  test_trustedsystem_myprojectho   CRM_Regression  CRM_Debug
    Initialize Test Data  Test_MyProject_Ho
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On MyProject  ${Customer_Number}  ${Cust_Data_Update_Dict}
    Sleep    15 s
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API    ${Customer_Number}

TC7: Verify Trusted System For MyProject For Pro With PPR Account
    [Documentation]  Automate update scenario for a Pro PPR account from Myproject and validate CRM/SF as per trusted guidelines doc.
    [Tags]  test_trustedsystem_myproject_proppr   CRM_Regression
    Initialize Test Data  Pro_Enroll_PPR_MyProject
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On MyProject  ${Customer_Number}  ${Cust_Data_Update_Dict}
    Sleep    15 s
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API    ${Customer_Number}

TC8: Verify Trusted System For Ecomm Account Page Update For A Homeowner
    [Documentation]  Verify Trusted System Validations For Ecomm Account Page Update For A Ho
    [Tags]  test_trustedsystem_webaccountupdate_ho  CRM_Regression

    Initialize Test Data  Test_WebAccountUpdate_HO
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    30 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer Personal Details On The Account Edit Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    30 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Edit Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Edit Page  ${Customer_Number}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC 9: Verify Trusted System For Ecomm Account Page Update For A Pro With PPR
    [Documentation]  Automate update scenario for a Pro PPR account from ecomm edit and validate CRM/SF as per trusted guidelines doc
    [Tags]  test_trustedsystem_webaccountupdate_proppr

    Initialize Test Data  Pro_Enroll_PPR_AccountEdit
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer Personal Details On The Account Edit Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    15 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Edit Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Edit Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC 10: Verify Trusted System For A HO Contact From Salesforce Contact Edit Page
    [Documentation]  Automate update scenario for a homeowner from SF edit and validate CRM/SF as per trusted guidelines doc
    [Tags]  test_trustedsystem_salesforceedit  Regression_Update  CRM_Regression
    Initialize Test Data  Test_Salesforce_Ho
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Sleep    5 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response


    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_Update_Body_SF}
    Update The Email OptIn For The Contact In SF  ${Customer_Number}  ${Customer_Preferences_Dict}
    Sleep    20 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In SF Edit Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In SF Edit Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC 11: Verify Trusted System For A Pro Contact From Salesforce Contact Edit Page
    [Documentation]  Automate update scenario for a pro from SF edit and validate CRM/SF as per trusted guidelines doc
    [Tags]  test_trustedsystem_salesforceedit  Regression_Update  CRM_Regression
    Initialize Test Data  Test_Salesforce_Pro
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_Update_Body_SF}
    Update The Email OptIn For The Contact In SF  ${Customer_Number}  ${Customer_Preferences_Dict}
    Sleep    15 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In SF Edit Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In SF Edit Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC 12: Verify Trusted System For A Pro PPR Contact From Salesforce Contact Edit Page
    [Documentation]  Automate update scenario for a pro ppr enrolled from SF edit and validate CRM/SF as per trusted guidelines doc
    [Tags]  test_trustedsystem_salesforceedit_ppr  Regression_Update  CRM_Regression
    Initialize Test Data  Test_Salesforce_ProPPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_Update_Body_SF}
    Update The Email OptIn For The Contact In SF  ${Customer_Number}  ${Customer_Preferences_Dict}
    Sleep    15 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In SF Edit Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In SF Edit Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}

TC 13: Verify Trusted System For A HO C2P Contact From Salesforce Contact Edit Page
    [Documentation]  Automate update scenario for a homeowner from SF edit and validate CRM/SF as per trusted guidelines doc
    [Tags]  test_trustedsystem_salesforceedit  Regression_Update  CRM_Regression  C2P_Saleforce_Ho

    Initialize Test Data  Test_Salesforce_Ho
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Logout From Ecomm
    Sleep    5 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Sleep    8 s

    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_Update_Body_SF}
    Update The Email OptIn For The Contact In SF  ${Customer_Number}  ${Customer_Preferences_Dict}
    Sleep    20 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In SF Edit Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In SF Edit Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC 14: Verify Trusted System For A Pro C2P Contact From Salesforce Contact Edit Page
    [Documentation]  Automate update scenario for a pro from SF edit and validate CRM/SF as per trusted guidelines doc
    [Tags]  test_trustedsystem_salesforceedit  Regression_Update  CRM_Regression  C2P_Saleforce_Pro  TC14
    Initialize Test Data  Test_Salesforce_Pro
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Sleep    15 seconds

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Sleep    8 s

    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_Update_Body_SF}
    Update The Email OptIn For The Contact In SF  ${Customer_Number}  ${Customer_Preferences_Dict}
    Sleep    15 seconds

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In SF Edit Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In SF Edit Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

*** Keywords ***
Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Test_Salesforce_Ho'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testhots${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    None
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True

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

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone             628${Cust_PhoneNumber}
                                  ...  firstName         ${Cust_First_Name} Update
                                  ...  lastName          ${Cust_Last_Name} Update
                                  ...  Customer_Type__c  Pro
                                  ...  Email             update${Cust_Email_Id}
                                  ...  Type_of_Pro__c    Property Manager

        Set Test Variable    ${Cust_Update_Body_SF}

        ${Cust_Marketing_Opt_In_Updated} =  Convert To Boolean    True

        &{Customer_Preferences_Dict} =  Create Dictionary
                                        ...     General_Marketing_Opt_In__c          ${Cust_Marketing_Opt_In_Updated}
        Set Test Variable    ${Customer_Preferences_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    CompanyName     updated ${Cust_CompanyName}
                             ...    ProSubType      Property Manager
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     628${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Expected_Dict}

    END
    IF  '${Scenario}' == 'Test_Salesforce_Pro'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testproFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testproLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    Property Manager
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True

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

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone             628${Cust_PhoneNumber}
                                  ...  firstName         ${Cust_First_Name} Update
                                  ...  lastName          ${Cust_Last_Name} Update
                                  ...  Customer_Type__c  Pro
                                  ...  Email             update${Cust_Email_Id}
                                  ...  Type_of_Pro__c    Installer
                                  ...  Company_Name_Migration__c   Updated ${Cust_CompanyName}

        Set Test Variable    ${Cust_Update_Body_SF}

        ${Cust_Marketing_Opt_In_Updated} =  Convert To Boolean    True

        &{Customer_Preferences_Dict} =  Create Dictionary
                                        ...     General_Marketing_Opt_In__c          ${Cust_Marketing_Opt_In_Updated}
        Set Test Variable    ${Customer_Preferences_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    CompanyName     updated ${Cust_CompanyName}
                             ...    ProSubType      Installer
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     628${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Expected_Dict}

    END
    IF  '${Scenario}' == 'Test_Salesforce_ProPPR'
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
                             ...    ProSubType      Property Manager
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       104
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem   Website - Preference Center
                             ...    PPRMarketingOptIn   ${Cust_PPR_Marketing_OptIn}
                             ...    PrimaryStore    104
        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_Marketing_Opt_In_Updated} =  Convert To Boolean    True
        ${Cust_PPR_Opt_In_Updated} =  Convert To Boolean    False

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone             628${Cust_PhoneNumber_Ecomm}
                                  ...  firstName         ${Cust_First_Name_Ecomm} Update
                                  ...  lastName          ${Cust_Last_Name_Ecomm} Update
                                  ...  Customer_Type__c  Pro
                                  ...  Email             update${Cust_Email_Id_Ecomm}
                                  ...  Type_of_Pro__c    Installer
                                  ...  Company_Name_Migration__c   Updated ${Cust_CompanyName}

        Set Test Variable    ${Cust_Update_Body_SF}
        &{Customer_Preferences_Dict} =  Create Dictionary
                                        ...     General_Marketing_Opt_In__c          ${Cust_Marketing_Opt_In_Updated}
                                        ...     PPR_Marketing_Opt_In__c              ${Cust_PPR_Opt_In_Updated}
        Set Test Variable    ${Customer_Preferences_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} Update
                             ...    LastName        ${Cust_Last_Name_Ecomm} Update
                             ...    Email           update${Cust_Email_Id_Ecomm}
                             ...    CustomerType    Pro
                             ...    CompanyName     updated ${Cust_CompanyName}
                             ...    ProSubType      Installer
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     628${Cust_PhoneNumber_Ecomm}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END
    IF  '${Scenario}' == 'Test_MyProject_Pro'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    Property Manager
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
                             ...    Address1        11700 Luna Road
                             ...    City            Dallas
                             ...    State           TX
                             ...    Zipcode         75234
                             ...    HomeStore       104
        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           update${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    CompanyName     update ${Cust_CompanyName}
                             ...    ProSubType      Remodeler
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     469${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Test_MyProject_Ho'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testhots${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    None
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True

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

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Pro_Enroll_PPR_MyProject'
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
                             ...    ProSubType      Installer
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       104
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem   Website - Preference Center
                             ...    PPRMarketingOptIn   ${Cust_PPR_Marketing_OptIn}
                             ...    PrimaryStore    104

        ${Cust_Marketing_Opt_In_Updated} =  Convert To Boolean    True

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} Update
                             ...    LastName        ${Cust_Last_Name_Ecomm} Update
                             ...    Email           update${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    CompanyName     update ${Cust_CompanyName}
                             ...    ProSubType      Property Manager
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     469${Cust_PhoneNumber_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} Update
                             ...    LastName        ${Cust_Last_Name_Ecomm} Update
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    CompanyName     update ${Cust_CompanyName}
                             ...    ProSubType      Property Manager
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Pro_Enroll_PPR_AccountEdit'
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
                             ...    ProSubType      Property Manager
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       104
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem   Website - Preference Center
                             ...    PPRMarketingOptIn   ${Cust_PPR_Marketing_OptIn}
                             ...    PrimaryStore    104

        ${Cust_Marketing_Opt_In_Updated} =  Convert To Boolean    True
        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber_Ecomm_Updated} =  Generate Random String  length=7  chars=[NUMBERS]
        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} Update
                             ...    LastName        ${Cust_Last_Name_Ecomm} Update
                             ...    Email           update${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    PhoneNumber     469${Cust_PhoneNumber_Ecomm_Updated}
                             ...    HomeStore       241
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    CompanyName     update ${Cust_CompanyName}
                             ...    ProSubType      Remodeler

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm} Update
                             ...    LastName        ${Cust_Last_Name_Ecomm} Update
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    CompanyName     update ${Cust_CompanyName}
                             ...    ProSubType      Remodeler
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    PrimaryStore    104
                             ...    PreferredStore  241

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_WebAccountUpdate_HO'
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
        ${Cust_Email_Id_Updated} =  Catenate	    SEPARATOR=@  testfntsupdate${Timestamp}  test.com
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    Property Manager

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    Pro
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    ProSubType      ${Cust_Pro_SubType}
                             ...    PrimaryStore    241
                             ...    PreferredStore  241

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Test_Web_Checkout_Pro'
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
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    Address1        11700 Luna Road
                             ...    City            Dallas
                             ...    State           TX
                             ...    Zipcode         75234
                             ...    HomeStore       104

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        ${Cust_CompanyName} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType} =  Set Variable    Property Manager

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
                             ...    OriginSystem    Website - Account Creation
                             ...    Address1        11700 Luna Road

        Set Test Variable    ${Cust_Data_Expected_Dict}

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone    ${EMPTY}

        Set Test Variable    ${Cust_Update_Body_SF}
    END

    IF  '${Scenario}' == 'Test_Web_Auth_Checkout_Pro'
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
                             ...    Address1        11700 Luna Road
                             ...    OriginSystem    Website - Account Creation


        Set Test Variable    ${Cust_Data_Expected_Dict}
        Set Test Variable    ${Cust_Data_Create_Dict}
        Set Test Variable    ${Cust_Data_Update_Dict}
        Set Test Variable    ${Cust_Marketing_Opt_In_Updated}
        Set Test Variable    ${Cust_Update_Body_SF}
    END

    IF  '${Scenario}' == 'Test_Web_Design_Scheduler_Pro'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType_MyProject} =  Set Variable    Property Manager
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Email_Updated} =  Catenate	    SEPARATOR=@  testprots${Timestamp}  test.com
        ${Cust_Pro_SubType_Updated} =  Set Variable   Installer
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
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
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
    RETURN  ${Customer_Number_MyProject}