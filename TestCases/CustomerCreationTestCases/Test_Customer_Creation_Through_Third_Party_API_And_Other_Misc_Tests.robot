*** Settings ***

Documentation    Verify Customer Created Through Third Party Pickup Is Validated In CRM And SF

Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../../Resources/CRM/CRMAPILibrary.robot
Resource    ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/Salesforce/SalesforceLibrary.robot
Resource    ../../Resources/Salesforce/SalesforceQuoteAPI.robot
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/FD_Global_Environment_Variables.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers
Library    Collections

*** Variables ***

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
    [Tags]  Contact_Us  CRM_Regression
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
    [Tags]  Invite_Pay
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
    [Tags]  C2P  Regression_Update  CRM_Regression
    Initialize Test Data  Salesforce_Contact_Creation
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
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
    [Tags]  C2PF  Regression_Update  CRM_Regression

    Initialize Test Data  Salesforce_Contact_Creation
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict_FraudFlag_True}
    Sleep    30 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict_FraudFlag_True['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response

    Validate The Customer Creation Data In ES CRM  ${Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Validate Error Message For C2P Enrollemnt In SF For The Contact With Fraud Flag Set To True

    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_FraudFlag_False_Update_Body_SF}
    Sleep    15 s

    Enroll C2P In SF Through C2P Link on Contact
    Validate The Confirm To Pay Flag In SF Matches With The Value  ${Customer_Number}  True
    Make A Get Request To The ES CRM API To Get The Customer Contact Details  ${Customer_Number}
    Validate The Invite To Pay Flag In CRM Matches With The Value  True


Automate contact creation in SF and validate data in CRM
    [Documentation]  Automate contact creation in SF and validate data in CRM
    [Tags]  ERP  CCERP-924  TC-11060  QAERP
    Initialize Test Data   Salesforce_UI_Contact_Creation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Contact In Salesforce From UI   ${Cust_Create_Salesforce_UI_Dict}
    Sleep    18 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Create_Salesforce_UI_Dict['Email']}
    Verify The Customer Contact Details In CRM Matches With The Contact Details From SF UI    ${Cust_Create_Salesforce_UI_Dict}

Automate Assigned store update on contact object in SF and validate updated store data in CRM
    [Documentation]  Automate Assigned store update on contact object in SF and validate updated store data in CRM
    [Tags]  ERP  CCERP-925  TC-11063  QAERP
    Initialize Test Data   Salesforce_UI_Contact_PreferredStore_Update
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Contact In Salesforce From UI   ${Cust_Create_Salesforce_UI_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Create_Salesforce_UI_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Verify The Customer Contact Details In CRM Matches With The Contact Details From SF UI    ${Cust_Create_Salesforce_UI_Dict}
    Update The Customer Contact Details In SF  ${Customer_Number}  ${Cust_Update_Body_SF}
    Set To Dictionary    ${Cust_Create_Salesforce_UI_Dict}    PreferredStore=241 - Mckinney
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Create_Salesforce_UI_Dict['Email']}
    Verify The Customer Contact Details In CRM Matches With The Contact Details From SF UI    ${Cust_Create_Salesforce_UI_Dict}

Automate creation of Myproject Quote in SF and validate store details on Quote
    [Documentation]  Automate creation of Myproject Quote in SF and validate store details on Quote
    [Tags]  ERP  CCERP-929  Regression  TC-11010  QAERP
    Initialize Test Data   Salesforce_UI_Quote_Creation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Quote In Salesforce From UI   ${Cust_Quote_Create_Salesforce_UI_Dict}
    Sleep    15 s
    Validate Quote Creation And Quote Store Details In SF   ${Cust_Quote_Create_Salesforce_UI_Dict}

Automate Project Opportunity Creation In SF And Validate Store Details On Opportunity
    [Documentation]  Automate Project Opportunity creation in SF and validate store details on opportunity
    [Tags]  ERP  CCERP-596  TC-11007
    Initialize Test Data  SF_UI_Project_Opportunity_Creation
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Project Opportunity In Salesforce From UI   ${Cust_Project_Oppor_Creation_Salesforce_UI_Dict}
    Sleep    10 s
    Validate Project Opportunity Details Created From Salesforce UI  ${Customer_Number}   ${Cust_Project_Oppor_Creation_Salesforce_UI_Dict}

Automate Creation Of Commercial Opportunity In SF And Validate Store Details On Opportunity
    [Documentation]  Create Commercial Opportunity in SF and validate store details on opportunity
    [Tags]  ERP  CCERP-926  TC-11150  QAERP
    Initialize Test Data  SF_UI_Project_Opportunity_Creation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Outside Commercial Project Opportunity In Salesforce From UI   ${OutsideCommercial_Oppor_Creation_Salesforce_UI_Dict}
    Sleep    10 s
    Validate Outside Commercial Opportunity Details Created From Salesforce UI  ${OutsideCommercial_Oppor_Creation_Salesforce_UI_Dict}

Automate Company Creation In SF And Validation Of Store Details On Company
    [Documentation]  Automate Company Creation In SF And Validation Of Store Details On Company
    [Tags]  ERP  CCERP-1184  TC-11180  QAERP
    Initialize Test Data  SF_UI_Company_Creation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Company In Salesforce From UI   ${Company_Creation_Salesforce_UI_Dict}
    Sleep    10 s
    Validate Company Details Created From Salesforce UI  ${Company_Creation_Salesforce_UI_Dict}

Automate Abandoned Cart Creation In SF On Contact Object And validate Store Data On Cart Object
    [Documentation]  Automate Abandoned cart creation in SF on contact object and validate store data on cart object
    [Tags]  ERP  CCERP-1185  TC-11240  QAERP
    Initialize Test Data   Salesforce_UI_Contact_Creation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Contact In Salesforce From UI   ${Cust_Create_Salesforce_UI_Dict}
    Search For The Contact In Salesforce    ${Cust_Create_Salesforce_UI_Dict}
    Create A Abandoned Cart And Add A Line Item In SF  ${Abandoned_Cart_Dict}

Automate Creation Of Commercial Opportunity And Quote Manually In SF.
    [Documentation]  Automate creation of commercial opportunity and quote manually in SF.validate quote details in SF
    [Tags]  CCERP-1271  ERP
    Initialize Test Data  SF_UI_Project_Opportunity_Quote_Creation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Inside Commercial Project Opportunity In Salesforce From UI   ${InsideCommercial_Oppor_Creation_Salesforce_UI_Dict}
    Sleep    5 s
    Create A Quote From The Opportunity Page In Salesforce UI  ${Cust_Quote_Create_Salesforce_UI_Dict}
    Create A Quote Line Item From The Quote Page In Salesforce UI  ${Cust_Quote_LineItem_Create_SF_UI_Dict}
    Verify The Quote Line Item Details From SF UI Page  ${Cust_Quote_LineItem_Create_SF_UI_Dict}

Automate Updating Store Details In SF And Validate Updates In Ecomm
    [Documentation]  Automate Updating store details in SF and validate updates in Ecomm
    [Tags]  CCERP-2300  ERP
    Initialize Test Data  SF_Store_Update_Validation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Navigate To The Store Details Page In SF  ${Store_details_Dict['Store']}
    Update The Store Details In SF  ${Store_details_Dict}
    Sleep    18 s
    Validate The Store Details In Ecomm  ${Store_details_Dict}

Validate Different Trusted Systems For Contact With C2P Enrollment In SF
    [Documentation]  Automate C2P Enrollment in SF when Fraud flag is false
    [Tags]  C2P_Trusted  Regression_Update  CRM_Regression
    Initialize Test Data  Salesforce_Contact_Creation
    Create A Contact In Salesforce  ${Pro_Cust_Create_Salesforce_Dict}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Pro_Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Creation Data In ES CRM  ${Cust_CRM_Expected_Dict}
    Validate The Invite To Pay Flag In CRM Matches With The Value  False
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact


*** Keywords ***

Initialize Test Data
    [Arguments]  ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime

    IF  '${Scenario}' == 'SF_Store_Update_Validation'
        ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
        &{Store_details_Dict} =  Create Dictionary
                             ...    Store               107 - Almeda
                             ...    StoreNumber         107
                             ...    Address             test ${Timestamp} Dr
                             ...    CEM                 qa automation
                             ...    StoreHoursOpen      8
                             ...    StoreHoursClose     20
                             ...    PickupHoursOpen     8
                             ...    PickupHoursClose    20
                             ...    StoreTitle          title ${Timestamp}
                             ...    PhoneNumber         ${Cust_PhoneNumber}

        Set Test Variable    ${Store_details_Dict}
    END

    IF  '${Scenario}' == 'SF_UI_Company_Creation'

        &{Company_Creation_Salesforce_UI_Dict} =  Create Dictionary
                             ...    CompanyName               mycompany_test${Timestamp}
                             ...    CompanyStore              104 - Dallas
                             ...    CompanyRecordType         Business

        Set Test Variable    ${Company_Creation_Salesforce_UI_Dict}
    END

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

    IF  '${Scenario}' == 'SF_UI_Project_Opportunity_Creation'

        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]
        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       testsffn${Timestamp}
                             ...    LastName        testsfln
                             ...    Email           testsfln${Timestamp}@test.com
                             ...    Password        TestAutomation123!
                             ...    CustomerType    Homeowner
                             ...    EmailOptIn      True
                             ...    PhoneNumber     469${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Project_Oppor_Creation_Salesforce_UI_Dict} =  Create Dictionary
                             ...    OpportunityName         mypoppor_test${Timestamp}
                             ...    FirstName               ${Cust_Data_Create_Dict['FirstName']}
                             ...    OpportunityStore        104 - Dallas
                             ...    OpportunityRecordType   Project
                             ...    OpportunityStage        Shopping

        Set Test Variable    ${Cust_Project_Oppor_Creation_Salesforce_UI_Dict}

        &{OutsideCommercial_Oppor_Creation_Salesforce_UI_Dict} =  Create Dictionary
                             ...    OpportunityName         oppor_oc_test${Timestamp}
                             ...    CompanyName             Johnson Flooring Services
                             ...    OpportunityStore        104 - Dallas
                             ...    OpportunityRecordType   Outside Commercial
                             ...    OpportunityStage        Prospecting
                             ...    OpportunityLeadSource   Referral

        Set Test Variable    ${OutsideCommercial_Oppor_Creation_Salesforce_UI_Dict}
    END

    IF  '${Scenario}' == 'SF_UI_Project_Opportunity_Quote_Creation'

        &{InsideCommercial_Oppor_Creation_Salesforce_UI_Dict} =  Create Dictionary
                             ...    OpportunityName         oppor_ic_test${Timestamp}
                             ...    CompanyName             Johnson Flooring Services
                             ...    OpportunityStore        104 - Dallas
                             ...    OpportunityRecordType   Inside Commercial
                             ...    OpportunityStage        Prospecting
                             ...    OpportunityLeadSource   Referral
                             ...    JobType                 Custom Homes

        Set Test Variable    ${InsideCommercial_Oppor_Creation_Salesforce_UI_Dict}

        &{Cust_Quote_Create_Salesforce_UI_Dict} =  Create Dictionary
                             ...    QuoteName               oppor_ic_mypquote_${Timestamp}
                             ...    QuoteStore              104 - Dallas
                             ...    QuoteOrderStore         104
                             ...    QuoteRecordType         MyProject Quote

        Set Test Variable    ${Cust_Quote_Create_Salesforce_UI_Dict}
        
        &{Cust_Quote_LineItem_Create_SF_UI_Dict} =  Create Dictionary
                             ...    SKUNumber               100655299
                             ...    SKUQuantity              10.00
                             ...    SKUSalesPrice         20.00
                             ...    SKUDescription         Meringue II Polished Ceramic Tile
        Set Test Variable    ${Cust_Quote_LineItem_Create_SF_UI_Dict}
    END

    IF  '${Scenario}' == 'Salesforce_UI_Contact_Creation'

        &{Cust_Create_Salesforce_UI_Dict} =  Create Dictionary
                             ...    FirstName               testsfuifn
                             ...    LastName                testsfuiln
                             ...    Email                   testsfuifn${Timestamp}@test.com
                             ...    CustomerType            PRO
                             ...    CompanyName            Johnson Flooring Services
                             ...    PrimaryStore            104 - Dallas
                             ...    PreferredStore          241 - Mckinney
                             ...    ProSubType              Property Manager
                             ...    OriginSystem            Salesforce


        Set Test Variable    ${Cust_Create_Salesforce_UI_Dict}

        ${Abandoned_Cart_Dict} =  Create Dictionary
                                  ...  CartId        test_ac_${Timestamp}
                                  ...  StoreNumber   104
                                  ...  LineItemName  test_li_${Timestamp}
        Set Test Variable    ${Abandoned_Cart_Dict}
    END

    IF  '${Scenario}' == 'Salesforce_UI_Contact_PreferredStore_Update'

        &{Cust_Create_Salesforce_UI_Dict} =  Create Dictionary
                             ...    FirstName               testsfuifn
                             ...    LastName                testsfuiln
                             ...    Email                   testsfuifn${Timestamp}@test.com
                             ...    CustomerType            PRO
                             ...    CompanyName            Johnson Flooring Services
                             ...    PrimaryStore            104 - Dallas
                             ...    PreferredStore          104 - Dallas
                             ...    ProSubType              Property Manager
                             ...    OriginSystem            Salesforce


        Set Test Variable    ${Cust_Create_Salesforce_UI_Dict}

        &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Preferred_Store__c   a0029000001H7Hp

        Set Test Variable    ${Cust_Update_Body_SF}

    END

    IF  '${Scenario}' == 'Salesforce_UI_Quote_Creation'

        &{Cust_Quote_Create_Salesforce_UI_Dict} =  Create Dictionary
                             ...    QuoteName               mypquote_test${Timestamp}
                             ...    QuoteStore              104 - Dallas
                             ...    QuoteOrderStore         104
                             ...    QuoteRecordType         MyProject Quote

        Set Test Variable    ${Cust_Quote_Create_Salesforce_UI_Dict}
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

        &{Pro_Cust_Create_Salesforce_Dict} =  Create Dictionary
                             ...    firstName               ${Cust_First_Name}
                             ...    lastName                ${Cust_Last_Name}
                             ...    Email                   ${Cust_Email_Id}
                             ...    Phone                   9${Cust_PhoneNumber}
                             ...    Customer_Type__c        Pro
                             ...    Type_of_Pro__c          Property Manager

        Set Test Variable    ${Pro_Cust_Create_Salesforce_Dict}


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