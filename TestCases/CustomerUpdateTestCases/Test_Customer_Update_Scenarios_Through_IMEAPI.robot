
*** Settings ***

Documentation    Verify Customer Registered From Ecomm And Updated In MyProject Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../Resources/CRM/CRMMyProjectValidations.robot
Resource              ../../Resources/IME/IMEAPI_Customer_Creation.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

${BROWSER}                                     Chrome
${IME_URL}                                      https://fdazapidev.azure-api.net/ime-customer-feed-service/v1.0.0/customer/update
#${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}      102
${MY_Project_Password}      102
${MY_Project_Store}         104


*** Test Cases ***

Verify Customer Update For Homeowner Through IME API-Scenario1
    [Documentation]  Existing customer is available in CRM/SF with customer type as Homeowner , update last name and contact number. Validate in CRM/SF that contact with email is updated with last name and phone number and email preferences should not be updated.
    [Tags]    Scenario_1  Regression_Customer_Update  CRM_Regression
    Initialize Test Data  Scenario_1
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Make The Post Request To The IME API Endpoint For Customer Update  ${IME_URL}  ${Post_Body_IME_API}
    Sleep    5s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number_MyProject}
    Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API    ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's   ${Customer_Number_MyProject}   ${Cust_Data_Create_Dict}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_MyProject}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_MyProject}

Verify Customer Update For Homeowner Through IME API-Scenario2
    [Documentation]  Existing customer is available in CRM/SF with customer type as Homeowner , update email id. Validate in CRM/SF that contact with email should not be  updated. Also email preferences and customer type should not be updated.
    [Tags]    Scenario_2  Regression_Customer_Update  CRM_Regression
    Initialize Test Data  Scenario_2
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Make The Post Request To The IME API Endpoint For Customer Update  ${IME_URL}  ${Post_Body_IME_API}
    Sleep    5s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number_MyProject}
    Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API  ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's   ${Customer_Number_MyProject}   ${Cust_Data_Create_Dict}

    #Delete The Customer From CRM Through Through API    ${Customer_Number}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}


*** Keywords ***

Initialize Suite Variables
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	10 seconds
    set global variable  ${Implicit_Wait_Time}

Cleanup Resources
    Close All Browsers

Initialize Test Data
    [Arguments]   ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Scenario_1'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  flooring services inc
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

        ${Cust_Last_Name_MyProject_Updated} =  Catenate	SEPARATOR=  testLN Updated
        ${Cust_PhoneNumber_MyProject_Updated} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_IME} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject_Updated}
        ${Cust_LastUpdatedSytem} =  Catenate	 SEPARATOR=   IME

        ${Cust_ID_IME} =  Generate Random String    length=9  chars=[NUMBERS]
        ${Cust_OriginSystem_IME} =  Catenate	 SEPARATOR=   IME
        ${Cust_PhoneNumber_IME} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Address1_IME} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City_IME} =  Set Variable    Dallas
        ${Cust_Zipcode_IME} =  Set Variable    75234
        ${Cust_State_IME} =  Set Variable    TX

        &{Post_Body_IME_API} =  Create Dictionary
                                ...     customerId=${Cust_ID_IME}
                                ...     firstName=${Cust_First_Name_MyProject}
                                ...     lastName=${Cust_Last_Name_MyProject_Updated}
                                ...     company=${Cust_CompanyName_MyProject}
                                ...     phone=${Cust_PhoneNumber_MyProject_Updated}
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
        Set Test Variable    ${Cust_LastUpdatedSytem}
        Set Test Variable    ${Cust_Name_IME}
    END

    IF  '${Scenario}' == 'Scenario_2'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  flooring services inc
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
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

        ${Cust_Email_Id_MyProject_Updated} =  Catenate	    SEPARATOR=@  testfntsupdate${Timestamp}  test.com
        ${Cust_LastUpdatedSytem} =  Catenate	 SEPARATOR=   IME
        ${Cust_Name_IME} =  Set Variable    ${Cust_Name_MyProject}

        ${Cust_ID_IME} =  Generate Random String    length=9  chars=[NUMBERS]
        ${Cust_LastUpdatedSytem} =  Catenate	 SEPARATOR=   IME
        ${Cust_Address1_IME} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
        ${Cust_City_IME} =  Set Variable    Dallas
        ${Cust_Zipcode_IME} =  Set Variable    75234
        ${Cust_State_IME} =  Set Variable    TX

        &{Post_Body_IME_API} =  Create Dictionary
                                ...     customerId=${Cust_ID_IME}
                                ...     firstName=${Cust_First_Name_MyProject}
                                ...     lastName=${Cust_Last_Name_MyProject}
                                ...     company=${Cust_CompanyName_MyProject}
                                ...     phone=${Cust_PhoneNumber_MyProject}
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
        Set Test Variable    ${Cust_LastUpdatedSytem}
        Set Test Variable    ${Cust_Name_IME}
    END
