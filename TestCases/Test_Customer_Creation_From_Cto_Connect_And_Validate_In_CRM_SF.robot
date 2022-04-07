*** Settings ***

Documentation    Verify Customer Registered From Cto Connect Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../Resources/Ecomm/EcommLibrary.robot
Resource              ../Resources/CRM/CRMAPILibrary.robot
Resource              ../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot

Suite Setup           Open Cto Connect App
Suite Teardown        Close All Browsers

*** Variables ***

${DEV_Salesforce_URL}                          https://flooranddecor--devint.my.salesforce.com/
${BROWSER}                                     Chrome
${ECOMM_URL}                                   https://staging-web-flooranddecor.demandware.net/
${SF_USERNAME}                                 suman.juvvadi@flooranddecor.com
${SF_PASSWORD}                                 Juvvadi@1


*** Test Cases ***
Verify Customer Registration As Homeowner In Cto Connect
    [Documentation]  Register a new customer as homeowner and verify the details in CRM and Salesforce Through API's
    [Tags]    test_homeowner

    Initialize Test Data Homeowner
    Register A Customer On Cto Connect As  Homeowner


*** Keywords ***

Initialize Test Data Homeowner

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_CtoConnect} =  Catenate	SEPARATOR=	testCtoHOFN
    ${Cust_Last_Name_CtoConnect} =  Catenate	SEPARATOR=  testCtoHOLN
    ${Cust_Email_Id_CtoConnect} =  Catenate	    SEPARATOR=@  testctohots${timestamp}  test.com
    ${Cust_CustType_CtoConnect} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_CtoConnect} =  convert to boolean  False
    ${Cust_Name_CtoConnect} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_CtoConnect}  ${Cust_Last_Name_CtoConnect}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_CtoConnect}  Household
    ${Cust_Password_CtoConnect} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_CtoConnect} =  convert to boolean  False
    ${Cust_PhoneNumber_CtoConnect} =  Generate Random String    length=10  chars=[NUMBERS]

    set suite variable  ${Cust_First_Name_CtoConnect}
    set suite variable  ${Cust_Last_Name_CtoConnect}
    set suite variable  ${Cust_Email_Id_CtoConnect}
    set suite variable  ${Cust_Password_CtoConnect}
    set suite variable  ${Cust_Is_Pro_CtoConnect}
    set suite variable  ${Cust_CustType_CtoConnect}
    set suite variable  ${Cust_Marketing_Opt_In_CtoConnect}
    set suite variable  ${Cust_Name_CtoConnect}
    set suite variable  ${Cust_CompanyName}
    
    

Initialize Test Data Pro
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_CtoConnect} =  Catenate	SEPARATOR=	testProFN
    ${Cust_Last_Name_CtoConnect} =  Catenate	SEPARATOR=  testProLN
    ${Cust_Email_Id_CtoConnect} =  Catenate	    SEPARATOR=@  testprots${timestamp}  test.com
    ${Cust_CustType_CtoConnect} =  Catenate	    SEPARATOR=  Pro
    ${Cust_Is_Pro_CtoConnect} =  convert to boolean  True
    ${Cust_Name_CtoConnect} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_CtoConnect}  ${Cust_Last_Name_CtoConnect}
    ${Cust_Password_CtoConnect} =  Catenate	    SEPARATOR=  TestAutomation123!
    ${Cust_Marketing_Opt_In_CtoConnect} =  convert to boolean  True
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_CtoConnect}  Household
    

Open Cto Connect App
    
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	20 seconds
    set suite variable  ${Implicit_Wait_Time}
    
    Open The Ecomm App On The Chrome Browser
    Click Accept Cookies On The Ecomm Site
    Verify Cto Connect App Is Dispalyed
    

Cleanup Resources
    close all browsers
    
Verify Cto Connect App Is Dispalyed
    Wait Until Page Contains Element   id:signup_firstname   error=cto connect app not displayed
    
Register A Customer On Cto Connect As
    [Arguments]  ${Cust_Type}
    Input Text    id:signup_firstname   ${Cust_First_Name_CtoConnect}
    Input Text    id:signup_lastname    ${Cust_Last_Name_CtoConnect}
    Input Text    id:signup_email    ${Cust_Email_Id_CtoConnect}
    
    Wait Until Element Is Enabled  id:signup_homeowner  10 seconds
    ${HoRadio_Button}    Get WebElement    id:signup_homeowner
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${HoRadio_Button}
    #Run Keyword If  '${Cust_CustType_CtoConnect}' == 'Homeowner'
    #                ...  Click Element  id:signup_homeowner

    Run Keyword If  '${Cust_CustType_CtoConnect}' == 'Pro'
                    ...  Click Element  id:signup_pro
    
    Run Keyword If  ${Cust_Marketing_Opt_In_CtoConnect} == False
                    ...  Unselect Checkbox    id:signup_optin
    
    Run Keyword If  ${Cust_Marketing_Opt_In_CtoConnect} == True
                    ...  Select Checkbox    id:signup_optin
    
    Click Button    xpath:/html/body/div[12]/div/div/div/div[1]/div[2]/div/form/div[5]/button
    
    Wait Until Page Contains Element   id:create_phone
    
    Input Text    id:create_phone    ${Cust_PhoneNumber_CtoConnect}
    
    Input Password    id:create_password    ${Cust_Password_CtoConnect}    
    Input Password    id:create_confirmPassword    ${Cust_Password_CtoConnect}    

    Click Button    xpath:/html/body/div[12]/div/div/div/div[2]/div[2]/div[2]/form/div[4]/button[2]    