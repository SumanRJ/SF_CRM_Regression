*** Settings ***
Documentation    Verify All Customer Opportunity And Design Validation Scenarios Through Website Design Appointment

Resource              ../Resources/CRM/CRMAPILibrary.robot
Resource              ../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../Resources/Ecomm/EcommLibrary.robot
Resource              ../Resources/Ecomm/DesignServicesLibrary.robot
Resource              ../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot
Resource              ../Resources/Salesforce/SalesforceOpportunityAPI.robot

Suite Setup     Intialize Setup
Suite Teardown  Close All Browsers

*** Variables ***

${ECOMM_URL}                https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${BROWSER}                  Chrome
#${ECOMM_URL}                https://staging-web-flooranddecor.demandware.net/
*** Test Cases ***

TC1: Verify Opportunity And Design Appointment For A Customer With A Design Appointment
    [Documentation]  From website when a design appointment is created,
    ...  Validate data on Opportunity  is created when no opportunity exists and append the design appointment when already a project exists in SF.
    [Tags]  Opportunity_Design
    Initialize Test Data  Customer_Data_HO
    Open The Staging Ecomm
    Add Customer Data And Schedule Appointment In Ecomm Design Appointment    ${Cust_Data_Create_Dict}
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Validate Opportunity For The Customer With Design Appointment In Salesforce Through API  ${Customer_Number_HO}
    Validate The Design Appointment Details In Salesforce Through API  ${Customer_Number_HO}

TC2: Verify Opportunity A For A Customer Created From A Catalog Request
    [Documentation]  From website when a catalog request is created,
                     ...  Validate data on Opportunity is created when no opportunity exists and validate the stage, contact id
    [Tags]  Opportunity_Catalog
    Initialize Test Data  Customer_Data_HO
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request As Homeowner  ${Cust_Data_Create_Dict}
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Validate Opportunity For The Customer Created From Catalog Request In Salesforce Through API  ${Customer_Number_HO}


*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Customer_Data_HO'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name}  Household
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}



        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    StoreName       106 - Kennesaw
                             ...    Address1        11900 Research Rd
                             ...    City            Dallas
                             ...    State           Texas
                             ...    Zipcode         75234


        Set Test Variable    ${Cust_Data_Create_Dict}
    END


Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 15 seconds
    set suite variable  ${Implicit_Wait_Time}