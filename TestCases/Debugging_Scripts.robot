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
#Suite Teardown  Close All Browsers

*** Variables ***

${ECOMM_URL}                https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${BROWSER}                  Chrome
#${ECOMM_URL}                https://staging-web-flooranddecor.demandware.net/
${Next_Month_Button}                    xpath=//button[@id='btnNext']

*** Test Cases ***

TC1: Verify Opportunity And Design Appointment For A Customer With A Design Appointment
    [Documentation]  From website when a design appointment is created,
    ...  Validate data on Opportunity  is created when no opportunity exists and append the design appointment when already a project exists in SF.
    [Tags]  Opportunity_Design
    Initialize Test Data  Customer_Data_HO
    Open The Staging Ecomm
    Navigate To Design Services Schedule Appointment Page
    Add Or Update The Customer Details In The Design Appointment Page  ${Cust_Data_Create_Dict}
    Click On Schedule By Designer
    Click On InStore
    Select The Designer For Design Appointment
    Select The Date And Time For Design Appointment
    #Select Available Date From Calendar1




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
                             ...    StoreName       104 - Dallas

        Set Test Variable    ${Cust_Data_Create_Dict}
    END


Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 15 seconds
    set suite variable  ${Implicit_Wait_Time}

Select Available Date From Calendar1
    ${Bln_Available_Date_Not_Found} =  Convert To Boolean    True
    ${Current_Day} =  Evaluate    '{dt.day}'.format(dt=datetime.datetime.now())    modules=datetime
    ${Current_Day_Int} =  Convert To Integer    ${Current_Day}
    IF    ${Current_Day_Int} == 31
        #Wait Until Element Is Enabled    ${Next_Month_Button}
        #Click Element    ${Next_Month_Button}
        #Scroll To Element    ${Next_Month_Button}
        #DesignServicesPage.Scroll To Element    //*[@id="calendarmonthcontrols"]/div[4]/span
        #Scroll Element Into View     //*[@id="calendaroverallcontrols"]/h3
        Sleep    3 s
        ${Next_Month}    Get WebElement    /html/body/div[7]/div[2]/div[2]/div[2]/div[3]/div/div[5]/div[1]/div[1]/div/div/div[3]/button
        #Mouse Down    ${Next_Month}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Next_Month}
        ${Next_Day_Int} =  Convert To Integer    1
    ELSE
        ${Next_Day_Int} =  Evaluate  ${Current_Day_Int} + 1
    END

