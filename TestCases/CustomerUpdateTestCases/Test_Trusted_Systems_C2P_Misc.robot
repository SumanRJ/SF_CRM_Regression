*** Settings ***
Documentation  All Tests Related To C2P Validations on Trust Grid Matrix are Located Here
Resource    ../../Resources/CRM/CRMAPILibrary.robot
Resource    ../../Resources/Salesforce/SalesforceLibrary.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/FD_Global_Environment_Variables.robot
Resource    ../../Resources/CRM/CRMMyProjectValidations.robot
Resource    ../../Resources/DesignScheduler/InternalDesignSchedulerFunctions.robot
Resource    ../../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource    ../../Resources/Ecomm/DesignServicesLibrary.robot

Test Teardown  Close All Browsers

*** Variables ***

${Internal_Design_Scheduler_Username}          SJ076984
${Internal_Design_Scheduler_Password}          Idlebrain@567
${MY_Project_Store}                            104

*** Test Cases ***

Verify Customer Update For Existing HO C2P Customer With Email OptIn And Blank EmailId On Billing Checkout Page
    [Documentation]  Create a Homeowner account without email id and with phone number and EmailOptIn through myproject,
    ...  then using guest checkout  add email id for that phone number and emailoptout.Should update email address on existing contact in CRM/SF.
    ...  Validate First name, last name, email id, phone number and EmailOptIn Flag
    [Tags]   C2P_Billing_HO  CRM_Regression1

    Initialize Test Data  HO_Email_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Register A Customer In Ecomm Website Through Guest Checkout  ${Cust_Data_Create_Dict_Billing}
    Sleep    30 seconds

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM   ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Customer Update For Existing Pro C2P Customer With Email Optout And Blank Phone On Billing Checkout Page
    [Documentation]  Create a Pro account without Blank PhoneNumber and with EmailID And EmailOptout through myproject,
    ...  then using guest checkout  add Phone Number for that Email and emailoptIn.Should update PhoneNumber on existing contact in CRM/SF.
    ...  Validate First name, last name, email id, phone number and EmailOptIn Flag
    [Tags]   C2P_Billing_Pro  CRM_Regression1

    Initialize Test Data  Pro_Phone_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Register A Customer In Ecomm Website Through Guest Checkout  ${Cust_Data_Create_Dict_Billing}
    Sleep    30 seconds

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM   ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Customer Update For Existing Pro C2P Customer With Email Optout And Blank Phone On Website Design Scheduler Page
    [Documentation]  Create a Pro account without Blank PhoneNumber and with EmailID And EmailOptout through myproject,
    ...  then using Website Design  add Phone Number for that Email and emailoptIn.Should update PhoneNumber on existing contact in CRM/SF.
    ...  Validate First name, last name, email id, phone number and EmailOptIn Flag
    [Tags]   C2P_WebDesign_Pro_Phone  CRM_Regression1

    Initialize Test Data  Pro_Phone_Blank_EcommDS
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  ${Cust_Data_Create_Dict_EcommDS}    "InStore"
    Sleep    30 s

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM   ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Customer Update For Existing Pro C2P Customer With Email OptIn And Blank Email On Website Design Scheduler Page
    [Documentation]  Create a Pro account with PhoneNumber and with Blank EmailID And EmailOptIn through myproject,
    ...  then using Website Design  add Email for that PhoneNumber and emailoptOut.Should update Email on existing contact in CRM/SF.
    ...  Validate First name, last name, email id, phone number and EmailOptIn Flag
    [Tags]   C2P_WebDesign_Pro_Email  CRM_Regression1

    Initialize Test Data  Pro_Email_Blank_EcommDS
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As  ${Cust_Data_Create_Dict_EcommDS}    "InStore"
    Sleep    30 s

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM   ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Trusted System For A PRO C2P Contact With Blank Phone From Website Catalog Form
    [Documentation]  Create a Pro account without Phone number and with email id, EmailOptOut through myproject then using catalog request form,
    ...  add phone number for that email id,and EmailOptIn and Update All fields With respect to EmailID
    ...  Should update phone number  on existing contact in CRM/SF.Validate First name, last name, email id, phone number,email
    [Tags]  C2P_CatalogForm_Pro_Phone  CRM_Regression1
    Initialize Test Data  Test_CatalogForm_Pro_Phone
    ${Customer_Number} =    Create A New Customer On MyProject  ${Cust_Data_Create_Dict}

    Sleep    8 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request  ${Cust_Data_Create_Dict_CatalogForm}
    Sleep  15 seconds

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM   ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Trusted System For A PRO C2P Contact With Blank Email From Website Catalog Form
    [Documentation]  Create a Pro account without Email and with PhoneNumber, EmailOptIN through myproject then using catalog request form,
    ...  add Email for that PhoneNumber,and EmailOptOut and Update All fields With respect to PhoneNumber
    ...  Should update Email on existing contact in CRM/SF.Validate First name, last name, email id, phone number,email,EmailOptIn Flag
    [Tags]  C2P_CatalogForm_Pro_Email  CRM_Regression1

    Initialize Test Data  Test_CatalogForm_Pro_Email
    ${Customer_Number} =    Create A New Customer On MyProject  ${Cust_Data_Create_Dict}

    Sleep    8 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    #Login TO Salesforce  ${SF_Username}   ${SF_Password}
    #Search For The Contact In Salesforce   ${Cust_SF_Dict}
    #Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request  ${Cust_Data_Create_Dict_CatalogForm}
    Sleep  15 seconds

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM   ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

*** Keywords ***

Initialize Test Data
    [Arguments]  ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime


    IF  '${Scenario}' == 'HO_Email_Blank'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Set Variable  ${EMPTY}
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]

         &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     2${Cust_PhoneNumber}

         Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   2${Cust_PhoneNumber}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_Create_Dict_Billing} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           testln${Timestamp}@test.com
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      False
                                 ...    PhoneNumber     2${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
                                 ...    Address1        11900 Research Rd
                                 ...    City            Frisco
                                 ...    State           TX
                                 ...    Zipcode         75033
                                 ...    Name            ${Cust_First_Name} ${Cust_Last_Name}

        Set Test Variable    ${Cust_Data_Create_Dict_Billing}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           testln${Timestamp}@test.com
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      False
                             ...    PhoneNumber     2${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Pro_Phone_Blank'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Set Variable  testln${Timestamp}@test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Set Variable    ${EMPTY}
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=9  chars=[NUMBERS]

         &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    ProSubType      Property Manager

         Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_Create_Dict_Billing} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      True
                                 ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
                                 ...    CompanyName     Flooring
				                 ...    Address1        11900 Research Rd
                                 ...    City            Frisco
                                 ...    State           TX
                                 ...    Zipcode         75033
                                 ...    Name            ${Cust_First_Name} ${Cust_Last_Name}
                                 ...    ProSubType      Installer


        Set Test Variable    ${Cust_Data_Create_Dict_Billing}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      True
                             ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
                             ...    ProSubType      Property Manager

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Pro_Email_Blank_EcommDS'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Set Variable  ${EMPTY}

        ${Cust_Email_Id_Updated} =  Set Variable  testln${Timestamp}@test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]

         &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     6${Cust_PhoneNumber}
                             ...    ProSubType      Property Manager

         Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   6${Cust_PhoneNumber}

        Set Test Variable    ${Cust_SF_Dict}

        ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
        ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
        ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore

        &{Cust_Data_Create_Dict_EcommDS} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           ${Cust_Email_Id_Updated}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      False
                                 ...    PhoneNumber     6${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
				                 ...    Address1        11900 Research Rd
                                 ...    City            Frisco
                                 ...    State           TX
                                 ...    Zipcode         75033
                                 ...    Name            ${Cust_First_Name} ${Cust_Last_Name}
                                 ...    ProSubType      Installer
                                 ...    DesignerName    ${Designer_Name}
                                 ...    InhomeAppointmentType   ${InHomePhone_Appointment_Type}
                                 ...    InstoreAppointmentType   ${InStore_Appointment_Type}

        Set Test Variable    ${Cust_Data_Create_Dict_EcommDS}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      False
                             ...    PhoneNumber     6${Cust_PhoneNumber}
                             ...    ProSubType      Installer

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Pro_Phone_Blank_EcommDS'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Set Variable  testln${Timestamp}@test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Set Variable    ${EMPTY}
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=9  chars=[NUMBERS]

         &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    ProSubType      Property Manager

         Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
        ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
        ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore

        &{Cust_Data_Create_Dict_EcommDS} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      True
                                 ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
                                 ...    CompanyName     Flooring
				                 ...    Address1        11900 Research Rd
                                 ...    City            Frisco
                                 ...    State           TX
                                 ...    Zipcode         75033
                                 ...    Name            ${Cust_First_Name} ${Cust_Last_Name}
                                 ...    ProSubType      Installer
                                 ...    DesignerName    ${Designer_Name}
                                 ...    InhomeAppointmentType   ${InHomePhone_Appointment_Type}
                                 ...    InstoreAppointmentType   ${InStore_Appointment_Type}

        Set Test Variable    ${Cust_Data_Create_Dict_EcommDS}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      True
                             ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
                             ...    ProSubType      Installer

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_CatalogForm_Pro_Phone'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Set Variable  testln${Timestamp}@test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Set Variable    ${EMPTY}
        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=9  chars=[NUMBERS]

         &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    ProSubType      Property Manager

         Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_Create_Dict_CatalogForm} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      True
                                 ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
                                 ...    CompanyName     Flooring
				                 ...    Address1        11900 Research Rd
                                 ...    City            Frisco
                                 ...    State           TX
                                 ...    Zipcode         75033
                                 ...    Name            ${Cust_First_Name} ${Cust_Last_Name}
                                 ...    ProSubType      Installer


        Set Test Variable    ${Cust_Data_Create_Dict_CatalogForm}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      True
                             ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
                             ...    ProSubType      Property Manager

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_CatalogForm_Pro_Email'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Set Variable  ${EMPTY}
        ${Cust_Email_Id_Updated} =  Set Variable  testln${Timestamp}@test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]

         &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     6${Cust_PhoneNumber}
                             ...    ProSubType      Property Manager

         Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   6${Cust_PhoneNumber}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_Create_Dict_CatalogForm} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           ${Cust_Email_Id_Updated}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      False
                                 ...    PhoneNumber     6${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
				                 ...    Address1        11900 Research Rd
                                 ...    City            Frisco
                                 ...    State           TX
                                 ...    Zipcode         75033
                                 ...    Name            ${Cust_First_Name} ${Cust_Last_Name}
                                 ...    ProSubType      Installer


        Set Test Variable    ${Cust_Data_Create_Dict_CatalogForm}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id_Updated}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      False
                             ...    PhoneNumber     6${Cust_PhoneNumber}
                             ...    ProSubType      Property Manager

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

Create A New Customer On MyProject
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    102  102   ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    RETURN  ${Customer_Number_MyProject}