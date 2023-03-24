*** Settings ***
Documentation    Verify Contact Role On Contact Opportunities From Design Appointments

Library    SeleniumLibrary
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot


Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***
${BROWSER}                                     Chrome
${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account


*** Test Cases ***

Verify Contact Roles Are Created On Opportunity When A New Contact With Contratcor Info Is Created Through Website Design Appointment
    [Documentation]  Validate contact role on contact opportunity when contact is created from design appointment with contractor info
    [Tags]    Contact_Role_Opportunity_DA
    Initialize Test Data  Design_Appointment
    Open The Staging Ecomm
    Add A Contractor For The Customer Through Ecomm Design Services And Schedule Appointment  ${Cust_Data_Create_Dict}  ${Contractor_Data_Dict}
    Validate The Contact Role On Opportunity For The Design Appointment Contact In SF   ${Cust_Data_Expected_Dict_With_Contractor}
    Validate The Contact Role For Contractor On Opportunity For The Design Appointment Contact In SF  ${Contractor_Data_Dict}

Verify Contact Role Is Created On Opportunity When A New Contact Without Contratcor Info Is Created Through Website Design Appointment
    [Documentation]  Validate contact role on contact opportunity when contact is created from design appointment without contractor info
    [Tags]    Contact_Role_Opportunity_Contractor_DA
    Initialize Test Data  Design_Appointment
    Open The Staging Ecomm
    Add Customer Data And Schedule Appointment In Ecomm Design Appointment  ${Cust_Data_Create_Dict}
    Validate The Contact Role On Opportunity For The Design Appointment Contact In SF   ${Cust_Data_Expected_Dict_Without_Contractor}


*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Design_Appointment'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name}  Household
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}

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

        &{Cust_Data_Expected_Dict_Without_Contractor} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    Role            DIY
                             ...    IsPrimaryFlag   True

        Set Test Variable    ${Cust_Data_Expected_Dict_Without_Contractor}

        &{Cust_Data_Expected_Dict_With_Contractor} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    Role            Purchaser
                             ...    IsPrimaryFlag   True

        Set Test Variable    ${Cust_Data_Expected_Dict_With_Contractor}


    END

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}
