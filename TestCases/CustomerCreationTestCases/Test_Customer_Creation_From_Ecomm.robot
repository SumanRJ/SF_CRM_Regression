*** Settings ***

Documentation    Verify Customer Registered From Ecomm Is Validated In Both CRM and Salesforce
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceLibrary.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

${DEV_Salesforce_URL}                          https://flooranddecor--devint.my.salesforce.com/
${BROWSER}                                     Chrome
${ECOMM_URL}                                   https://staging-web-flooranddecor.demandware.net/
${SF_USERNAME}                                 suman.juvvadi@flooranddecor.com
${URL}                                         https://www.google.com
${CHROMEDRIVER_PATH}                           /usr/local/bin/chromedriver



*** Test Cases ***
Verify Customer Registration As Homeowner In Ecomm
    [Documentation]  Register a new customer as homeowner and verify the details in CRM and Salesforce
    [Tags]    test_homeowner

    Initialize Test Data  Homeowner
    Open The Staging Ecomm
    Register A Customer As  Homeowner
    Get The Customer Number From Account Overview Page
    Logout From Ecomm
    Make A Get Request To The ES CRM API To Get The Customer Contact Details Created In Ecomm
    Verify The Customer Contact Details From CRM Matches With Values Created In Ecomm
    Login TO Salesforce
    Verify Customer Details In SalesForce
    Logout From Salesforce

Verify Customer Registration As Pro In Ecomm
    [Documentation]  Register a new customer as Pro and verify the details in CRM and Salesforce
    [Tags]    test_pro

    Initialize Test Data  Pro
    Open The Staging Ecomm
    Register A Customer As  "Pro"
    Get The Customer Number From Account Overview Page
    Logout From Ecomm
    Make A Get Request To The ES CRM API To Get The Customer Contact Details Created In Ecomm
    Verify The Customer Contact Details From CRM Matches With Values Created In Ecomm
    Login TO Salesforce
    Verify Customer Details In SalesForce
    Logout From Salesforce


*** Keywords ***

Open Website
    ${chrome_options}=  Evaluate  sys.modules['selenium.webdriver'].ChromeOptions()  sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --headless
    Open Browser    ${URl}    chrome    options=${chrome_options}      executable_path=${CHROMEDRIVER_PATH}


Initialize Test Data
    [Arguments]  ${Customer_Type}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Customer_Type}' == 'Homeowner'
        ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testHOFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testHOLN
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
    END

    IF  '${Customer_Type}' == 'Pro'
        ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testProFN
        ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testProLN
        ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
        ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Pro
        ${Cust_Is_Pro_Ecomm} =  convert to boolean  True
    END

    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_Password_Ecomm} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True

    set suite variable  ${Cust_First_Name_Ecomm}
    set suite variable  ${Cust_Last_Name_Ecomm}
    set suite variable  ${Cust_Email_Id_Ecomm}
    set suite variable  ${Cust_Password_Ecomm}
    set suite variable  ${Cust_Is_Pro_Ecomm}
    set suite variable  ${Cust_CustType_Ecomm}
    set suite variable  ${Cust_Marketing_Opt_In_Ecomm}
    set suite variable  ${Cust_Name_Ecomm}

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	10 seconds
    set global variable  ${Implicit_Wait_Time}

Initialize Suite Variables
    
    SET GLOBAL VARIABLE  ${DEV_Salesforce_URL}  https://flooranddecor--devint.my.salesforce.com/
    SET GLOBAL VARIABLE  ${BROWSER}             Chrome
    SET GLOBAL VARIABLE  ${ECOMM_URL}           https://staging-web-flooranddecor.demandware.net/
    SET GLOBAL VARIABLE  ${SF_USERNAME}         suman.juvvadi@flooranddecor.com


Cleanup Resources
    close all browsers
