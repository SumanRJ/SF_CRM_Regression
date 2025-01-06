*** Settings ***

Documentation    Verify Existing Customer Updates From Ecomm Account Overview Page Is Validated In Both CRM and Salesforce Through API's

Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Library               Collections

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

#${BROWSER}                                    Chrome
#${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account

*** Test Cases ***

Verify Customer Updates For Homeowner Contact With Email Opt In
    [Documentation]  Existing customer is available in CRM/SF with customer type as Homeowner and email opted in.
                     ...  Now create on ecomm update first name, last name, email id, contact number, email optin flag to false and validate updates in CRM/SF
    [Tags]    test_homeownerin  Regression_Customer_Update

    Initialize Test Data  Homeowner_OptIn
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    Update The Customer On The Account Overview Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Update_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number_HO}  ${Cust_Data_Update_Dict}
    Delete The Customer From Salesforce Through API    ${Customer_Number_HO}
    Delete The Customer From CRM Through Through API  ${Customer_Number_HO}

Verify Customer Updates For Homeowner Contact With Email Opt Out
    [Documentation]  Existing customer is available in CRM/SF with customer type as Homeowner and email opted out.
                     ...  Now create on ecomm update first name, last name, email id, contact number, email optin flag to true and validate updates in CRM/SF
    [Tags]    test_homeownerout  Regression_Customer_Update

    Initialize Test Data  Homeowner_OptOut
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    Update The Customer On The Account Overview Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Update_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number_HO}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_HO}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_HO}

Verify Customer Updates For Pro Contact With Email Opt In
    [Documentation]  Existing customer is available in CRM/SF with customer type as Pro and email opted in.
                     ...  Now create on ecomm update first name, last name, email id, contact number, email optin flag to false and validate updates in CRM/SF
    [Tags]    test_proin  Regression_Customer_Update  Regression_Update

    Initialize Test Data  Pro_OptIn
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Get The Customer Number From Account Overview Page
    Update The Customer On The Account Overview Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Update_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_Pro}

Verify Customer Updates For Pro Contact With Email Opt Out
    [Documentation]  Existing customer is available in CRM/SF with customer type as Pro and email opted out.
                     ...  Now create on ecomm update first name, last name, email id, contact number, email optin flag to true and validate updates in CRM/SF
    [Tags]    test_proout  Regression_Customer_Update  Regression_Update

    Initialize Test Data  Pro_OptOut
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Get The Customer Number From Account Overview Page
    Update The Customer On The Account Overview Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Update_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    #Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_Pro}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_Pro}

Verify Customer Updates For Homeowner Contact To Pro With Email Opt In
    [Documentation]  Existing customer is available in CRM/SF with customer type as Homeowner and email opted in.
                     ...  Now create on ecomm update first name, last name, email id, contact number, email optin flag to false and validate updates in CRM/SF
    [Tags]    test_homeownertopro  Regression_Update  CRM_Regression

    Initialize Test Data  Homeowner_To_Pro
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number} =  Get The Customer Number From Account Overview Page
    Update The Customer Personal Details On The Account Edit Page  ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Update_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Homeowner_OptIn'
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
        ${Cust_CompanyName} =  Set Variable    ${Cust_Data_Create_Dict['LastName']} household

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    PrimaryStore    ${Cust_HomeStore}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Homeowner_OptOut'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     628${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Email_Id_Updated} =  Catenate	    SEPARATOR=@  testfntsupdate${Timestamp}  test.com
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033
        #${Cust_CompanyName_Updated} =  Set Variable    Flooring Services Company
        ${Cust_CompanyName} =  Set Variable    ${Cust_Data_Create_Dict['LastName']} household

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    PrimaryStore    ${Cust_HomeStore}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Pro_OptIn'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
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
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    Address1        11700 Luna Road
                             ...    City            Dallas
                             ...    State           TX
                             ...    Zipcode         75234
                             ...    HomeStore       104

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  False
        ${Cust_Email_Id_Updated} =  Catenate	    SEPARATOR=@  testfntsupdate${Timestamp}  test.com
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033
        #${Cust_CompanyName_Updated} =  Set Variable    Flooring Services Company
        ${Cust_CompanyName} =  Set Variable    ${Cust_Data_Create_Dict['LastName']} no assigned company

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    PrimaryStore    104

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Pro_OptOut'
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
        ${Cust_Email_Id_Updated} =  Catenate	    SEPARATOR=@  testfntsupdate${Timestamp}  test.com
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033
        #${Cust_CompanyName_Updated} =  Set Variable    Flooring Services Company
        ${Cust_CompanyName} =  Set Variable    ${Cust_Data_Create_Dict['LastName']} no assigned company

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    PrimaryStore    104

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Scenario}' == 'Homeowner_To_Pro'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033
        ${Cust_CustType_Updated} =  Set Variable  Pro

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType_Updated}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    PrimaryStore    ${Cust_HomeStore}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END



Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	10 seconds
    set global variable  ${Implicit_Wait_Time}


Cleanup Resources
    close all browsers
