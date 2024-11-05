*** Settings ***

Documentation    Verify Customer Created Through Third Party Pickup Is Validated In CRM And SF

Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../../Resources/CRM/CRMAPILibrary.robot
Resource    ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/Salesforce/SalesforceLibrary.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***

${TPP_URL}                                    https://flooranddecor--devint.sandbox.my.salesforce.com/services/apexrest/v1/thirdPartyPickup
#${BROWSER}                                    Chrome
#${ECOMM_URL}                                  https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account

*** Test Cases ***

Verify Customer Creation Through Third Party PickUp
    [Documentation]  Verify A Customer Is Created Through Third Party Pickup API And Validated In CRM And SF
    [Tags]  Regression_Customer_Creation  Smoke_Suite  Regression_Update  CRM_Regression

    Initialize Post Data For Third Party Pickup
    ${SF_Authorization_Header} =    Get The Salesforce Authorization Token
    ${Post_Response_TPP} =  Send A Post Request For Third Party Pickup  ${TPP_URL}  ${SF_Authorization_Header}  ${Post_Request_Body_TPP}
    Sleep    15s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Post_Request_Body_TPP['email']}
    Validate The Contact Created Through Third Party Pickup In CRM   ${Post_Request_Body_TPP}
    Validate The Contact Created Through Third Party Pickup In SF   ${Customer_Number_CRM}  ${Post_Request_Body_TPP}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_CRM}
    #Delete The Customer From Salesforce Through API  ${Customer_Number_CRM}

Verify Customer Registration From Contact Us Form In Ecomm
    [Documentation]  Automate Customer registration flow through contact us form on website
    [Tags]  Contact_Us
    Initialize Test Data  Contact_Us_Form
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Contact Us Form   ${Cust_Data_ContactForm_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_ContactForm_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Created From Contact Form Data In CRM  ${Cust_Data_Expected_Dict}
    Validate The Customer Created From Contact Form Data In SF   ${Customer_Number}  ${Cust_Data_Expected_Dict}

Verify Automate Invite to pay flag in SF
    [Documentation]  Create a contact in Salesforce and validate contact exists in CRM. Validate eligibletopay flag is false in CRM.
    ...  Now Update Invite2Pay Eligible to true in SF then validate the flag is set as True in SF
    [Tags]  Invite_Pay  Regression_Update  CRM_Regression
    Initialize Test Data  Salesforce_Contact_Creation
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False
    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_Update_Body_SF}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    Validate The Invite To Pay Flag In CRM Matches With The Value  True
    Validate The Invite To Pay Flag In SF Matches With The Value  ${Customer_Number}  True

Validate Automate C2P Enrollment In SF When Fraud Flag Is False
    [Documentation]  Automate C2P Enrollment in SF when Fraud flag is false
<<<<<<< HEAD
    [Tags]  C2P  Regression_Update
=======
    [Tags]  C2P  Regression_Update  CRM_Regression
>>>>>>> 0c9a3b0923b7645dbede789a822b23b0164c27b1
    Initialize Test Data  Salesforce_Contact_Creation
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False

    Login TO Salesforce  qaautomation@flooranddecor.com.devint   y<L-m5[\\08]:123123
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Validate The Confirm To Pay Flag In SF Matches With The Value  ${Customer_Number}  True
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Validate The Invite To Pay Flag In CRM Matches With The Value  True

    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_FraudFlag_True_Update_Body_SF}
    Sleep    15 s
    Validate The Confirm To Pay Flag In SF Matches With The Value  ${Customer_Number}  False
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False

Validate Automate C2P Enrollment In SF When Fraud Flag Is True
    [Documentation]  Automate C2P Enrollment in SF when Fraud flag is True
<<<<<<< HEAD
    [Tags]  C2PF  Regression_Update
=======
    [Tags]  C2PF  Regression_Update  CRM_Regression
>>>>>>> 0c9a3b0923b7645dbede789a822b23b0164c27b1
    Initialize Test Data  Salesforce_Contact_Creation
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict_FraudFlag_True}
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict_FraudFlag_True['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response

    Validate The Customer Creation Data In ES CRM  ${Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False

    Login TO Salesforce  qaautomation@flooranddecor.com.devint   y<L-m5[\\08]:123123
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Validate Error Message For C2P Enrollemnt In SF For The Contact With Fraud Flag Set To True

    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_FraudFlag_False_Update_Body_SF}
    Sleep    15 s

    Enroll C2P In SF Through C2P Link on Contact
    Validate The Confirm To Pay Flag In SF Matches With The Value  ${Customer_Number}  True
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Validate The Invite To Pay Flag In CRM Matches With The Value  True






*** Keywords ***

Initialize Test Data
    [Arguments]  ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime

    IF  '${Scenario}' == 'Contact_Us_Form'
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
    END

    IF  '${Scenario}' == 'Salesforce_Contact_Creation'

        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_General_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String  length=9  chars=[NUMBERS]

        &{Cust_Create_Salesforce_Dict} =  Create Dictionary
                             ...    firstName               ${Cust_First_Name}
                             ...    lastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}
                             ...    Phone                   9${Cust_PhoneNumber}
                             ...    Customer_Type__c        Homeowner

        Set Test Variable    ${Cust_Create_Salesforce_Dict}

        &{Cust_CRM_Expected_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}
                             ...    PhoneNumber             9${Cust_PhoneNumber}
                             ...    CustomerType            Homeowner

        Set Test Variable    ${Cust_CRM_Expected_Dict}

         &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name}
                             ...    LastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}

         Set Test Variable    ${Cust_SF_Dict}

        ${Cust_InviteToPayFlag_Updated} =  Convert To Boolean    True

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Invite2Pay_Eligible__c      ${Cust_InviteToPayFlag_Updated}
        
        Set Test Variable    ${Cust_Update_Body_SF}

        ${Cust_FraudFlag_True} =  Convert To Boolean    True

        &{Cust_FraudFlag_True_Update_Body_SF} =  Create Dictionary
                                  ...  Fraud__c      ${Cust_FraudFlag_True}

        Set Test Variable    ${Cust_FraudFlag_True_Update_Body_SF}

        &{Cust_Create_Salesforce_Dict_FraudFlag_True} =  Create Dictionary
                             ...    firstName               ${Cust_First_Name}
                             ...    lastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}
                             ...    Phone                   9${Cust_PhoneNumber}
                             ...    Customer_Type__c        Homeowner
                             ...    Fraud__c                ${Cust_FraudFlag_True}

        Set Test Variable    ${Cust_Create_Salesforce_Dict_FraudFlag_True}

        ${Cust_FraudFlag_False} =  Convert To Boolean    False
        &{Cust_FraudFlag_False_Update_Body_SF} =  Create Dictionary
                                  ...  Fraud__c      ${Cust_FraudFlag_False}

        Set Test Variable    ${Cust_FraudFlag_False_Update_Body_SF}


    END

Initialize Post Data For Third Party Pickup

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
    ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
    ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
    ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Marketing_Opt_In} =  convert to boolean  False
    ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Origin_System} =  Set Variable  TPP API

    &{Post_Request_Body_TPP} =  Create Dictionary
                                ...     firstName=${Cust_First_Name}
                                ...     lastName=${Cust_Last_Name}
                                ...     phoneNumber=${Cust_PhoneNumber}
                                ...     email=${Cust_Email_Id}

    Set Test Variable    ${Post_Request_Body_TPP}
    Set Test Variable    ${Cust_CustType}
    Set Test Variable    ${Cust_Marketing_Opt_In}
    Set Test Variable    ${Cust_Origin_System}

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}