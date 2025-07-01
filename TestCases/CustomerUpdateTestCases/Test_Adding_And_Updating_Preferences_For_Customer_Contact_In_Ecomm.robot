*** Settings ***
Documentation    Automate Adding and Updating preferences for a contact in ecomm and validate in CRM/SF

Library             SeleniumLibrary
Library              Collections
Resource            ../../Resources/Ecomm/EcommLibrary.robot
Resource            ../../Resources/CRM/CRMAPILibrary.robot
Resource            ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource            ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot


Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources
Test Teardown         Close All Browsers

*** Variables ***

#${BROWSER}                                    Chrome
#${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account


*** Test Cases ***

Verify Adding Marketing Preferences For A Homeowner Customer And Validating Preferences In CRM And SF
    [Documentation]  When Homeowner user can login to account and add marketing preferences through Robot framework and
    ...  validate preference object in CRM and SF.
    [Tags]  Preferences_Ho  Regression_Customer_Update  Regression_Update  CRM_Regression
    Initialize Test Data  Homeowner_OptIn
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    Add Or Update Marketing Preferences For The Contact In Ecomm    ${Cust_Data_Create_Dict}
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    Validate The Customer Data And Preferences In CRM  ${Cust_Data_Create_Dict}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Data And Customer Preferences In Salesforce For The Contact  ${Customer_Number_HO}  ${Cust_Data_Create_Dict}
    Set To Dictionary  ${Cust_Data_Create_Dict}   EmailOptIn=${EmailOptIn_Updated}
    Add Or Update Marketing Preferences For The Contact In Ecomm    ${Cust_Data_Create_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number_HO}
    Validate The Customer Data And Preferences In CRM  ${Cust_Data_Create_Dict}
    Validate The Customer Data And Customer Preferences In Salesforce For The Contact  ${Customer_Number_HO}  ${Cust_Data_Create_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_HO}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_HO}



Verify Adding Marketing Preferences And PPR Prferences For A Pro PPR Enrolled Customer And Validating Preferences In CRM And SF
    [Documentation]  When pro user can login to the account and add Marketing and PPR preferences for a Pro PPR enrolled
     ...  contact through Robot framework and validate preference object in CRM and SF.
    [Tags]  Preferences_Pro  Regression_Customer_Update  Regression_Update  CRM_Regression  CRM_Debug
    Initialize Test Data  Pro_Enroll_PPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number} =    Get The Customer Number From Account Overview Page
    Add Or Update Marketing Preferences For The Contact In Ecomm    ${Cust_Data_Create_Dict}
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    Validate The Customer Contact Details In CRM For The Customer Created In Ecomm And Enrolled In PPR  ${Cust_Data_Create_Dict}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Contact Details In SF For The Customer Created In Ecomm And Enrolled In PPR    ${Customer_Number}  ${Cust_Data_Create_Dict}
    Set To Dictionary  ${Cust_Data_Create_Dict}   EmailOptIn=${EmailOptIn_Updated}  PPRMarketingOptIn=${Cust_PPRMarketingOptIn_Updated}
    Add Or Update Marketing Preferences For The Contact In Ecomm    ${Cust_Data_Create_Dict}
    Sleep    30 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Customer Contact Details In CRM For The Customer Created In Ecomm And Enrolled In PPR  ${Cust_Data_Create_Dict}
    Set To Dictionary  ${Cust_Data_Create_Dict}   LastUpdatedSystem=Website - Preference Center
    Validate The Customer Contact Details In SF For The Customer Created In Ecomm And Enrolled In PPR    ${Customer_Number}  ${Cust_Data_Create_Dict}
    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API    ${Customer_Number}

Verify Updating Marketing Preferences And PPR Prferences For A Pro PPR Enrolled Customer From Salesforce And Validating Preferences In CRM And Ecomm
    [Documentation]  Create an ecomm PPR Enrolled account,Validate preferences(Marketing, ppr flags) in ecomm, CRM and SF.
    ...  Update preferences (both to false) in SF, Validate preferences in CRM and ecomm.
    [Tags]  Preferences_Pro_PPR  Regression_Customer_Update  Regression_Update  CRM_Regression

    Initialize Test Data  Pro_Enroll_PPR_Preferences
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    Get The Marketing Marketing Preferences Values From Ecomm
    Sleep    10 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Contact Details In CRM For The Customer Created In Ecomm And Enrolled In PPR  ${Cust_Data_Create_Dict}
    Validate The Customer Contact Details In SF For The Customer Created In Ecomm And Enrolled In PPR    ${Customer_Number}  ${Cust_Data_Create_Dict}
    #Add Or Update Marketing Preferences For The Contact In Ecomm    ${Cust_Preferences_Update_Dict}
    Update The Email OptIn For The Contact In SF  ${Customer_Number}  ${Customer_Preferences_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    Validate The Marketing Preferences In Ecomm   ${Cust_Preferences_Update_Dict}
    Validate The Customer Contact Details In CRM For The Customer Created In Ecomm And Enrolled In PPR  ${Cust_Data_Expected_Dict}
    #Validate The Customer Contact Details In SF For The Customer Created In Ecomm And Enrolled In PPR    ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Adding Preferences In SF And Validating The Contact In Ecomm
    [Documentation]  Create a contact in SF with email optin , using same email id create a account on ecomm.
    ...  Now validate preferences on ecomm is matching with preferences in CRM/SF
    [Tags]  Preferences_Validations_SF  Regression_Update
    Initialize Test Data  Salesforce_Contact_Creation
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Open The Staging Ecomm
    TRY
         Register A Customer From Account Registration Page  ${Cust_Data_Ecomm_Create_Dict}
    EXCEPT
         Log  Click On My Account to Log into account
    FINALLY
        #RegisterCustomerPage.Click On Register
        Log  Successfullly logged Into Account
    END
    ${Email_Optin_Ecomm} =  Get The EmailOptIn Value From Ecomm Preferences
    Sleep    10 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Email_Optin_Ecomm}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}  ${Email_Optin_Ecomm}




*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Homeowner_OptIn'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_General_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String  length=7  chars=[NUMBERS]

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}
                             ...    CompanyName     ${Cust_Last_Name} household
                             ...    PhoneNumber           214${Cust_PhoneNumber_Ecomm}

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${EmailOptIn_Updated} =  Convert To Boolean    False
        Set Test Variable    ${EmailOptIn_Updated}

    END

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
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String  length=7  chars=[NUMBERS]
        ${Cust_HomeStore_Zipcode_Ecomm} =  Set Variable  75234
        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  TX
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033
        ${Cust_General_Opt_In} =  convert to boolean  True
        ${Cust_PPR_Marketing_OptIn} =  convert to boolean  True

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       104
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem   Website - Preference Center
                             ...    PPRMarketingOptIn   ${Cust_PPR_Marketing_OptIn}
                             ...    PrimaryStore    104

        ${EmailOptIn_Updated} =  Convert To Boolean    False
        ${Cust_PPRMarketingOptIn_Updated} =  convert to boolean  False

        Set Test Variable    ${Cust_Data_Create_Dict}
        Set Test Variable    ${EmailOptIn_Updated}
        Set Test Variable    ${Cust_PPRMarketingOptIn_Updated}

    END

    IF  '${Scenario}' == 'Pro_Enroll_PPR_Preferences'
        ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
        ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_Pro_PPR_Opt_In_Ecomm} =  convert to boolean  True
        ${Cust_CompanyName} =  Set Variable  Johnson Flooring Services
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String  length=7  chars=[NUMBERS]
        ${Cust_HomeStore_Zipcode_Ecomm} =  Set Variable  75234
        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  TX
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033
        ${Cust_General_Opt_In} =  convert to boolean  True
        ${Cust_PPR_Marketing_OptIn} =  convert to boolean  True

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       104
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem   Salesforce
                             ...    PPRMarketingOptIn   ${Cust_PPR_Marketing_OptIn}
                             ...    PrimaryStore    104

        ${EmailOptIn_Updated} =  Convert To Boolean    False
        ${Cust_PPRMarketingOptIn_Updated} =  convert to boolean  False

        &{Cust_Preferences_Update_Dict} =  Create Dictionary
                             ...    EmailOptIn               ${EmailOptIn_Updated}
                             ...    PPRMarketingOptIn        ${Cust_PPRMarketingOptIn_Updated}
                             ...    CustomerType             Pro

        ${Cust_Marketing_Opt_In_Updated} =  Convert To Boolean    False
        ${Cust_PPR_Opt_In_Updated} =  Convert To Boolean    False

        &{Customer_Preferences_Dict} =  Create Dictionary
                                        ...     General_Marketing_Opt_In__c          ${Cust_Marketing_Opt_In_Updated}
                                        ...     PPR_Marketing_Opt_In__c              ${Cust_PPR_Opt_In_Updated}
        Set Test Variable    ${Customer_Preferences_Dict}



        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${EmailOptIn_Updated}
                             ...    PhoneNumber     214${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       104
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    Website - Account Creation
                             ...    LastUpdatedSystem   Salesforce
                             ...    PPRMarketingOptIn   ${Cust_PPRMarketingOptIn_Updated}
                             ...    PrimaryStore    104

        Set Test Variable    ${Cust_Data_Expected_Dict}
        Set Test Variable    ${Cust_Data_Create_Dict}
        Set Test Variable    ${Cust_Preferences_Update_Dict}
        Set Test Variable    ${Cust_PPRMarketingOptIn_Updated}

    END

    IF  '${Scenario}' == 'Salesforce_Contact_Creation'

        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_General_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber_Ecomm} =  Generate Random String  length=9  chars=[NUMBERS]

        &{Cust_Data_Ecomm_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      False
                             ...    CompanyName     ${Cust_Last_Name} household
                             ...    PhoneNumber     9${Cust_PhoneNumber_Ecomm}

        Set Test Variable    ${Cust_Data_Ecomm_Create_Dict}

        &{Cust_Create_Salesforce_Dict} =  Create Dictionary
                             ...    firstName               ${Cust_First_Name}
                             ...    lastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}
                             ...    Phone                   9${Cust_PhoneNumber_Ecomm}
                             ...    Customer_Type__c        Homeowner

        Set Test Variable    ${Cust_Create_Salesforce_Dict}

        &{Cust_Preferences_Ecomm_Dict} =  Create Dictionary
                             ...    EmailOptIn               ${Cust_Marketing_Opt_In}
                             ...    CustomerType             Homeowner

        Set Test Variable    ${Cust_Preferences_Ecomm_Dict}


        &{Customer_Preferences_Salesforce_Dict} =  Create Dictionary
                                        ...     General_Marketing_Opt_In__c          ${Cust_Marketing_Opt_In}

        Set Test Variable    ${Customer_Preferences_Salesforce_Dict}

    END

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	10 seconds
    set global variable  ${Implicit_Wait_Time}


Cleanup Resources
    close all browsers