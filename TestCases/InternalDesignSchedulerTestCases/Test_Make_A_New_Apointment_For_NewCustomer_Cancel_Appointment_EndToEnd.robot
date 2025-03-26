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

Resource              ../../Resources/CRM/CRMAPILibrary_InternalDS.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI_InternalDS.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPIResponseValidations.robot

Resource              ../../PageObjects/InternalDesignScheduler/HomePage.robot
Resource              ../../PageObjects/InternalDesignScheduler/LoginPage.robot
Resource              ../../Resources/DesignScheduler/InternalDesignSchedulerFunctions.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***

${BROWSER}                                     Chrome
${Internal_Design_Scheduler_URL}               http://fd-dcwappdev.floordecor.com:8080/design-scheduler-qa/
${Internal_Design_Scheduler_Username}          #inputUsername
${Internal_Design_Scheduler_Password}          #inputPassword
${MY_Project_Store}                            117

*** Test Cases ***
Verify Cancellation Of A New In-Store Appointment Through Internal Designer Scheduler And Salesforce API
    [Documentation]  Cancel a new In-Store appointment and verify the cancellation in Design Scheduler and Salesforce Through API's
    [Tags]    HO_In_Store - Cancel Appointment

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With In-Store Appointment  ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}    In-Store
    Sleep    30 s
    Search For Appointment  ${Cust_Email_Id_InternalDS}
    Cancel Appointment
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Email_Id_InternalDS}
    ${Customer_Number_CRM} =  Get The Customer Number Of The Customer From The Response
    Validate Cancellation of Design Appointment Created Through Internal Designer Schedular In Salesforce Through API for Internal DS   ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API  ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Cancellation Of A New In-Home Appointment Through Internal Designer Scheduler And Salesforce API
    [Documentation]  Cancel a new In-Store appointment and verify the cancellation in Design Scheduler and Salesforce Through API's
    [Tags]    HO_Cancel_In_Home_Appointment

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With In-Home Appointment  ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}  ${Cust_Address_Line1}  ${Cust_City}  ${Cust_ZipCode}      In-Home
    Sleep    30 s
    Search For Appointment  ${Cust_Email_Id_InternalDS}
    Cancel Appointment
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Email_Id_InternalDS}
    ${Customer_Number_CRM} =  Get The Customer Number Of The Customer From The Response
    Validate Cancellation of Design Appointment Created Through Internal Designer Schedular In Salesforce Through API for Internal DS   ${Customer_Number_CRM}  h
    Delete The Customer From Salesforce Through API  ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Cancellation Of A New In-Store Appointment For Pro Through Internal Designer Scheduler And Salesforce API
    [Documentation]  Cancel a new In-Store appointment and verify the cancellation in Design Scheduler and Salesforce Through API's
    [Tags]    Pro_Cancel_Appointment_In_Store

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro For In-Store Appointment With Schedule By Date   ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}    In-Store
    Sleep    30 s
    Search For Appointment  ${Cust_Email_Id_InternalDS}
    Cancel Appointment
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Email_Id_InternalDS}
    ${Customer_Number_CRM} =  Get The Customer Number Of The Customer From The Response
    Validate Cancellation of Design Appointment Created Through Internal Designer Schedular In Salesforce Through API for Internal DS   ${Customer_Number_CRM}  s
    Delete The Customer From Salesforce Through API  ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API Internal DS  ${Customer_Number_CRM}

Verify Cancellation Of A New In-Home Appointment For Pro Through Internal Designer Scheduler And Salesforce API
    [Documentation]  Cancel a new In-Store appointment and verify the cancellation in Design Scheduler and Salesforce Through API's
    [Tags]    Pro_Cancel_Appointment_In_Home

    Initialize Test Data Homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro For In-Home Appointment With Schedule By Date   ${Cust_First_Name_InternalDS}   ${Cust_Last_Name_InternalDS}    ${Cust_PhoneNumber_InternalDS}  ${Cust_Email_Id_InternalDS}  ${Cust_Address_Line1}  ${Cust_City}  ${Cust_ZipCode}      In-Home
    Sleep    30 s
    Search For Appointment  ${Cust_Email_Id_InternalDS}
    Cancel Appointment
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Email_Id_InternalDS}
    ${Customer_Number_CRM} =  Get The Customer Number Of The Customer From The Response
    Validate Cancellation of Design Appointment Created Through Internal Designer Schedular In Salesforce Through API for Internal DS   ${Customer_Number_CRM}  h
    Delete The Customer From Salesforce Through API  ${Customer_Number_CRM}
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

    ${Cust_LastSystemUpdated_InternalDS} =  Catenate	 SEPARATOR=   SF Outbound Service
    ${Cust_OriginSystem_InternalDS} =  Catenate	 SEPARATOR=   Internal - Design Scheduler

    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable     None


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

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}