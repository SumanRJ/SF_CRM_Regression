*** Settings ***

Documentation    Verify Customer Registered From Ecomm Through Design Scheduler Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../Resources/Ecomm/EcommLibrary.robot
Resource              ../Resources/Ecomm/DesignServicesLibrary.robot

Resource              ../Resources/CRM/CRMAPILibrary.robot
Resource              ../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***

${DEV_Salesforce_URL}                          https://flooranddecor--devint.my.salesforce.com/
${BROWSER}                                     Chrome
${ECOMM_URL}                                   https://staging-web-flooranddecor.demandware.net/
${SF_USERNAME}                                 suman.juvvadi@flooranddecor.com
${SF_PASSWORD}                                 Juvvadi@1


*** Test Cases ***
Verify Customer Registration As Homeowner In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as homeowner In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner

    Initialize Test Data Homeowner
    Open The Staging Ecomm
    Register A Customer In Ecomm On The Design Scheduler As  "Homeowner"
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's    ${Customer_Number_CRM}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration As Pro In Ecomm Through Design Scheduler
    [Documentation]  Register a new customer as Pro In Ecomm Through Design Scheduler and verify the details in CRM and Salesforce Through API's
    [Tags]    test_pro

    Initialize Test Data Pro
    Open The Staging Ecomm
    Register A Customer In Ecomm On The Design Scheduler As  "Pro"
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's    ${Customer_Number_CRM}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}
    
*** Keywords ***

Initialize Test Data Homeowner

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  Household
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable    ${EMPTY}
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable    None
    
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
    Set Suite Variable  ${Cust_PhoneNumber_Ecomm}           
    Set Suite Variable  ${Cust_Pro_SubType_HO_CRM_Expected}
    Set Suite Variable  ${Cust_Pro_SubType_HO_SF_Expected}
    

Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  True
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}    Flooring Services Company
    ${Cust_Pro_SubType} =  Catenate	    SEPARATOR=${SPACE}    General Contractor
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]

    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Designer Scheduler
    
    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable    ${Cust_Pro_SubType}
    
    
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
    Set Suite Variable  ${Cust_Pro_SubType}
    Set Suite Variable  ${Cust_PhoneNumber_Ecomm}           
    Set Suite Variable  ${Cust_Pro_SubType_Pro_SF_Expected}           


Initialize Suite Variables
    
    SET GLOBAL VARIABLE  ${DEV_Salesforce_URL}  https://flooranddecor--devint.my.salesforce.com/
    SET GLOBAL VARIABLE  ${BROWSER}             Chrome
    SET GLOBAL VARIABLE  ${ECOMM_URL}           https://staging-web-flooranddecor.demandware.net/
    SET GLOBAL VARIABLE  ${SF_USERNAME}         suman.juvvadi@flooranddecor.com
    SET GLOBAL VARIABLE  ${SF_PASSWORD}         Juvvadi@1
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}