*** Settings ***
Documentation  ALl The Tests Related To The Myproject Quote Creation And Updated Are Located Here

Library     SeleniumLibrary
Library     Collections
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/Salesforce/SalesforceQuoteAPI.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource    ../../Resources/IME/IMEAPI_Customer_Creation.robot
Resource    ../../Resources/IME/IMEAPI_Quote_Creation.robot
Resource    ../../Resources/Salesforce/SalesforceLibrary.robot


Suite Setup     Intialize Setup
#Suite Teardown  Close All Browsers

*** Variables ***


${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104
${SF_Username}                      qaautomation@flooranddecor.com.devint
${SF_Password}                      ***REMOVED_SF_PASSWORD***


*** Test Cases ***

Verify Automate Myproject Quote Update and validation
    [Documentation]  Automate Myproject Quote Update and validation
    [Tags]  Quote_Creation  Regression_Update  QAERP

    Initialize Test Data    MyProject_Quote_Create_Dict
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Quote For The Customer  Storage Buy
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 104 Dallas  FulfillmentDeliveryType=PICKUP_LATER
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    Update The Quote For The Customer  Storage Buy
    Sleep    18 s
    Add Another Product To The Existing Quote  Storage Buy  100268952
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Multi SKU Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 104 Dallas  FulfillmentDeliveryType=PICKUP_LATER
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The First Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Second Quote Line Item Details In SF  ${Quote_Details_Dict}
    #Validate The Quote Fulfillment Details In SF  ${Quote_Details_Dict}

Validate Automate Price Override On Quote For A Product In Myproject And Validate Override Price In SF
    [Documentation]  Automate  Price override on Quote for a product in myproject and validate override price in SF
    [Tags]  Quote_Price_Override   Regression_Update  QAERP
    Initialize Test Data    MyProject_Quote_Create_Dict
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Quote For The Customer  Storage Buy
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 104 Dallas  FulfillmentDeliveryType=PICKUP_LATER
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    ${SKU_NEW_Price} =  Override The Price For SKU On The Quote
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 104 Dallas  FulfillmentDeliveryType=PICKUP_LATER  SKUEachPriceNew=${SKU_NEW_Price}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Price Override Details In SF  ${Quote_Details_Dict}
    Log To Console    Done

Automate Quick Quote Creation From Myproject App And Validate Quote And Store Details In SF
    [Documentation]  Automate Quick quote creation from myproject app and validate quote and store details in SF
    [Tags]  ERP  CCERP-1183  TC-11009  QAERP
    Initialize Test Data    MyProject_Quote_Create_Dict
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${QuoteId} =  Create A Quick Quote From MyProject App
    Sleep    15 s
    Set To Dictionary    ${Quote_Data_Dict}  QuoteId=${QuoteId}
    Validate Quick Quote Details In SF  ${Quote_Data_Dict}

Automate MyProject Opportunity Conversion To Commercial Opportunity
    [Documentation]  Automate myproject opportunity conversion to commercial opportunity
    [Tags]  CCERP-1255  ERP  TC-11195
    Initialize Test Data    MyProject_Quote_Create_Dict
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Quote For The Customer  Storage Buy
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 104 Dallas  FulfillmentDeliveryType=PICKUP_LATER

    Login TO Salesforce  qaautomation@flooranddecor.com.devint   ***REMOVED_SF_PASSWORD***
    Search For The Contact In Salesforce   ${Cust_Data_Create_Dict}
    Update Commerical Sales Option On Project Opportunity Details From Salesforce UI And Validate Opportunity Details  ${Opportunity_Update_SF_UI_Dict}

    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}

Automate MyProject Quote Creation In SF And Validate Quote Line Details On Quote
    [Documentation]  Automate MyProject Quote creation in SF and validate Quote line details on Quote.
    [Tags]  CCERP-1182  ERP
    Initialize Test Data   Salesforce_UI_Quote_Creation
    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Create A Quote In Salesforce From UI   ${Cust_Quote_Create_Salesforce_UI_Dict}
    Add Multiple Line Items To The Quote From SF UI  ${Cust_Quote_LineItem1_Create_SF_UI_Dict}  ${Cust_Quote_LineItem2_Create_SF_UI_Dict}
    Verify The Quote Line Item Details From SF UI Page  ${Cust_Quote_LineItem1_Create_SF_UI_Dict}
    Verify The Quote Line Item Details From SF UI Page  ${Cust_Quote_LineItem2_Create_SF_UI_Dict}


*** Keywords ***

Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait  15 seconds
    set suite variable  ${Implicit_Wait_Time}

Initialize Test Data
    [Arguments]  ${Scenario}

    IF    '${Scenario}' == 'MyProject_Quote_Create_Dict'
            ${Authorization_Header_MyProject}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
            Set Test Variable    ${Authorization_Header_MyProject}

            ${CreatedBy_User}=       Create Dictionary
                                 ...   name        System Administrator
                                 ...   id          102
                                 ...   type        ASSOCIATE
                                 ...   system      MY_PROJECT

            Set Test Variable    ${CreatedBy_User}

            ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
            log  ${Timestamp}

            ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
            ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
            ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
            ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
            ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
            ${Cust_Marketing_Opt_In} =  convert to boolean  True
            ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]


            &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name}
                                 ...    LastName        ${Cust_Last_Name}
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                                 ...    PhoneNumber     214${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
                                 ...    Address1        11700 Luna Road
                                 ...    City            Dallas
                                 ...    State           TX
                                 ...    Zipcode         75234

            Set Test Variable    ${Cust_Data_Create_Dict}

            &{Quote_Data_Dict} =  Create Dictionary
                                 ...    StoreNumber       104
                                 ...    StoreName        104 - Dallas

            Set Test Variable    ${Quote_Data_Dict}

            &{Opportunity_Update_SF_UI_Dict} =  Create Dictionary
                                             ...   CommercialSalesAssistanceFlag    True
                                             ...   StageName                        Quoted
                                             ...   LeadSource                       Store Referral
            Set Test Variable    ${Opportunity_Update_SF_UI_Dict}
    END

    IF  '${Scenario}' == 'Salesforce_UI_Quote_Creation'
        ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime

        &{Cust_Quote_Create_Salesforce_UI_Dict} =  Create Dictionary
                             ...    QuoteName               mypquote_test${Timestamp}
                             ...    QuoteStore              104 - Dallas
                             ...    QuoteOrderStore         104
                             ...    QuoteRecordType         MyProject Quote

        Set Test Variable    ${Cust_Quote_Create_Salesforce_UI_Dict}

        &{Cust_Quote_LineItem1_Create_SF_UI_Dict} =  Create Dictionary
                             ...    SKUNumber               100655299
                             ...    SKUQuantity              10.00
                             ...    SKUSalesPrice         20.00
                             ...    SKUDescription         Meringue II Polished Ceramic Tile
        Set Test Variable    ${Cust_Quote_LineItem1_Create_SF_UI_Dict}

        &{Cust_Quote_LineItem2_Create_SF_UI_Dict} =  Create Dictionary
                             ...    SKUNumber               100705631
                             ...    SKUQuantity              10.00
                             ...    SKUSalesPrice         20.00
                             ...    SKUDescription         SAMP Meringue II Polished Ceramic Tile
        Set Test Variable    ${Cust_Quote_LineItem2_Create_SF_UI_Dict}
    END
