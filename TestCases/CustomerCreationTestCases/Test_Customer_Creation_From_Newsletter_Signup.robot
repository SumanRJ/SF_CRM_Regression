*** Settings ***

Documentation    Verify Customer Registered From Ecomm Through Newsletter Signup Is Validated In Both CRM and Salesforce Through API's
Library               RequestsLibrary
Library               SeleniumLibrary
#Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot

Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot

Suite Setup           Initialize Suite Variables
#Suite Teardown        Close All Browsers

*** Variables ***

${BROWSER}                                     Chrome
${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account


*** Test Cases ***
Verify Customer Registration As Homeowner In Ecomm Through Newsletter Signup
    [Documentation]  Register A New Customer As Homeowner In Ecomm Through Newsletter Signup And Verify The Details In CRM And Salesforce Through API's
    [Tags]    test_homeowner  Regression_Customer_Creation  Smoke_Suite  Regression_Update

    Initialize Test Data Homeowner
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Newsletter Signup As    "Homeowner"
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Newsletter Signup
    Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's    ${Customer_Number_CRM}
    Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration As Pro In Ecomm Through Newsletter Signup
    [Documentation]  Register A New Customer As Pro In Ecomm Through Newsletter Signup And Verify The Details In CRM And Salesforce Through API's
    [Tags]    test_pro  Regression_Customer_Creation  Smoke_Suite  Regression_Update

    Initialize Test Data Pro
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Newsletter Signup As    "Pro"
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Newsletter Signup
    Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's    ${Customer_Number_CRM}
    #Delete The Customer From Salesforce Through API    ${Customer_Number_CRM}
    #Delete The Customer From CRM Through Through API   ${Customer_Number_CRM}

Verify Customer Registration From Contact Us Form In Ecomm Through Newsletter Signup
    [Documentation]  Automate Customer registration flow through contact us form on website
    [Tags]  Contact_Us
    Initialize Test Data
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Contact Us Form   ${Cust_Data_ContactForm_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_ContactForm_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Created From Contact Form Data In CRM  ${Cust_Data_Expected_Dict}
    Validate The Customer Created From Contact Form Data In SF   ${Customer_Number}  ${Cust_Data_Expected_Dict}





*** Keywords ***

Initialize Test Data

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]

    &{Cust_Data_ContactForm_Dict} =  Create Dictionary
                             ...    FirstName       testfn
                             ...    LastName        testln
                             ...    Email           testfnts${Timestamp}@test.com
                             ...    Reason          General Information
                             ...    Subject         New Customer
                             ...    Comments         New Customer Comment
                             ...    PhoneNumber     ${Cust_PhoneNumber_Ecomm}

    &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName                 testfn
                             ...    LastName                  testln
                             ...    Email                     testfnts${Timestamp}@test.com
                             ...    OriginSystem              Website-Contact Us Form
                             ...    EmailOptIn                False
                             ...    LastSystemUpdated         Website-Contact Us Form
                             ...    PhoneNumber               ${Cust_PhoneNumber_Ecomm}

    Set Test Variable    ${Cust_Data_ContactForm_Dict}
    Set Test Variable    ${Cust_Data_Expected_Dict}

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
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Newsletter
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Newsletter
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable    None
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable    None

    set suite variable  ${Cust_First_Name_Ecomm}
    set suite variable  ${Cust_Last_Name_Ecomm}
    set suite variable  ${Cust_Email_Id_Ecomm}
    set suite variable  ${Cust_Is_Pro_Ecomm}
    set suite variable  ${Cust_CustType_Ecomm}
    set suite variable  ${Cust_Marketing_Opt_In_Ecomm}
    set suite variable  ${Cust_Name_Ecomm}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_OriginSystem_Ecomm}
    Set Suite Variable  ${Cust_LastSystemUpdated_Ecomm}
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
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  True
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  no assigned company
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   Website - Newsletter
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Newsletter
    ${Cust_Pro_SubType_Pro_CRM_Expected} =  Set Variable    None
    ${Cust_Pro_SubType_Pro_SF_Expected} =  Set Variable    None
    
    set suite variable  ${Cust_First_Name_Ecomm}
    set suite variable  ${Cust_Last_Name_Ecomm}
    set suite variable  ${Cust_Email_Id_Ecomm}
    set suite variable  ${Cust_Is_Pro_Ecomm}
    set suite variable  ${Cust_CustType_Ecomm}
    set suite variable  ${Cust_Marketing_Opt_In_Ecomm}
    set suite variable  ${Cust_Name_Ecomm}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_OriginSystem_Ecomm}
    Set Suite Variable  ${Cust_LastSystemUpdated_Ecomm}
    Set Suite Variable  ${Cust_Pro_SubType_Pro_CRM_Expected}
    Set Suite Variable  ${Cust_Pro_SubType_Pro_SF_Expected}

Initialize Suite Variables
    
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}
    