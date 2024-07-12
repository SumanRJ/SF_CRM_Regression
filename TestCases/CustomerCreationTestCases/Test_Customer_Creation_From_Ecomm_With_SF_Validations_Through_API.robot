*** Settings ***

Documentation    Verify Customer Registered From Ecomm Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

${BROWSER}                                    Chrome
${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account

*** Test Cases ***

Verify Customer Registration As Homeowner In Ecomm
    [Documentation]  Register a new customer as homeowner and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner  Regression_Customer_Creation  Smoke_Suite   CRM_Regression

    Initialize Test Data Homeowner
    Open The Staging Ecomm
    Register A Customer As  Homeowner
    #Get The Customer Number From Account Overview Page
    Logout From Ecomm
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details From CRM Matches With Values Created In Ecomm
    ${Customer_Number_Ecomm} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's    ${Customer_Number_Ecomm}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Ecomm}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_Ecomm}

Verify Customer Registration As Pro In Ecomm
    [Documentation]  Register a new customer as pro and verify the details in CRM and Salesforce Through API's
    [Tags]    test_pro  Regression_Customer_Creation  Smoke_Suite   CRM_Regression

    Initialize Test Data Pro
    Open The Staging Ecomm
    Register A Customer As  "Pro"
    #Get The Customer Number From Account Overview Page
    Logout From Ecomm
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details From CRM Matches With Values Created In Ecomm
    ${Customer_Number_Ecomm} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's    ${Customer_Number_Ecomm}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_Ecomm}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_Ecomm}

Verify Enrolling Pro In PPR On Ecomm
    [Documentation]  Register A New Customer As Pro And Enroll In PPR And Validate The Contact Details In CRM and Salesforce Through API's
    [Tags]    test_pro_ppr  Regression_Ecomm  Smoke_Suite   CRM_Regression

    Initialize Test Data  Pro_Enroll_PPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number} =    Get The Customer Number From Account Overview Page
    #Logout From Ecomm
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    Validate The Customer Contact Details In CRM For The Customer Created In Ecomm And Enrolled In PPR  ${Cust_Data_Create_Dict}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Contact Details In SF For The Customer Created In Ecomm And Enrolled In PPR    ${Customer_Number}  ${Cust_Data_Create_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API    ${Customer_Number}


*** Keywords ***

Initialize Test Data Homeowner

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
    ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]
    ${Cust_PhoneNumber_Ecomm} =  Set Variable  4${Cust_PhoneNumber}
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  Household
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable    None
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Account Creation
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Account Creation
    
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
    Set Suite Variable  ${Cust_Pro_SubType_HO_SF_Expected}
    Set Suite Variable    ${Cust_PhoneNumber_Ecomm}
    

Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]
    ${Cust_PhoneNumber_Ecomm} =  Set Variable  6${Cust_PhoneNumber}
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  True
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_CompanyName} =  Set Variable  Flooring Services Inc
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Account Creation
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Account Creation
    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable    Property Manager
    ${Cust_CustProSubType_Ecomm} =  Set Variable  Property Manager

    ${Cust_Address1_Ecomm} =  Set Variable  11700 Luna Road
    ${Cust_City_Ecomm} =  Set Variable   Dallas
    ${Cust_State_Ecomm} =  Set Variable  TX
    ${Cust_Zipcode_Ecomm} =  Set Variable   75234
    ${Cust_Store_Ecomm} =  Set Variable   104
    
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
    Set Suite Variable  ${Cust_Pro_SubType_Pro_SF_Expected}    
    Set Suite Variable    ${Cust_PhoneNumber_Ecomm}
    Set Suite Variable    ${Cust_CustProSubType_Ecomm}

    Set Suite Variable  ${Cust_Address1_Ecomm}
    Set Suite Variable  ${Cust_City_Ecomm}
    Set Suite Variable  ${Cust_State_Ecomm}
    Set Suite Variable    ${Cust_Zipcode_Ecomm}
    Set Suite Variable    ${Cust_Store_Ecomm}

Initialize Test Data
    [Arguments]  ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Pro_Enroll_PPR'
        ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_Pro_PPR_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_CompanyName} =  Set Variable  Johnson Flooring Services
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String  length=9  chars=[NUMBERS]
        ${Cust_HomeStore_Zipcode_Ecomm} =  Set Variable  75234
        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  TX
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    PhoneNumber     9${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       104
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem  Salesforce
                             ...    PPRMarketingOptIn  True
                             ...    PrimaryStore    104

        Set Test Variable    ${Cust_Data_Create_Dict}
    END


Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	18 seconds
    set global variable  ${Implicit_Wait_Time}
    

Cleanup Resources
    close all browsers