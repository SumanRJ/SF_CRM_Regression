*** Settings ***

Documentation    Verify Customer Registered From Ecomm And Updated In MyProject Is Validated In Both CRM and Salesforce Through API's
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

Verify Customer Update For Homeowner Customer In MyProject
    [Documentation]  Register a new customer as homeowner and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner  Regression_Customer_Update  Regression_Update  CRM_Regression  QAERP

    Initialize Test Data  Homeowner
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    Logout From Ecomm
    #${Customer_Number_HO} =  Set Variable  910007582
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On MyProject  ${Customer_Number_HO}  ${Cust_Data_Update_Dict}
    Sleep    15 s
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number_HO}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number_HO}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_HO}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_HO}

Verify Customer Update For Pro Customer In MyProject
    [Documentation]  Register a new customer as pro and verify the details in CRM and Salesforce Through API's
    [Tags]    test_pro  Regression_Customer_Update  Regression_Update  CRM_Regression  QAERP

    Initialize Test Data  Pro
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_Pro} =  Get The Customer Number From Account Overview Page
    Logout From Ecomm
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_Pro} =  Get The Customer Number Of The Customer From The Response
    Update The Customer On MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    Sleep    18 s
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number_Pro}  ${Cust_Data_Update_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Pro}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_Pro}

*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Customer_Type}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Customer_Type}' == 'Pro'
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
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Flooring Update
                             ...    ProSubType      Remodeler
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}

        Set Test Variable    ${Cust_Data_Update_Dict}
    END

    IF  '${Customer_Type}' == 'Homeowner'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName} =  Set Variable  Flooring Services Inc
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Last_Name_Updated} =  Catenate	SEPARATOR=  testLN Updated

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name_Updated}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName} Updated
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     972${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    ProSubType      none

        Set Test Variable    ${Cust_Data_Update_Dict}
    END


Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 18 seconds
    set global variable  ${Implicit_Wait_Time}

Cleanup Resources
    Close All Browsers

