*** Settings ***

Documentation    Verify Customer Registered by creating appointment From Internal Design Scheduler Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Ecomm/DesignServicesLibrary.robot
Library                base64

Resource              ../../Resources/CRM/CRMAPILibrary_InternalDS.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI_InternalDS.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot

Resource              ../../PageObjects/InternalDesignScheduler/HomePage.robot
Resource              ../../PageObjects/InternalDesignScheduler/LoginPage.robot
Resource              ../../Resources/DesignScheduler/InternalDesignSchedulerFunctions.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***

${BROWSER}                                     Chrome
${Internal_Design_Scheduler_URL}               http://fd-dcwappdev.floordecor.com:8080/design-scheduler-qa/
${Internal_Design_Scheduler_Username}          #inputuserName
${Internal_Design_Scheduler_Password}          #inputpassword
${MY_Project_Store}                            117


*** Test Cases ***
Verify Customer Registration As Homeowner By Creating a Virtual Appoinment Through Internal Designer Scheduler
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_HO_Virtual

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  v
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Pro By Creating a Virtual Appoinment Through Internal Designer Scheduler
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_Pro_Virtual

    Initialize Test Data Pro
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  v
    Delete The Customer From Salesforce Through API  ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Homeowner By Creating an In-Store Appoinment Through Internal Designer Scheduler
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler by creating In-Store appointment and verify the details in CRM and Salesforce Through API's
    [Tags]    HO_In_Store

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With In-Store appointment    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}       In-Store
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Homeowner By Creating an In-Home Appoinment Through Internal Designer Scheduler
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler by creating In-Home appointment and verify the details in CRM and Salesforce Through API's
    [Tags]    HO_In_Home

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner with In-Home Appointment    ${Cust_First_Name_InternalDS}      ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}      ${Cust_Email_Id_InternalDS}     ${Cust_Address_Line1}       ${Cust_City}        ${Cust_ZipCode}
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Sleep    30 s
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  h
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Homeowner By Creating a Virtual Appoinment Through Internal Designer Scheduler with Schedule By Designer
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_HO_Virtual_ByDesigner

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With Schedule By Designer    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}       Virtual
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  v
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Pro By Creating a Virtual Appoinment Through Internal Designer Scheduler with Schedule By Designer
    [Documentation]  Register a new customer as Pro Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_Pro_Virtual_ByDesigner

    Initialize Test Data Pro
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro With Schedule By Designer    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}     Virtual
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  v
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Homeowner By Creating an Instore Appoinment Through Internal Designer Scheduler with Schedule By Designer
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_HO_InStore_ByDesigner

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With Schedule By Designer    ${Cust_First_Name_InternalDS}       ${Cust_Last_Name_InternalDS}        ${Cust_PhoneNumber_InternalDS}        ${Cust_Email_Id_InternalDS}       In-Store
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Pro By Creating an Instore Appoinment Through Internal Designer Scheduler with Schedule By Designer
    [Documentation]  Register a new customer as Pro Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_Pro_InStore_ByDesigner

    Initialize Test Data Pro
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro With Schedule By Designer    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}     In-Store
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Homeowner By Creating an Inhome Appoinment Through Internal Designer Scheduler with Schedule By Designer
    [Documentation]  Register a new customer as homeowner Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_HO_InHome_ByDesigner

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner InHome Appointment With Schedule By Designer    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}      ${Cust_Email_Id_InternalDS}        ${Cust_Address_Line1}       ${Cust_City}        ${Cust_ZipCode}     In-Home
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  h
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Customer Registration As Pro By Creating an Inhome Appoinment Through Internal Designer Scheduler with Schedule By Designer
    [Documentation]  Register a new customer as Pro Through Internal Designer Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    New_Pro_InHome_ByDesigner

    Initialize Test Data Pro
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro InHome Appointment With Schedule By Designer    ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}      ${Cust_Email_Id_InternalDS}        ${Cust_Address_Line1}       ${Cust_City}        ${Cust_ZipCode}     In-Home
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS  ${Cust_Email_Id_InternalDS}
    Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS   ${Customer_Number_CRM}
    Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS    ${Customer_Number_CRM}
    Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS    ${Customer_Number_CRM}  h
    Delete The Customer From Salesforce Through API   ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

*** Keywords ***

Initialize Test Data Homeowner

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
    ${Cust_Marketing_Opt_In_InternalDS} =  convert to boolean  False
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


Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_InternalDS} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_InternalDS} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_InternalDS} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_CustType_InternalDS} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_InternalDS} =  convert to boolean  True
    ${Cust_Name_InternalDS} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_InternalDS}  ${Cust_Last_Name_InternalDS}
    ${Cust_Password_InternalDS} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_InternalDS} =  convert to boolean  False
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}    Flooring Services Company
    ${Cust_Pro_SubType} =  Set Variable
    ${Cust_PhoneNumber_InternalDS} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Address_Line1} =  Catenate	SEPARATOR=	123 Main St
    ${Cust_City} =  Catenate	SEPARATOR=  Arvada
    ${Cust_ZipCode} =  Catenate	SEPARATOR=  30502
    ${Cust_Stage Name_InternalDS} =  Catenate	SEPARATOR=  Shipping
    ${Cust_Store_Name_InternalDS} =  Catenate	SEPARATOR=  117 - Arvada
    ${Cust_Has_DesignAppointment_InternalDS} =  Set Variable    True
    ${Cust_LastSystemUpdated_InternalDS} =  Catenate	 SEPARATOR=   SF Outbound Service
    ${Cust_OriginSystem_InternalDS} =  Catenate	 SEPARATOR=   Internal - Design Scheduler
    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable     None
    ${Cust_AppointmentType_InHome_InternalDS} =  Set Variable   h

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

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}