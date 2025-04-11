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
Resource              ../../Resources/DesignScheduler/InternalDesignSchedulerFunctions.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***

${Browser}                                     Chrome
${Internal_Design_Scheduler_URL}               http://fd-dcwappdev.floordecor.com:8080/design-scheduler-qa/
${Internal_Design_Scheduler_Username}          SJ076984
${Internal_Design_Scheduler_Password}          Cricinfo@567
${MY_Project_Store}                            117


*** Test Cases ***

Verify Customer Registration As Homeowner In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as homeowner In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner  Regression_Customer_Creation  Smoke_Suite  CRM_Regression  CRM_Debug

    Initialize Test Data    Homeowner
    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  ${Cust_Data_Create_Dict}    "InStore"
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Data_Create_Dict['Email']}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services     ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's     ${Cust_Data_Create_Dict}        ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration As Pro In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as Pro In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    test_pro  Regression_Customer_Creation  Smoke_Suite  CRM_Regression  CRM_Debug

    Initialize Test Data    Pro
    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  ${Cust_Data_Create_Dict}    "InStore"
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Data_Create_Dict['Email']}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services     ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's    ${Cust_Data_Create_Dict}        ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Adding Contractor Information On An Appointment From Ecomm Design Scheduler
    [Documentation]  dding Contractor Information On An Appointment In Ecomm Through Design Scheduler and Verify Contractor Information In Salesforce and CRM Through API's
    [Tags]    addcontractor  Regression_Customer_Creation  Smoke_Suite  CRM_Regression  CRM_Debug

    Initialize Test Data    Homeowner
    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  ${Cust_Data_Create_Dict}    "InStore"
    Add Contractor Information      ${Contractor_Data_Dict}
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Data_Create_Dict['Email']}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services     ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's    ${Cust_Data_Create_Dict}        ${Customer_Number_CRM}
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Contractor_Data_Dict['Email']}
#    Verify The Contractor Details In CRM Matches With Values Created In Ecomm Through Design Services   ${Contractor_FirstName}      ${Contractor_LastName}      ${Contractor_Email}
    Sleep    60 s
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Validate The Contractor Data In SF After The Contractor Is Created Through Customer Ecomm Design Appointment   ${Customer_Number_CRM}   ${Contractor_Data_Dict}

Verify Customer Registration As Homeowner By Creating an In-Store Appoinment Through Internal Designer Scheduler
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler by creating In-Store appointment and verify the details in CRM and Salesforce Through API's
    [Tags]    HO_InStore_ByDate     Smoke_Suite  CRM_Regression  CRM_Debug

    Initialize Test Data Homeowner Internal DS
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With An Appointment    ${Cust_Data_Create_Dict}    In-Store
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Data_Create_Dict['Email']}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services     ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}      ${Cust_Data_Create_Dict}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API  ${Customer_Number_CRM}

Verify Customer Registration As Pro By Creating an Instore Appoinment Through Internal Designer Scheduler with Schedule By Designer
    [Documentation]  Register a new customer as Pro Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_Pro_InStore_ByDesigner        Smoke_Suite     CRM_Regression  CRM_Debug
    Initialize Test Data    Pro_IDS
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro With Schedule By Designer    ${Cust_Data_Create_Dict}    In-Store
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Data_Create_Dict['Email']}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services     ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}      ${Cust_Data_Create_Dict}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Search For Appointment  ${Customer_Number_CRM}
    Cancel Appointment
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API  ${Customer_Number_CRM}


*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF    '${Scenario}' == 'Homeowner'
        ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
        log  ${Timestamp}
 	        ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testFN
            ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testLN
            ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
            ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testfnln${Timestamp}  yopmail.com
            ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
            ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
            ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
            ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]
	        ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
            ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable
            ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable  None
            ${Cust_Pro_SubType} =  Set Variable  None
            ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website Design Scheduler
            ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Salesforce
            ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
            ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
            ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore
            ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  Household
            ${Contractor_FirstName} =  Catenate	SEPARATOR=	testCONTFN
            ${Contractor_LastName} =  Catenate	SEPARATOR=  testCONTLN
            ${Contractor_Email} =  Catenate	    SEPARATOR=@  testcontr${timestamp}  yopmail.com
            ${Contractor_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
            ${Contractor_CompanyName} =  Catenate	SEPARATOR=  testCONTCOMP${timestamp}
            ${Project_Budget} =  Generate Random String    length=4  chars=[NUMBERS]
            ${Project_Timeline} =  Catenate	    SEPARATOR=  3-6 months
            ${Project_Room} =  Catenate	    SEPARATOR=  Kitchen
            ${Project_ProdType} =  Catenate	    SEPARATOR=  cntrtops

            &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name_Ecomm}
                                 ...    LastName        ${Cust_Last_Name_Ecomm}
                                 ...    Email           ${Cust_Email_Id_Ecomm}
                                 ...    Password        ${Cust_Password_Ecomm}
                                 ...    CustomerType    ${Cust_CustType_Ecomm}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                                 ...    PhoneNumber     ${Cust_PhoneNumber_Ecomm}
                                 ...    CompanyName     ${Cust_CompanyName}
				                 ...    IsPro       ${Cust_Is_Pro_Ecomm}
				                 ...    OriginSystem    ${Cust_OriginSystem_Ecomm}
				                 ...    LastUpdatedSystem   ${Cust_LastSystemUpdated_Ecomm}
				                 ...    HOCRMExpectedProSubtype   ${Cust_Pro_SubType_HO_CRM_Expected}
				                 ...    HOSFExpectedProSubtype    ${Cust_Pro_SubType_HO_SF_Expected}
				                 ...    PROCRMExpectedProSubtype   ${Cust_Pro_SubType_HO_CRM_Expected}
				                 ...    PROSFExpectedProSubtype    ${Cust_Pro_SubType_HO_SF_Expected}
                                 ...    ProSubType      ${Cust_Pro_SubType}
                                 ...    CustFullName    ${Cust_Name_Ecomm}
                                 ...    DesignerName    ${Designer_Name}
                                 ...    InhomeAppointmentType   ${InHomePhone_Appointment_Type}
                                 ...    InstoreAppointmentType   ${InStore_Appointment_Type}
                                 ...    ProjectBudget    ${Project_Budget}
                                 ...    ProjectTimeline     ${Project_Timeline}
                                 ...    ProjectRoom     ${Project_Room}
                                 ...    ProjectProdType     ${Project_ProdType}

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
                             ...    FirstName       ${Contractor_FirstName}
                             ...    LastName        ${Contractor_LastName}
                             ...    CompanyName     ${Contractor_CompanyName}
                             ...    OriginSystem    ${Contractor_OriginSystem}
                             ...    PrimaryStore    106
                             ...    LeadFlag        True
                             ...    LeadSource      Pro/Homeowner Linking
                             ...    LeadStage       Gathered

        Set Test Variable    ${Contractor_Data_Dict}
    END

    IF    '${Scenario}' == 'Pro'
        ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
        log  ${Timestamp}
 	    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testLN
        ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testfnln${Timestamp}  yopmail.com
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Pro_SubType} =  Set Variable  Property Manager
        ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=7  chars=[NUMBERS]
	    ${Cust_Is_Pro_Ecomm} =  convert to boolean  True
        ${Cust_Pro_SubType_PRO_CRM_Expected} =  Set Variable    ${Cust_Pro_SubType}
        ${Cust_Pro_SubType_PRO_SF_Expected} =  Set Variable     ${Cust_Pro_SubType}
        ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website Design Scheduler
        ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Salesforce
        ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
        ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
        ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}    Flooring Services Company

        &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name_Ecomm}
                                 ...    LastName        ${Cust_Last_Name_Ecomm}
                                 ...    Email           ${Cust_Email_Id_Ecomm}
                                 ...    Password        ${Cust_Password_Ecomm}
                                 ...    CustomerType    ${Cust_CustType_Ecomm}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                                 ...    PhoneNumber     301${Cust_PhoneNumber_Ecomm}
                                 ...    CompanyName     ${Cust_CompanyName}
				                 ...    IsPro       ${Cust_Is_Pro_Ecomm}
				                 ...    OriginSystem    ${Cust_OriginSystem_Ecomm}
				                 ...    LastUpdatedSystem   ${Cust_LastSystemUpdated_Ecomm}
				                 ...    PROCRMExpectedProSubtype   ${Cust_Pro_SubType_PRO_CRM_Expected}
				                 ...    PROSFExpectedProSubtype    ${Cust_Pro_SubType_PRO_SF_Expected}
                                 ...    ProSubType      ${Cust_Pro_SubType}
                                 ...    CustFullName    ${Cust_Name_Ecomm}
                                 ...    DesignerName    ${Designer_Name}
                                 ...    InhomeAppointmentType   ${InHomePhone_Appointment_Type}
                                 ...    InstoreAppointmentType   ${InStore_Appointment_Type}
        Set Test Variable    ${Cust_Data_Create_Dict}
    END

    IF    '${Scenario}' == 'Pro_IDS'
        ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
        log  ${Timestamp}
 	    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testLN
        ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testfnln${Timestamp}  yopmail.com
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Pro_SubType} =  Set Variable  Property Manager
        ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=7  chars=[NUMBERS]
	    ${Cust_Is_Pro_Ecomm} =  convert to boolean  True
        ${Cust_Pro_SubType_PRO_CRM_Expected} =  Set Variable    ${Cust_Pro_SubType}
        ${Cust_Pro_SubType_PRO_SF_Expected} =  Set Variable     ${Cust_Pro_SubType}
        ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website Design Scheduler
        ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Salesforce
        ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
        ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
        ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}    Flooring Services Company

        &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name_Ecomm}
                                 ...    LastName        ${Cust_Last_Name_Ecomm}
                                 ...    Email           ${Cust_Email_Id_Ecomm}
                                 ...    Password        ${Cust_Password_Ecomm}
                                 ...    CustomerType    ${Cust_CustType_Ecomm}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                                 ...    PhoneNumber     301${Cust_PhoneNumber_Ecomm}
                                 ...    CompanyName     ${Cust_CompanyName}
				                 ...    IsPro       ${Cust_Is_Pro_Ecomm}
				                 ...    OriginSystem    Internal - Design Scheduler
				                 ...    LastUpdatedSystem   Internal - Design Scheduler
				                 ...    PROCRMExpectedProSubtype   ${Cust_Pro_SubType_PRO_CRM_Expected}
				                 ...    PROSFExpectedProSubtype    ${Cust_Pro_SubType_PRO_SF_Expected}
                                 ...    ProSubType      ${Cust_Pro_SubType}
                                 ...    CustFullName    ${Cust_Name_Ecomm}
                                 ...    DesignerName    ${Designer_Name}
                                 ...    InhomeAppointmentType   ${InHomePhone_Appointment_Type}
                                 ...    InstoreAppointmentType   ${InStore_Appointment_Type}
        Set Test Variable    ${Cust_Data_Create_Dict}
    END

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

Initialize Test Data Homeowner Internal DS
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
    ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
    ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnln${Timestamp}  test.com
    ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Marketing_Opt_In} =  convert to boolean  True
    ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
	${Cust_Address_Line1} =  Catenate	SEPARATOR=	123 Main St
    ${Cust_City} =  Catenate	SEPARATOR=  Arvada
    ${Cust_ZipCode} =  Catenate	SEPARATOR=  30502
    ${Cust_Is_Pro_InternalDS} =  convert to boolean  False
    ${Cust_OriginSystem_InternalDS} =  Catenate	 SEPARATOR=   Internal - Design Scheduler
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable  None
    ${Cust_Pro_SubType} =  Set Variable  None
    ${Cust_Name_InternalDS} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

    &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name}
                                 ...    LastName        ${Cust_Last_Name}
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                                 ...    PhoneNumber     301${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
				                 ...	AddressLine1	${Cust_Address_Line1}
				                 ...	City		${Cust_City}
				                 ...	Zipcode		${Cust_ZipCode}
				                 ...    IsPro       ${Cust_Is_Pro_InternalDS}
				                 ...    OriginSystem    ${Cust_OriginSystem_InternalDS}
				                 ...    HOCRMExpectedProSubtype   ${Cust_Pro_SubType_HO_CRM_Expected}
				                 ...    HOSFExpectedProSubtype    ${Cust_Pro_SubType_HO_SF_Expected}
                                 ...    ProSubType      ${Cust_Pro_SubType}
                                 ...    CustFullName    ${Cust_Name_InternalDS}
    Set Test Variable    ${Cust_Data_Create_Dict}


Initialize Test Data Pro Internal DS
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

 	${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
    ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
    ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnln${Timestamp}  yopmail.com
    ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Marketing_Opt_In} =  convert to boolean  True
    ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
    ${Cust_Address_Line1} =  Catenate	SEPARATOR=	123 Main St
    ${Cust_City} =  Catenate	SEPARATOR=  Arvada
    ${Cust_ZipCode} =  Catenate	SEPARATOR=  30502
    ${Cust_Is_Pro_InternalDS} =  convert to boolean  True
    ${Cust_OriginSystem_InternalDS} =  Catenate	 SEPARATOR=   Internal - Design Scheduler
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable     Property Manager
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable  Property Manager
    ${Cust_Pro_SubType} =  Set Variable  Property Manager
    ${Cust_Name_InternalDS} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

    &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name}
                                 ...    LastName        ${Cust_Last_Name}
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                                 ...    PhoneNumber     301${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
				                 ...	AddressLine1	${Cust_Address_Line1}
				                 ...	City		${Cust_City}
				                 ...	Zipcode		${Cust_ZipCode}
				                 ...    IsPro       ${Cust_Is_Pro_InternalDS}
				                 ...    OriginSystem    ${Cust_OriginSystem_InternalDS}
				                 ...    HOCRMExpectedProSubtype   ${Cust_Pro_SubType_HO_CRM_Expected}
				                 ...    HOSFExpectedProSubtype    ${Cust_Pro_SubType_HO_SF_Expected}
                                 ...    ProSubType      ${Cust_Pro_SubType}
                                 ...    CustFullName    ${Cust_Name_InternalDS}
    Set Test Variable    ${Cust_Data_Create_Dict}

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
    RETURN  ${Customer_Number_MyProject}