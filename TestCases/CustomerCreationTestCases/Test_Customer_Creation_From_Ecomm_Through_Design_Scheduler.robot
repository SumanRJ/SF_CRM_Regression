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
Resource    ../../Resources/DesignScheduler/InternalDesignSchedulerFunctions.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***

${Browser}                                     Chrome
${Internal_Design_Scheduler_URL}               http://fd-dcwappdev.floordecor.com:8080/design-scheduler/
${Internal_Design_Scheduler_Username}          SR079155
${Internal_Design_Scheduler_Password}          Liveyourlife@2024
${MY_Project_Store}                            117


*** Test Cases ***

Verify Customer Registration As Homeowner In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as homeowner In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    homeowner  Regression_Customer_Creation  Smoke_Suite  CRM_Regression

    Initialize Test Data Homeowner
    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  "Homeowner"    "InStore"
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's    ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
#    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
#    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration As Pro In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as Pro In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    pro  Regression_Customer_Creation  Smoke_Suite  CRM_Regression

    Initialize Test Data Pro
    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  "Pro"    "InStore"
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's    ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
#    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
#    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Adding Contractor Information On An Appointment From Ecomm Design Scheduler
    [Documentation]  dding Contractor Information On An Appointment In Ecomm Through Design Scheduler and Verify Contractor Information In Salesforce and CRM Through API's
    [Tags]    addcontractor  Regression_Customer_Creation  Smoke_Suite  CRM_Regression

    Initialize Test Data Homeowner
    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  "Homeowner"    "InStore"
    Add Contractor Information

    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Contractor_Email}
#    Verify The Contractor Details In CRM Matches With Values Created In Ecomm Through Design Services   ${Contractor_FirstName}      ${Contractor_LastName}      ${Contractor_Email}
    Sleep    60 s
    Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's    ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Validate The Contractor Data In SF After The Contractor Is Created Through Customer New Ecomm Design Appointment   ${Customer_Number_CRM}   ${Contractor_Email}     ${Contractor_PhoneNumber}       ${Contractor_FirstName}      ${Contractor_LastName}     ${Contractor_CompanyName}

Verify Customer Registration As Homeowner By Creating an In-Store Appoinment Through Internal Designer Scheduler
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler by creating In-Store appointment and verify the details in CRM and Salesforce Through API's
    [Tags]    HO_InStore_ByDate     Smoke_Suite  CRM_Regression

    Initialize Test Data Homeowner Internal DS
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With An Appointment    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}       In-Store
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s

Verify Customer Registration As Pro By Creating an InHomePhone Appoinment Through Internal Designer Scheduler with Schedule By Date
    [Documentation]  Register a new customer as Pro Through Internal Designer Scheduler with appointment type as InHomePhone and verify the details in CRM and Salesforce Through API's
    [Tags]    New_Pro_InHomePhone_ByDate  Smoke_Suite  CRM_Regression

    Initialize Test Data Pro Internal DS
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro With Appointment Through Schedule By Date    ${Cust_First_Name_InternalDS}       ${Cust_Last_Name_InternalDS}        ${Cust_PhoneNumber_InternalDS}        ${Cust_Email_Id_InternalDS}   ${Cust_CompanyName}       In-Home Phone
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  p
#    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
#    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}
*** Keywords ***

Initialize Test Data Homeowner

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testhots${timestamp}  yopmail.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  Household
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website Design Scheduler
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website Design Scheduler
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable    ${EMPTY}
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable    None
    ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
    ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
    ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore
    ${Contractor_FirstName} =  Catenate	SEPARATOR=	testCONTFN
    ${Contractor_LastName} =  Catenate	SEPARATOR=  testCONTLN
    ${Contractor_Email} =  Catenate	    SEPARATOR=@  testcontr${timestamp}  yopmail.com
    ${Contractor_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Contractor_CompanyName} =  Catenate	SEPARATOR=  testCONTCOMP${timestamp}
    ${Project_Budget} =  Generate Random String    length=4  chars=[NUMBERS]
    ${Project_Timeline} =  Catenate	    SEPARATOR=  3-6 months
    ${Project_Room} =  Catenate	    SEPARATOR=  Kitchen
    ${Project_ProdType} =  Catenate	    SEPARATOR=  cntrtops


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
    Set Suite Variable  ${Designer_Name}
    Set Suite Variable  ${InHomePhone_Appointment_Type}
    Set Suite Variable  ${InStore_Appointment_Type}
    Set Suite Variable  ${Contractor_FirstName}
    Set Suite Variable  ${Contractor_LastName}
    Set Suite Variable  ${Contractor_Email}
    Set Suite Variable  ${Contractor_PhoneNumber}
    Set Suite Variable  ${Contractor_CompanyName}
    Set Suite Variable  ${Project_Budget}
    Set Suite Variable  ${Project_Timeline}
    Set Suite Variable  ${Project_Room}
    Set Suite Variable  ${Project_ProdType}

Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  yopmail.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  True
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}    Flooring Services Company
    ${Cust_Pro_SubType} =  Catenate	    SEPARATOR=${SPACE}    Property Manager
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]

    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website Design Scheduler
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website Design Scheduler

    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable    ${Cust_Pro_SubType}
    ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
    ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
    ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore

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
    Set Suite Variable  ${InHomePhone_Appointment_Type}
    Set Suite Variable  ${InStore_Appointment_Type}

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

Initialize Test Data Homeowner Internal DS
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_InternalDS} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_InternalDS} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_InternalDS} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
    ${Cust_CustType_InternalDS} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_InternalDS} =  convert to boolean  False
    ${Cust_Name_InternalDS} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_InternalDS}  ${Cust_Last_Name_InternalDS}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_InternalDS}  Household
    ${Cust_Password_InternalDS} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_InternalDS} =  convert to boolean  True
    ${Cust_OriginSystem_InternalDS} =  Catenate	 SEPARATOR=   Internal - Design Scheduler
    ${Cust_LastSystemUpdated_InternalDS} =  Catenate	 SEPARATOR=   SF Outbound Service
    ${Cust_PhoneNumber_InternalDS} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable    None
    ${Cust_Address_Line1} =  Catenate	SEPARATOR=	123 Main St
    ${Cust_City} =  Catenate	SEPARATOR=  Arvada
    ${Cust_ZipCode} =  Catenate	SEPARATOR=  30502
    ${Cust_Stage Name_InternalDS} =  Catenate	SEPARATOR=  Shipping
    ${Cust_Store_Name_InternalDS} =  Catenate	SEPARATOR=  117 - Arvada
    ${Cust_Has_DesignAppointment_InternalDS} =  Set Variable    True
    ${Cust_Pro_SubType} =  Set Variable    Unknown
    ${Cust_AppointmentType_InHome_InternalDS} =  Set Variable   h
    ${Contractor_Name} =  Catenate	SEPARATOR=	testcontr${timestamp}
    ${Contractor_FirstName} =  Catenate	SEPARATOR=	testCONTFN
    ${Contractor_LastName} =  Catenate	SEPARATOR=  testCONTLN
    ${Contractor_Email} =  Catenate	    SEPARATOR=@  testcontr${timestamp}  yopmail.com
    ${Contractor_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Contractor_CompanyName} =  Catenate	SEPARATOR=  testCONTCOMP${timestamp}


    set suite variable  ${Cust_First_Name_InternalDS}
    set suite variable  ${Cust_Last_Name_InternalDS}
    set suite variable  ${Cust_Email_Id_InternalDS}
    set suite variable  ${Cust_Password_InternalDS}
    set suite variable  ${Cust_Is_Pro_InternalDS}
    set suite variable  ${Cust_CustType_InternalDS}
    set suite variable  ${Cust_Marketing_Opt_In_InternalDS}
    set suite variable  ${Cust_Name_InternalDS}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_OriginSystem_InternalDS}
    Set Suite Variable  ${Cust_LastSystemUpdated_InternalDS}
    Set Suite Variable  ${Cust_PhoneNumber_InternalDS}
    Set Suite Variable  ${Cust_Pro_SubType_HO_CRM_Expected}
    Set Suite Variable  ${Cust_Pro_SubType_HO_SF_Expected}
    Set Suite Variable  ${Cust_Address_Line1}
    Set Suite Variable  ${Cust_City}
    Set Suite Variable  ${Cust_ZipCode}
    Set Suite Variable  ${Cust_Stage Name_InternalDS}
    Set Suite Variable  ${Cust_Store_Name_InternalDS}
    Set Suite Variable  ${Cust_Has_DesignAppointment_InternalDS}
    Set Suite Variable  ${Cust_AppointmentType_InHome_InternalDS}
    Set Suite Variable  ${Cust_Pro_SubType}
    Set Suite Variable  ${Contractor_FirstName}
    Set Suite Variable  ${Contractor_LastName}
    Set Suite Variable  ${Contractor_Email}
    Set Suite Variable  ${Contractor_PhoneNumber}
    Set Suite Variable  ${Contractor_CompanyName}
    Set Suite Variable  ${Contractor_Name}

Initialize Test Data Pro Internal DS
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_InternalDS} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_InternalDS} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_InternalDS} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_CustType_InternalDS} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_InternalDS} =  convert to boolean  True
    ${Cust_Name_InternalDS} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_InternalDS}  ${Cust_Last_Name_InternalDS}
    ${Cust_Password_InternalDS} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_InternalDS} =  convert to boolean  True
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}    Flooring Services Company
    ${Cust_Pro_SubType} =  Set Variable     Property Manager
    ${Cust_PhoneNumber_InternalDS} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Address_Line1} =  Catenate	SEPARATOR=	123 Main St
    ${Cust_City} =  Catenate	SEPARATOR=  Arvada
    ${Cust_ZipCode} =  Catenate	SEPARATOR=  30502
    ${Cust_Stage Name_InternalDS} =  Catenate	SEPARATOR=  Shipping
    ${Cust_Store_Name_InternalDS} =  Catenate	SEPARATOR=  117 - Arvada
    ${Cust_Has_DesignAppointment_InternalDS} =  Set Variable    True
    ${Cust_LastSystemUpdated_InternalDS} =  Catenate	 SEPARATOR=   SF Outbound Service
    ${Cust_OriginSystem_InternalDS} =  Catenate	 SEPARATOR=   Internal - Design Scheduler
    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable     Property Manager
    ${Cust_AppointmentType_InHome_InternalDS} =  Set Variable   h
    ${Contractor_Name} =  Catenate	SEPARATOR=	testcontr${timestamp}
    ${Contractor_FirstName} =  Catenate	SEPARATOR=	testCONTFN
    ${Contractor_LastName} =  Catenate	SEPARATOR=  testCONTLN
    ${Contractor_Email} =  Catenate	    SEPARATOR=@  testcontr${timestamp}  yopmail.com
    ${Contractor_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Contractor_CompanyName} =  Catenate	SEPARATOR=  testCONTCOMP${timestamp}

    set suite variable  ${Cust_First_Name_InternalDS}
    set suite variable  ${Cust_Last_Name_InternalDS}
    set suite variable  ${Cust_Email_Id_InternalDS}
    set suite variable  ${Cust_Password_InternalDS}
    set suite variable  ${Cust_Is_Pro_InternalDS}
    set suite variable  ${Cust_CustType_InternalDS}
    set suite variable  ${Cust_Marketing_Opt_In_InternalDS}
    set suite variable  ${Cust_Name_InternalDS}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_OriginSystem_InternalDS}
    Set Suite Variable  ${Cust_LastSystemUpdated_InternalDS}
    Set Suite Variable  ${Cust_Pro_SubType}
    Set Suite Variable  ${Cust_PhoneNumber_InternalDS}
    Set Suite Variable  ${Cust_Pro_SubType_Pro_SF_Expected}
    Set Suite Variable  ${Cust_Address_Line1}
    Set Suite Variable  ${Cust_City}
    Set Suite Variable  ${Cust_ZipCode}
    Set Suite Variable  ${Cust_Stage Name_InternalDS}
    Set Suite Variable  ${Cust_Store_Name_InternalDS}
    Set Suite Variable  ${Cust_Has_DesignAppointment_InternalDS}
    Set Suite Variable  ${Cust_AppointmentType_InHome_InternalDS}
    Set Suite Variable  ${Cust_Pro_SubType}
    Set Suite Variable  ${Contractor_FirstName}
    Set Suite Variable  ${Contractor_LastName}
    Set Suite Variable  ${Contractor_Email}
    Set Suite Variable  ${Contractor_PhoneNumber}
    Set Suite Variable  ${Contractor_CompanyName}
    Set Suite Variable  ${Contractor_Name}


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