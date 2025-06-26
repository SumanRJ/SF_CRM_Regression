*** Settings ***
Documentation    Verify Customer Registered From MyProject Is Validated In Both CRM and Salesforce Through API's

Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot

Test Setup      Open The MyProject App
Test Teardown   Close The MyProject App

*** Variables ***
#${My_Project_URL}           https://myproject-qa.app-dev.floordecor.com/login
#${BROWSER}                  Chrome
${MY_Project_Username}      102
${MY_Project_Password}      102
${MY_Project_Store}         106 Kennesaw

*** Test Cases ***

Verify Customer Registration As Homeowner In MyProject
    [Documentation]  Register A New Customer As Homeowner In MyProject And Verify The Details In CRM And Salesforce Through API's
    [Tags]    test_homeowner  Regression_Customer_Creation  Smoke_Suite  CRM_Regression  QAERP

    Initialize Test Data    Homeowner
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project As  "Homeowner"
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number_MyProject}
    Verify The Customer Contact Details In CRM Matches With Values Created In MyProject Through Customer Creation
    Validate The Customer Contact Details Created In MyProject In Salesforce Through API's    ${Customer_Number_MyProject}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_MyProject}
    #Delete The Customer From CRM Through Through API   ${Customer_Number_MyProject}



Verify Customer Registration As Pro In MyProject
    [Documentation]  Register A New Customer As Pro In MyProject And Verify The Details In CRM And Salesforce Through API's
    [Tags]    test_pro  Regression_Customer_Creation  Smoke_Suite  CRM_Regression  QAERP
    Initialize Test Data    Pro
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project As  "pro"
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number_MyProject}
    Verify The Customer Contact Details In CRM Matches With Values Created In MyProject Through Customer Creation
    Validate The Customer Contact Details Created In MyProject In Salesforce Through API's    ${Customer_Number_MyProject}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_MyProject}
    #Delete The Customer From CRM Through Through API   ${Customer_Number_MyProject}


*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For Customer Creation In MyProject
    [Arguments]     ${Customer_Type}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Customer_Type}' == 'Homeowner'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testHOFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testHOLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Is_Pro_MyProject} =  convert to boolean  False
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_MyProject}  Household
        ${Cust_Pro_SubType_MyProject_CRM_Expected} =  Set Variable  None   #${EMPTY}
        ${Cust_Pro_SubType_MyProject_SF_Expected} =  Set Variable    None

        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True

    END

    IF  '${Customer_Type}' == 'Pro'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Is_Pro_MyProject} =  convert to boolean  True
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=    Flooring Services Company
        ${Cust_Pro_SubType_MyProject} =  Set Variable    Property Manager
        ${Cust_Pro_SubType_MyProject_CRM_Expected} =  Set Variable  Property Manager
        ${Cust_Pro_SubType_MyProject_SF_Expected} =  Set Variable  Property Manager
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        Set Suite Variable    ${Cust_Pro_SubType_MyProject}
    END

    ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=7  chars=[NUMBERS]
    ${Cust_PhoneNumber_MyProject} =  Set Variable   972${Cust_PhoneNumber_MyProject}

    ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}
    ${Cust_OriginSystem_Expected} =  Catenate	 SEPARATOR=   MyProject - Add Customer Page
    ${Cust_LastSystemUpdated_Expected} =  Catenate	 SEPARATOR=   MyProject - Add Customer Page
    ${Cust_Primary_Store_Expected} =    Split String    ${MY_Project_Store}
    ${Cust_Primary_Store_Expected} =    Set Variable    ${Cust_Primary_Store_Expected}[0]

    Set Suite Variable    ${Cust_First_Name_MyProject}
    Set Suite Variable    ${Cust_Last_Name_MyProject}
    Set Suite Variable    ${Cust_Email_Id_MyProject}
    Set Suite Variable    ${Cust_CustType_MyProject}
    Set Suite Variable    ${Cust_Is_Pro_MyProject}
    Set Suite Variable    ${Cust_CompanyName_MyProject}
    Set Suite Variable    ${Cust_Marketing_Opt_In_MyProject}
    Set Suite Variable    ${Cust_PhoneNumber_MyProject}
    Set Suite Variable    ${Cust_Name_MyProject}
    Set Suite Variable    ${Cust_OriginSystem_Expected}
    Set Suite Variable    ${Cust_LastSystemUpdated_Expected}
    Set Suite Variable    ${Cust_Primary_Store_Expected}
    Set Suite Variable    ${Cust_Pro_SubType_MyProject_CRM_Expected}
    Set Suite Variable    ${Cust_Pro_SubType_MyProject_SF_Expected}

