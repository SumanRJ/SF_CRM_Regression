*** Settings ***
Documentation  ALl The Tests Related To The Myproject MOPO Flow Are Located Here
Library     SeleniumLibrary
Library    Collections
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/Salesforce/SalesforceQuoteAPI.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource    ../../Resources/IME/IMEAPI_Customer_Creation.robot
Resource    ../../Resources/IME/IMEAPI_Quote_Creation.robot


Suite Setup     Intialize Setup
#Suite Teardown  Close All Browsers

*** Variables ***

#${My_Project_URL}                   https://myproject-qa.app-dev.floordecor.com/login
${BROWSER}                          Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104
${ECOMM_URL}                        https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${IME_URL}                          https://fdazapidev.azure-api.net/ime-customer-feed-service/v1.0.0/customer/update


*** Test Cases ***

Verify MOPO Myproject SB quote Checkout flow
    [Documentation]  Create an Contact,project, and quote with Fulfillment as Pickup later from myproject app.
    ...  Checkout quote on website.Validate quote details and transaction details in SF .Validate quote details on checkout page.
    [Tags]  MyProject_MOPO_SB_Quote
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Quote For The Customer  Storage Buy
    #Create New Quote For The Customer
    #Create SB Fulfillment Type For The Quote
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 106 Kennesaw  FulfillmentDeliveryType=PICKUP_LATER
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Quote Fulfillment Details In SF  ${Quote_Details_Dict}
    Validate The Checkout Page In Ecomm  ${Website_Cart_URL}  ${Quote_Details_Dict}
    Place The Order From The Checkout Page  ${Cust_Data_Create_Dict}
    Sleep    90 s
    Validate Sale Transaction In SF For The Quote  ${Quote_Details_Dict}
    #Validate Opportunity For The Customer With Quote Created From MyProject App  ${Customer_Number_MyProject}


Verify MOPO Myproject TakeWith quote Checkout flow
    [Documentation]  Create an Contact,project, and quote with Fulfillment as TakeWith from myproject app.
    ...  Checkout quote on website.Validate quote details and transaction details in SF .Validate quote details on checkout page.
    [Tags]  MyProject_MOPO_TakeWith_Quote
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create New Quote For The Customer
    Create TakeWith Fulfillment Type For The Quote
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Take With
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Checkout Page In Ecomm  ${Website_Cart_URL}  ${Quote_Details_Dict}
    Place The Order From The Checkout Page  ${Cust_Data_Create_Dict}
    Sleep    60 s
    Validate Sale Transaction In SF For The Quote  ${Quote_Details_Dict}
    #Validate Opportunity For The Customer With Quote Created From MyProject App  ${Customer_Number_MyProject}

Verify MOPO Myproject Remote Buy quote Checkout flow
    [Documentation]  Create an Contact,project, and quote with Fulfillment as Remote Buy from myproject app.
    ...  Checkout quote on website.Validate quote details and transaction details in SF .Validate quote details on checkout page.
    [Tags]  RemoteBuy
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Quote For The Customer  Remote Buy
    #Create TakeWith Fulfillment Type For The Quote
    Sleep    36 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 130 Roswell   FulfillmentDeliveryType=PICKUP_LATER
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Quote Fulfillment Details In SF  ${Quote_Details_Dict}
    Validate The Checkout Page In Ecomm  ${Website_Cart_URL}  ${Quote_Details_Dict}
    Place The Order From The Checkout Page  ${Cust_Data_Create_Dict}
    Sleep    90 s
    Validate Sale Transaction In SF For The Quote  ${Quote_Details_Dict}


Verify MOPO Myproject SB Multi SKU Quote Checkout flow
    [Documentation]  Create an Contact,project, and Multi SKUquote with Fulfillment as Pickup later from myproject app.
    ...  Checkout quote on website.Validate quote details and transaction details in SF .Validate quote details on checkout page.
    [Tags]  MyProject_MOPO_MultiSB_Quote
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    #Create A New Quote For The Customer  Storage Buy
    Create A New Quote With Multi SKU For The Customer  Storage Buy  100512250  100268952
    Sleep    36 s
    ${Quote_Details_Dict} =  Get The Multi SKU Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Pickup at: 106 Kennesaw  FulfillmentDeliveryType=PICKUP_LATER
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The First Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Second Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Quote Fulfillment Details In SF  ${Quote_Details_Dict}
    Validate The Multi Sku Checkout Page In Ecomm  ${Website_Cart_URL}  ${Quote_Details_Dict}
    Place The Order From The Checkout Page  ${Cust_Data_Create_Dict}
    Sleep    90 s
    Validate Sale Transaction In SF For The Quote  ${Quote_Details_Dict}
    Validate The Second Sale Line Item Transaction In SF For The Quote  ${Quote_Details_Dict}

Verify MOPO Myproject Shipping Quote Checkout flow
    [Documentation]  Create an Contact, project ,and quote with Fulfillment as shipping from myproject app.
    ...  Checkout quote on website .Validate quote details and transaction details in SF.Validate quote details on checkout page.
    [Tags]  MyProject_MOPO_Shipping_Quote
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    #Create A New Quote For The Customer  Storage Buy
    Create A New Quote With A SKU And Fullfillment Type For The Customer  Shipping  100268952  ${Cust_Data_Create_Dict}
    Sleep    36 s
    ${Quote_Details_Dict} =  Get The Shipping Quote Details From MyProject APP
    Set To Dictionary  ${Quote_Details_Dict}   FulfillmentName=Shipping: 104 Dallas
    Validate The Shipping Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Shipping Quote Fulfillment Details In SF  ${Quote_Details_Dict}
    Validate The Shipping Quote Checkout Page In Ecomm  ${Website_Cart_URL}  ${Quote_Details_Dict}
    Set To Dictionary  ${Cust_Data_Create_Dict}   State=Texas
    Place The Shipping Order From The Checkout Page  ${Cust_Data_Create_Dict}
    Sleep    300 s
    Validate Sale Transaction In SF For The Quote  ${Quote_Details_Dict}

Verify MOPO IME Quote Checkout flow
    [Documentation]  Create an IME Contact,IME Quote,checkout quote on website.Validate quote details and transaction details in SF.
    ...  Validate quote details on checkout page.
    [Tags]  IME_MOPO_QUOTE
    Initialize Post Data For Customer Creation To Send The Post Request For The IME API
    Make The Post Request To The IME API Endpoint For Customer Creation  ${IME_URL}  ${Post_Body_IME_API}
    ${Customer_Number_IME} =  Get The Customer Number From The IME Post Response
    Sleep    30 s
    Create IME Quote With Specific SKU   ${Customer_Number_IME}


*** Keywords ***

Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait  15 seconds
    set suite variable  ${Implicit_Wait_Time}

Initialize Test Data
    [Arguments]  ${Scenario}

    IF    '${Scenario}' == 'MyProject_Quote_Opportunity'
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
    END
