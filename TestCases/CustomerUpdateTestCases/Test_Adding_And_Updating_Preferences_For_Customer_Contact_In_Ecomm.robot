*** Settings ***
Documentation    Automate Adding and Updating preferences for a contact in ecomm and validate in CRM/SF

Library             SeleniumLibrary
Resource            ../../Resources/Ecomm/EcommLibrary.robot


Suite Setup           Initialize Suite Variables
#Suite Teardown        Cleanup Resources

*** Variables ***

${BROWSER}                                    Chrome
${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account


*** Test Cases ***

Verify Adding Marketing Preferences For A Homeowner Customer And Validating Preferences In CRM And SF
    [Documentation]  When Homeowner user can login to account and add marketing preferences through Robot framework and
    ...  validate preference object in CRM and SF.
    [Tags]  Preferences_Ho
    Initialize Test Data  Homeowner_OptIn
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    ${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    Add Marketing Preferences For The Contact In Ecomm    ${Cust_Data_Create_Dict}


Verify Adding Marketing Preferences And PPR Prferences For A Pro PPR Enrolled Customer And Validating Preferences In CRM And SF
    [Documentation]  When pro user can login to the account and add Marketing and PPR preferences for a Pro PPR enrolled
     ...  contact through Robot framework and validate preference object in CRM and SF.
    [Tags]  Preferences_Pro
    Initialize Test Data  Pro_Enroll_PPR
    Open The Staging Ecomm
    Register A Pro Customer And Enroll In PPR From Account Registration Page  ${Cust_Data_Create_Dict}
    ${Customer_Number} =    Get The Customer Number From Account Overview Page
    Add Marketing Preferences For The Contact In Ecomm    ${Cust_Data_Create_Dict}

Verify Updating Marketing Preferences For A Homeowner Customer And Validating Preferences In CRM And SF
    [Documentation]  When Homeowner user can login to account and update marketing preferences through Robot framework
    ...  and validate preference object in CRM and SF
    [Tags]  Preferences_Ho_Update

Verify Updating Marketing Preferences And PPR Prferences For A Pro PPR Enrolled Customer And Validating Preferences In CRM And SF
    [Documentation]  When pro user can login to the account and update Marketing and PPR preferences for a Pro PPR enrolled contact through Robot framework
     ...  and validate preference object in CRM and SF.
     [Tags]  Preferences_Pro_Update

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

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    Password        ${Cust_Password}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}

        Set Test Variable    ${Cust_Data_Create_Dict}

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
        ${Cust_State_Ecomm} =  Set Variable  Texas
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033
        ${Cust_General_Opt_In} =  convert to boolean  True

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_Ecomm}
                             ...    LastName        ${Cust_Last_Name_Ecomm}
                             ...    Email           ${Cust_Email_Id_Ecomm}
                             ...    CustomerType    ${Cust_CustType_Ecomm}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Ecomm}
                             ...    GeneralOptIn    ${Cust_General_Opt_In}
                             ...    PhoneNumber     972${Cust_PhoneNumber_Ecomm}
                             ...    Name            ${Cust_Name_Ecomm}
                             ...    ProPPROptIn     ${Cust_Pro_PPR_Opt_In_Ecomm}
                             ...    Password        ${Cust_Password_Ecomm}
                             ...    HomeStore       ${Cust_HomeStore_Zipcode_Ecomm}
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}
                             ...    OriginSystem    PPR Account Creation
                             ...    LastUpdatedSystem  Website - PPR Enrollment
                             ...    PPRMarketingOptIn  True
                             ...    PrimaryStore    104

        Set Test Variable    ${Cust_Data_Create_Dict}
    END

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	10 seconds
    set global variable  ${Implicit_Wait_Time}


Cleanup Resources
    close all browsers