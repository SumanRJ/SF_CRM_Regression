*** Settings ***
Documentation  This Robot Suite Contains All The Negative Scenarios Associated With A Customer Contact From Different Origin Systems

Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/CRM/CRMAPILibrary.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

${BROWSER}                                    Chrome
${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${My_Project_URL}                             https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                        102
${MY_Project_Password}                        102
${MY_Project_Store}                           104

*** Test Cases ***
Verify Customer Registration Flow Through Ecomm With Duplicate Email Id
    [Documentation]  User able to register in ecomm with same email address which already exists in CRM/SF, We should not create new contact in CRM .
    [Tags]  test_duplicate_email  Regression_Customer_Update
    Initialize Test Data  Test_Duplicate_Email
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request As Homeowner  ${Cust_Data_Create_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In ES CRM For The Contact With Duplicate EmailID  ${Cust_Data_Create_Dict}
    Validate The Customer Data In SF For The Contact With Duplicate EmailID  ${Customer_Number}  ${Cust_Data_Create_Dict}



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
    [Return]  ${Customer_Number_MyProject}