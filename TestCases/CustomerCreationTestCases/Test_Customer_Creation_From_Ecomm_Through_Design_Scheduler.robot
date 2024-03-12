*** Settings ***

Documentation    Verify Customer Registered From Ecomm Through Design Scheduler Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Ecomm/DesignServicesLibrary.robot

Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***

${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://staging-web-flooranddecor.demandware.net/
${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104 Dallas



*** Test Cases ***
Verify Customer Registration As Homeowner In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as homeowner In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner  Regression_Customer_Creation  Smoke_Suite  Regression_Update  CRM_Regression

    Initialize Test Data Homeowner
    Open The Staging Ecomm
    Register A Customer In Ecomm On The Design Scheduler As  "Homeowner"
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's    ${Customer_Number_CRM}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration As Pro In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as Pro In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    test_pro  Regression_Customer_Creation  Smoke_Suite  Regression_Update  CRM_Regression

    Initialize Test Data Pro
    Open The Staging Ecomm
    Register A Customer In Ecomm On The Design Scheduler As  "Pro"
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's    ${Customer_Number_CRM}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

TC3: Verify Customer Contact Creation Through Contractor Section From Design Appointment
    [Documentation]  Automate Contact creation through contractor section from design appointment.
    [Tags]  TC3  Regression_Customer_Creation  Smoke_Suite  Regression_Update  CRM_Regression

    Initialize Test Data  Contractor_Scenario
    ${Customer_Number_HO} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Add A Contractor For The Customer Through Ecomm Design Services And Schedule Appointment  ${Cust_Data_Create_Dict}  ${Contractor_Data_Dict}
    Sleep    15 s
    Validate The Contractor Data In CRM After The Contractor Is Created Through Customer Ecomm Design Appointment  ${Contractor_Data_Dict}
    Validate The Contractor Data In SF After The Contractor Is Created Through Customer Ecomm Design Appointment  ${Contractor_Number}  ${Contractor_Data_Dict}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_HO}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_HO}
    #Delete The Customer From CRM Through Through API    ${Contractor_Number}
    #Delete The Customer From Salesforce Through API    ${Contractor_Number}

    
*** Keywords ***

Initialize Test Data Homeowner

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  Household
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable    ${EMPTY}
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable    None
    
    set suite variable  ${Cust_First_Name_Ecomm}
    set suite variable  ${Cust_Last_Name_Ecomm}
    set suite variable  ${Cust_Email_Id_Ecomm}
    set suite variable  ${Cust_Password_Ecomm}
    set suite variable  ${Cust_Is_Pro_Ecomm}
    set suite variable  ${Cust_CustType_Ecomm}
    set suite variable  ${Cust_Marketing_Opt_In_Ecomm}
    set suite variable  ${Cust_Name_Ecomm}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_OriginSystem_Ecomm}
    Set Suite Variable  ${Cust_LastSystemUpdated_Ecomm}
    Set Suite Variable  ${Cust_PhoneNumber_Ecomm}           
    Set Suite Variable  ${Cust_Pro_SubType_HO_CRM_Expected}
    Set Suite Variable  ${Cust_Pro_SubType_HO_SF_Expected}
    

Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  True
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}    Flooring Services Company
    ${Cust_Pro_SubType} =  Set Variable    Property Manager
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]

    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    
    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable    ${Cust_Pro_SubType}
    
    
    set suite variable  ${Cust_First_Name_Ecomm}
    set suite variable  ${Cust_Last_Name_Ecomm}
    set suite variable  ${Cust_Email_Id_Ecomm}
    set suite variable  ${Cust_Password_Ecomm}
    set suite variable  ${Cust_Is_Pro_Ecomm}
    set suite variable  ${Cust_CustType_Ecomm}
    set suite variable  ${Cust_Marketing_Opt_In_Ecomm}
    set suite variable  ${Cust_Name_Ecomm}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_OriginSystem_Ecomm}
    Set Suite Variable  ${Cust_LastSystemUpdated_Ecomm}
    Set Suite Variable  ${Cust_Pro_SubType}
    Set Suite Variable  ${Cust_PhoneNumber_Ecomm}           
    Set Suite Variable  ${Cust_Pro_SubType_Pro_SF_Expected}

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Contractor_Scenario'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_MyProject}  Household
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

        ${Contractor_Email} =  Catenate	    SEPARATOR=@  testcontractorts${Timestamp}  test.com
        ${Contractor_EmailOptIn} =  convert to boolean  False
        ${Contractor_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Contractor_FirstName} =  Catenate	    SEPARATOR=   Johnson
        ${Contractor_LastName} =  Catenate	    SEPARATOR=   Decors

        ${Contractor_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Contractor_FirstName}  ${Contractor_LastName}
        ${Contractor_CustomerType} =    Set Variable  Pro
        ${Contractor_CompanyName} =  Catenate	SEPARATOR=${SPACE}   ${Contractor_LastName}   no assigned company
        ${Contractor_OriginSystem} =  Set Variable   Pro/Homeowner Linking - Design Appointment

        &{Contractor_Data_Dict} =  Create Dictionary
                             ...    Email           ${Contractor_Email}
                             ...    CustomerType    ${Contractor_CustomerType}
                             ...    EmailOptIn      ${Contractor_EmailOptIn}
                             ...    PhoneNumber     ${Contractor_PhoneNumber}
                             ...    Name            ${Contractor_Name}
                             ...    CompanyName     ${Contractor_CompanyName}
                             ...    OriginSystem    ${Contractor_OriginSystem}
                             ...    PrimaryStore    106
                             ...    LeadFlag        True
                             ...    LeadSource      Pro/Homeowner Linking
                             ...    LeadStage       Gathered


        Set Test Variable    ${Contractor_Data_Dict}
    END

Initialize Suite Variables
    
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}

Create A New Customer On MyProject
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    [Return]  ${Customer_Number_MyProject}