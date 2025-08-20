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

Test Teardown  Close All Browsers

*** Variables ***

${Internal_Design_Scheduler_Username}          SJ076984
${Internal_Design_Scheduler_Password}          Cricbuzz@567
${MY_Project_Store}                            104

*** Test Cases ***

Validate Trusted System For POS For HO Contact With C2P Enrollment
    [Documentation]  Validate Trusted System For POS For HO Contact With C2P Enrollment
    [Tags]  C2P_Trusted_POS_HO  TC1  CRM_Regression1
    Initialize Test Data  Salesforce_Contact_Creation_HO
    Create A Contact In Salesforce  ${HO_Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${HO_Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Sleep    10 s

Validate Trusted System For POS For Pro Contact With C2P Enrollment
    [Documentation]  Validate Trusted System For MyProject For Pro Contact With C2P Enrollment
    [Tags]  C2P_Trusted_POS_Pro  TC2  CRM_Regression1
    Initialize Test Data  Salesforce_Contact_Creation_Pro
    Create A Contact In Salesforce  ${Pro_Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Pro_Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Sleep    10 s

Validate Trusted System For MyProject For HO Contact With C2P Enrollment
    [Documentation]  Validate Trusted System For MyProject For HO Contact With C2P Enrollment
    [Tags]  C2P_Trusted_MyP_HO  TC1  CRM_Regression1
    Initialize Test Data  Salesforce_Contact_Creation_HO
    Create A Contact In Salesforce  ${HO_Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${HO_Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${HO_Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Sleep    10 s
    Update The Customer On MyProject  ${Customer_Number}  ${Cust_Data_Update_Dict_HO}
    Sleep    30 s
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Validate Trusted System For MyProject For Pro Contact With C2P Enrollment
    [Documentation]  Validate Trusted System For MyProject For Pro Contact With C2P Enrollment
    [Tags]  C2P_Trusted_MyP_Pro  TC2  CRM_Regression1
    Initialize Test Data  Salesforce_Contact_Creation_Pro
    Create A Contact In Salesforce  ${Pro_Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Pro_Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${Pro_Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Update The Customer On MyProject  ${Customer_Number}  ${Cust_Data_Update_Dict_Pro}
    Sleep    30 s
    Validate The Customer Data In CRM After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In MyProject  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Trusted System For Ecomm Account Edit Page For A HO Contact With C2P Enrollment
    [Documentation]  Verify Trusted System For Ecomm Account Edit Page For A HO Contact With C2P Enrollment
    [Tags]  C2P_AE_HO  CRM_Regression1

    Initialize Test Data  Test_WebAccountUpdate_HO
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Switch Browser    EcommBrowser
    Update The Customer Personal Details On The Account Edit Page  ${Cust_Data_Update_Dict}
    Add Or Update Marketing Preferences For The Contact In Ecomm   ${Cust_Data_Update_Dict}
    Logout From Ecomm
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Trusted System For Ecomm Account Edit Page For A Pro Contact With C2P Enrollment
    [Documentation]  Verify Trusted System For Ecomm Account Edit Page For A pRO Contact With C2P Enrollment
    [Tags]  C2P_AE_Pro  CRM_Regression1

    Initialize Test Data  Test_WebAccountUpdate_Pro
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact
    Switch Browser    EcommBrowser
    Update The Customer Personal Details On The Account Edit Page  ${Cust_Data_Update_Dict}
    Add Or Update Marketing Preferences For The Contact In Ecomm   ${Cust_Data_Update_Dict}

    Logout From Ecomm
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Validate Trusted System For Internal DS For A HO Contact With Blank Email and C2P Enrolled
    [Documentation]  Validate Trusted System For Internal DS For A HO Contact With Blank Email and C2P Enrolled
    [Tags]  IDS_HO  CRM_Regression
    Initialize Test Data  HO_Email_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Homeowner With An Appointment    ${Cust_Data_Create_Dict_IDS}    In-Store
    Sleep    18 s

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Validate Trusted System For Internal DS For A Pro Contact With Blank Phone and C2P Enrolled
    [Documentation]  Validate Trusted System For Internal DS For A Pro Contact With Blank Phone and C2P Enrolled
    [Tags]  IDS_Pro  CRM_Regression
    Initialize Test Data  Pro_Phone_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}

    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Creation Data In ES CRM  ${Cust_Data_Create_Dict}

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register A New Customer As Pro With Schedule By Designer    ${Cust_Data_Create_Dict_IDS}    In-Store
    Sleep    18 s

    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Data In CRM  ${Cust_Data_Expected_Dict}
    Validate The Customer Data In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

Validate Trusted System For POS For A HO Contact With Blank Email and C2P Enrolled
    [Documentation]  Validate Trusted System For POS For A HO Contact With Blank Email and C2P Enrolled
    [Tags]  POS  CRM_Regression1
    Initialize Test Data  Salesforce_Contact_Creation_HO
    Create A Contact In Salesforce  ${HO_Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${HO_Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${HO_Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

*** Keywords ***

Initialize Test Data
    [Arguments]  ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime

    IF  '${Scenario}' == 'Salesforce_Contact_Creation_HO'

        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_General_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String  length=9  chars=[NUMBERS]

        &{HO_Cust_Create_Salesforce_Dict} =  Create Dictionary
                             ...    firstName               ${Cust_First_Name}
                             ...    lastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}
                             ...    Phone                   9${Cust_PhoneNumber}
                             ...    Customer_Type__c        Homeowner

        Set Test Variable    ${HO_Cust_Create_Salesforce_Dict}

        &{HO_Cust_CRM_Expected_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}
                             ...    PhoneNumber             9${Cust_PhoneNumber}
                             ...    CustomerType            Homeowner

        Set Test Variable    ${HO_Cust_CRM_Expected_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_Update_Dict_HO} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    CompanyName     Flooring Update
                             ...    ProSubType      Property Manager
                             ...    EmailOptIn      True
                             ...    PhoneNumber     9${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Update_Dict_HO}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    CompanyName     Flooring Update
                             ...    ProSubType      Property Manager
                             ...    EmailOptIn      True
                             ...    PhoneNumber     9${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF    '${Scenario}' == 'Salesforce_Contact_Creation_Pro'

         ${Cust_PhoneNumber} =  Generate Random String  length=9  chars=[NUMBERS]
         ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com

         &{Pro_Cust_Create_Salesforce_Dict} =  Create Dictionary
                             ...    firstName               testfn
                             ...    lastName                testln
                             ...    Email                   ${Cust_Email_Id}
                             ...    Phone                   9${Cust_PhoneNumber}
                             ...    Customer_Type__c        Pro
                             ...    Type_of_Pro__c          Property Manager

        Set Test Variable    ${Pro_Cust_Create_Salesforce_Dict}

        &{Pro_Cust_CRM_Expected_Dict} =  Create Dictionary
                             ...    FirstName               testfn
                             ...    LastName                testln
                             ...    Email                   ${Cust_Email_Id}
                             ...    PhoneNumber             9${Cust_PhoneNumber}
                             ...    CustomerType            Pro
                             ...    ProSubType              Property Manager

        Set Test Variable    ${Pro_Cust_CRM_Expected_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               testfn
                             ...    LastName                testln
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_Update_Dict_Pro} =  Create Dictionary
                             ...    FirstName       testfn Update
                             ...    LastName        testln Update
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    Homeowner
                             ...    CompanyName     Flooring Update
                             ...    ProSubType      Property Manager
                             ...    EmailOptIn      True
                             ...    PhoneNumber     9${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Update_Dict_Pro}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       testfn Update
                             ...    LastName        testln Update
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    Homeowner
                             ...    CompanyName     Flooring Update
                             ...    ProSubType      Property Manager
                             ...    EmailOptIn      True
                             ...    PhoneNumber     9${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_WebAccountUpdate_HO'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     2${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           Update${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    EmailOptIn      True
                             ...    PhoneNumber     9${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    PrimaryStore    ${Cust_HomeStore}
                             ...    PPRMarketingOptIn   True

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    Pro
                             ...    EmailOptIn      True
                             ...    PhoneNumber     2${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    PrimaryStore    ${Cust_HomeStore}

        Set Test Variable    ${Cust_Data_Expected_Dict}

    END

    IF  '${Scenario}' == 'Test_WebAccountUpdate_Pro'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Marketing_Opt_In} =  convert to boolean  False
        ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]
        ${Cust_HomeStore} =  Set Variable  241
        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     2${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           Update${Cust_Email_Id}
                             ...    CustomerType    Homeowner
                             ...    EmailOptIn      True
                             ...    PhoneNumber     9${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    PrimaryStore    ${Cust_HomeStore}
                             ...    PPRMarketingOptIn   True

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name} Update
                             ...    LastName        ${Cust_Last_Name} Update
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    Homeowner
                             ...    EmailOptIn      True
                             ...    PhoneNumber     2${Cust_PhoneNumber}
                             ...    HomeStore       ${Cust_HomeStore}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Password        ${Cust_Password}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     Flooring Inc
                             ...    PrimaryStore    ${Cust_HomeStore}

        Set Test Variable    ${Cust_Data_Expected_Dict}

    END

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

        &{Cust_Data_Create_Dict_IDS} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           testln${Timestamp}@test.com
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      False
                                 ...    PhoneNumber     2${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
				                 ...	AddressLine1	123 Main St
				                 ...	City		Arvada
				                 ...	Zipcode		30502
				                 ...    IsPro       False
				                 ...    OriginSystem    Internal - Design Scheduler
                                 ...    ProSubType      None
                                 ...    CustFullName    ${Cust_First_Name} ${Cust_Last_Name}

        Set Test Variable    ${Cust_Data_Create_Dict_IDS}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           testln${Timestamp}@test.com
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      True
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

        ${Designer_Name} =  Catenate	    SEPARATOR=  Celeste Ousley
        ${InHomePhone_Appointment_Type} =  Catenate	    SEPARATOR=  InHomePhone
        ${InStore_Appointment_Type} =  Catenate	    SEPARATOR=  InStore

        &{Cust_Data_Create_Dict_IDS} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name} Update
                                 ...    LastName        ${Cust_Last_Name} Update
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      True
                                 ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
                                 ...    CompanyName     Flooring
				                 ...	AddressLine1	123 Main St
				                 ...	City		Arvada
				                 ...	Zipcode		30502
				                 ...    IsPro       False
				                 ...    OriginSystem    Internal - Design Scheduler
                                 ...    ProSubType      Installer
                                 ...    CustFullName    ${Cust_First_Name} ${Cust_Last_Name}
                                 ...    DesignerName    ${Designer_Name}
                                 ...    InhomeAppointmentType   ${InHomePhone_Appointment_Type}
                                 ...    InstoreAppointmentType   ${InStore_Appointment_Type}

        Set Test Variable    ${Cust_Data_Create_Dict_IDS}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     Test INC
                             ...    EmailOptIn      False
                             ...    PhoneNumber     2${Cust_PhoneNumber_Updated}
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