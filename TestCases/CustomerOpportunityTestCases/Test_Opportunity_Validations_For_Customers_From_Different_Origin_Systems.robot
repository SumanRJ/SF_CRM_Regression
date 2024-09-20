*** Settings ***
Documentation    Verify All Customer Opportunity And Design Validation Scenarios Through Website Design Appointment

Resource             ../../Resources/MyProject/ProjectAPI.robot
Resource             ../../Resources/MyProject/ProjectAreasAPI.robot
Resource             ../../Resources/MyProject/ProjectRoomsAPI.robot
Resource             ../../Resources/MyProject/MyprojectQuoteAPI.robot
Resource             ../../Resources/MyProject/QuoteLineItemsAPI.robot
Resource             ../../Resources/MyProject/ProjectFulfillmentAPI.robot

Resource              ../../Resources/CRM/CRMAPILibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource              ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource             ../../Resources/IME/IMEAPI_Customer_Creation.robot
Resource            ../../Resources/IME/IMEAPI_Quote_Creation.robot
Resource            ../../Resources/MyProject/MyProjectCommonFunctions.robot

Suite Setup     Intialize Setup
Suite Teardown  Close All Browsers
Library    Collections

*** Variables ***

${ECOMM_URL}                https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${BROWSER}                  Edge
${Project_Create_API}               https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-project
${Project_CreateRoom_API}           https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-project-room
${Project_CreateArea_API}           https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-project-area
${Project_CreateQuote_API}          https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-project-quote
${Project_CreateFulfillment_API}    https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-quote-fulfillments
${Project_CreateLineItems_API}      https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-quote-line-items
${Project_Query_URL}                https://fdazapidev.azure-api.net/graphql-universal-project-service-qa/v1/query
${expected_projectname}             MyProject_Project_13
${expected_customernumber}          910007678
${Expected_status}                  PURCHASING
${expected_initiatingcustomer}      TestFn TestLn
${expected_store}                   104
${expected_role}                    HOMEOWNER
${expected_roomtype}                KITCHEN
${expected_areatype}                FLOOR
${expected_lengthFt}                ${15}
${expected_widthFt}                 ${15}
${expected_SKU1}                    100080639
${expected_rb_projectname}          MyProject_RB_Project_13
${Project_MultiRooms_API}           https://fdazapidev.azure-api.net/universal-project-service/v1/create-project-multi-rooms
#${My_Project_URL}           https://myproject-qa.app-dev.floordecor.com/login
${BROWSER}                  Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104 Dallas


*** Test Cases ***

TC1: Verify Opportunity And Design Appointment For A Customer With A Design Appointment
    [Documentation]  From website when a design appointment is created,
    ...  Validate data on Opportunity  is created when no opportunity exists and append the design appointment when already a project exists in SF.
    [Tags]  Opportunity_Design  Regression_Customer_Opportunity  Smoke_Suite  Regression_Update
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
    [Tags]  Opportunity_Catalog  Regression_Customer_Opportunity  Smoke_Suite
    Initialize Test Data  Customer_Data_HO
    Open The Staging Ecomm
    Set To Dictionary  ${Cust_Data_Create_Dict}  State=TX
    Register A Customer In Ecomm Through Catalog Request As Homeowner  ${Cust_Data_Create_Dict}
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response
    Validate Opportunity For The Customer Created From Catalog Request In Salesforce Through API  ${Customer_Number_HO}

TC3 : Verify Opportunity Validation On MyProject Quote
    [Documentation]  Create A Myproject Quote And Validate Opportunity On The Quote
    [Tags]  MyProject_Opportunity_Quote  Regression_Customer_Opportunity  Smoke_Suite  Regression_Update


    Initialize Test Data    MyProject_Quote_Opportunity
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response

    ${Post_Body_Project} =   Intialize Post Data For Project Creation  ${Customer_Number_HO}
    ${Project_Create_Response} =  Create A Project Through API  ${Project_Create_API}  ${Post_Body_Project}  ${Authorization_Header_MyProject}
    ${Project_Id} =  Get Project Id From The Response  ${Project_Create_Response}
    ${Post_Body_ProjectRoom} =   Intialize Post Data For Project Room Creation    ${Project_Id}    ${CreatedBy_User}  KITCHEN  Kitchen Room01
    ${Project_Room_Response} =    Create Project Room For The Project  ${Project_CreateRoom_API}  ${Post_Body_ProjectRoom}  ${Authorization_Header_MyProject}
    ${Project_RoomId} =  Get Project Room Id From The Response  ${Project_Room_Response}
    ${Post_Body_ProjectArea} =  Intialize Post Data For Project Area Creation  ${Project_RoomId}    ${CreatedBy_User}
    ${Project_Area_Response}=    Create Project Area For The Project  ${Project_CreateArea_API}  ${Post_Body_ProjectArea}  ${Authorization_Header_MyProject}
    ${Project_Area_Id} =    Get Project Area Id From The Response  ${Project_Area_Response}
    ${Project_Quote_Body} =  Intialize Post Data For Quote Creation  ${Project_Id}  ${Project_Area_Id}  ${CreatedBy_User}
    ${Project_Quote_Response} =  Create The Quote For The Project  ${Project_CreateQuote_API}  ${Project_Quote_Body}  ${Authorization_Header_MyProject}
    ${Project_QuoteId} =  Get Quote Id From The Response  ${Project_Quote_Response}
    Sleep    45 s
    Validate Opportunity For The Customer With MyProject Quote In Salesforce Through API  ${Customer_Number_HO}  ${Project_QuoteId}
    #Delete The Customer From CRM Through Through API  ${Customer_Number_HO}
    #Delete The Customer From Salesforce Through API  ${Customer_Number_HO}

TC4: Verify Opportunity For A Contact With A Sample Sale
    [Documentation]  Create a Sample sale through API  and validate project opportunity generated with stage as shopping.
    [Tags]  Opportunity_SampleSale  Regression_Customer_Opportunity  Smoke_Suite  Regression_Update
    Initialize Test Data  Customer_Data_HO
    Open The Staging Ecomm
    Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    ${Customer_Number_HO} =  Get The Customer Number Of The Customer From The Response

    Initialize Sample Sale Data  ${Customer_Number_HO}  90
    Get The Salesforce Authorization Token
    Post The Sale Data Through API  ${Post_Body_Sale_Data}
    Validate Opportunity For The Customer With Sample Sale In Salesforce Through API  ${Customer_Number_HO}

TC5: Verify Opportunity For A Contact With IME Quote

   [Documentation]  Create a IME Quote through API  and validate project opportunity generated with stage as purchasing.
   [Tags]  Opportunity_IME_Quote  Regression_Customer_Opportunity  Smoke_Suite  Regression_Update

    Initialize Post Data For Customer Creation To Send The Post Request For The IME API
    Make The Post Request To The IME API Endpoint For Customer Creation  ${IME_URL}  ${Post_Body_IME_API}
    ${Customer_Number_IME} =  Get The Customer Number From The IME Post Response
    ${Quote_Id}=  Create IME Quote with generic and specific SKU's using API  ${Customer_Number_IME}
    sleep  60s
    Validate Opportunity For The Customer With IME Quote In Salesforce Through API  ${Customer_Number_IME}  ${Quote_Id}
    ${Quote_Id}=  Create IME Quote with generic and specific SKU's using API  ${Customer_Number_IME}
    sleep  60s
    Validate Opportunity For The Customer With IME Quote In Salesforce Through API  ${Customer_Number_IME}  ${Quote_Id}

TC6 : Verify Opportunity Validation On MyProject Creation
    [Documentation]  Create A Project From Myproject Api And Validate Opportunity On The Project
    [Tags]  MyProject_Opportunity  Regression_Customer_Opportunity  Smoke_Suite  Regression_Update

    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Close The MyProject App
    ${Post_Body_Project} =   Intialize Post Data For Project Creation  ${Customer_Number_MyProject}
    ${Project_Create_Response} =  Create A Project Through API  ${Project_Create_API}  ${Post_Body_Project}  ${Authorization_Header_MyProject}
    ${Project_Id} =  Get Project Id From The Response  ${Project_Create_Response}
    ${Post_Body_ProjectRoom} =   Intialize Post Data For Project Room Creation    ${Project_Id}    ${CreatedBy_User}  KITCHEN  Kitchen Room01
    ${Project_Room_Response} =    Create Project Room For The Project  ${Project_CreateRoom_API}  ${Post_Body_ProjectRoom}  ${Authorization_Header_MyProject}
    ${Project_RoomId} =  Get Project Room Id From The Response  ${Project_Room_Response}
    ${Post_Body_ProjectArea} =  Intialize Post Data For Project Area Creation  ${Project_RoomId}    ${CreatedBy_User}
    ${Project_Area_Response}=    Create Project Area For The Project  ${Project_CreateArea_API}  ${Post_Body_ProjectArea}  ${Authorization_Header_MyProject}
    ${Project_Area_Id} =    Get Project Area Id From The Response  ${Project_Area_Response}
    Sleep  45 s
    Validate Opportunity For The Customer With MyProject In Salesforce Through API  ${Customer_Number_MyProject}  ${Project_Id}

TC7 : Verify Opportunity Validation On Sale Creation With Greater Than $100
    [Documentation]  Create a Regular sale with greater than $100 through API  and validate project opportunity updated with stage as installation.
    [Tags]  Opportunity_RegularSale_GreaterThanHundredDollors  Smoke_Suite  Regression_Update

    Initialize Test Data    MyProject_Quote_Opportunity
    #Open The Staging Ecomm
    #Register A Customer From Account Registration Page  ${Cust_Data_Create_Dict}
    #${Customer_Number_HO} =  Get The Customer Number From Account Overview Page
    #Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Create_Dict['Email']}
    #${Customer_Number_MyProject} =  Get The Customer Number Of The Customer From The Response

    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Close The MyProject App
    ${Post_Body_Project} =   Intialize Post Data For Project Creation  ${Customer_Number_MyProject}
    ${Project_Create_Response} =  Create A Project Through API  ${Project_Create_API}  ${Post_Body_Project}  ${Authorization_Header_MyProject}
    ${Project_Id} =  Get Project Id From The Response  ${Project_Create_Response}
    ${Post_Body_ProjectRoom} =   Intialize Post Data For Project Room Creation    ${Project_Id}    ${CreatedBy_User}  KITCHEN  Kitchen Room01
    ${Project_Room_Response} =    Create Project Room For The Project  ${Project_CreateRoom_API}  ${Post_Body_ProjectRoom}  ${Authorization_Header_MyProject}
    ${Project_RoomId} =  Get Project Room Id From The Response  ${Project_Room_Response}
    ${Post_Body_ProjectArea} =  Intialize Post Data For Project Area Creation  ${Project_RoomId}    ${CreatedBy_User}
    ${Project_Area_Response}=    Create Project Area For The Project  ${Project_CreateArea_API}  ${Post_Body_ProjectArea}  ${Authorization_Header_MyProject}
    ${Project_Area_Id} =    Get Project Area Id From The Response  ${Project_Area_Response}
    ${Project_Quote_Body} =  Intialize Post Data For Quote Creation  ${Project_Id}  ${Project_Area_Id}  ${CreatedBy_User}
    ${Project_Quote_Response} =  Create The Quote For The Project  ${Project_CreateQuote_API}  ${Project_Quote_Body}  ${Authorization_Header_MyProject}
    ${Project_QuoteId} =  Get Quote Id From The Response  ${Project_Quote_Response}
    Initialize Regular Sale Data  ${Customer_Number_MyProject}  125  ${Project_QuoteId}
    Get The Salesforce Authorization Token
    Post The Sale Data Through API  ${Post_Body_Sale_Data}
    Validate Opportunity For The Customer With Regular Sale Greater Than $100 In Salesforce Through API  ${Customer_Number_MyProject}

TC8 : Verify Opportunity Validation On Sale Creation With Less Than $100
    [Documentation]  Create a Regular sale with less than $100 through API  and validate project opportunity updated with stage as Purchasing.
    [Tags]  Opportunity_RegularSale_LessThanHundredDollors  Smoke_Suite  Regression_Update

    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Close The MyProject App
    ${Post_Body_Project} =   Intialize Post Data For Project Creation  ${Customer_Number_MyProject}
    ${Project_Create_Response} =  Create A Project Through API  ${Project_Create_API}  ${Post_Body_Project}  ${Authorization_Header_MyProject}
    ${Project_Id} =  Get Project Id From The Response  ${Project_Create_Response}
    ${Post_Body_ProjectRoom} =   Intialize Post Data For Project Room Creation    ${Project_Id}    ${CreatedBy_User}  KITCHEN  Kitchen Room01
    ${Project_Room_Response} =    Create Project Room For The Project  ${Project_CreateRoom_API}  ${Post_Body_ProjectRoom}  ${Authorization_Header_MyProject}
    ${Project_RoomId} =  Get Project Room Id From The Response  ${Project_Room_Response}
    ${Post_Body_ProjectArea} =  Intialize Post Data For Project Area Creation  ${Project_RoomId}    ${CreatedBy_User}
    ${Project_Area_Response}=    Create Project Area For The Project  ${Project_CreateArea_API}  ${Post_Body_ProjectArea}  ${Authorization_Header_MyProject}
    ${Project_Area_Id} =    Get Project Area Id From The Response  ${Project_Area_Response}
    ${Project_Quote_Body} =  Intialize Post Data For Quote Creation  ${Project_Id}  ${Project_Area_Id}  ${CreatedBy_User}
    ${Project_Quote_Response} =  Create The Quote For The Project  ${Project_CreateQuote_API}  ${Project_Quote_Body}  ${Authorization_Header_MyProject}
    ${Project_QuoteId} =  Get Quote Id From The Response  ${Project_Quote_Response}
    Initialize Regular Sale Data  ${Customer_Number_MyProject}  12  ${Project_QuoteId}
    Get The Salesforce Authorization Token
    Post The Sale Data Through API  ${Post_Body_Sale_Data}
    Validate Opportunity For The Customer With Regular Sale Less Than $100 In Salesforce Through API  ${Customer_Number_MyProject}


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
        ${Cust_PhoneNumber} =  Generate Random String    length=7  chars=[NUMBERS]

        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}



        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     214${Cust_PhoneNumber}
                             ...    Password        TestAutomation123!
                             ...    Name            ${Cust_Name}
                             ...    StoreName       106 - Kennesaw
                             ...    Address1        11900 Research Rd
                             ...    City            Dallas
                             ...    State           Texas
                             ...    Zipcode         75234


        Set Test Variable    ${Cust_Data_Create_Dict}

    END

    IF    '${Scenario}' == 'MyProject_Quote_Opportunity'
            ${Authorization_Header_MyProject}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
            Set Test Variable    ${Authorization_Header_MyProject}

            ${CreatedBy_User}=       Create Dictionary
                                 ...   name        System Administrator
                                 ...   id          102
                                 ...   type        ASSOCIATE
                                 ...   system      MY_PROJECT
            Set Test Variable    ${CreatedBy_User}

            ${Shipping_Address} =  Create Dictionary
                           ...  addressLine1	1319 Johnson Drive
                           ...  addressLine2	""
                           ...  city	        Celina
                           ...  email	        testhofnts812022412@test.com
                           ...  firstName	    testhofn
                           ...  lastName	    testholn
                           ...  phoneNumber	    9727893451
                           ...  state	        TX
                           ...  zipCode	        75009

            Set Test Variable    ${Shipping_Address}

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

            Set Test Variable    ${Cust_Data_Create_Dict}
    END


Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 15 seconds
    set suite variable  ${Implicit_Wait_Time}

Initialize Sample Sale Data
    [arguments]  ${expected_customer}  ${expected_amount}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${expected_transaction_id} =  Convert To Integer  ${Timestamp}
    Set Test Variable    ${expected_transaction_id}

    &{Post_Body_Sale_Data}=  Create Dictionary

        ...    customerNumber__c              ${expected_customer}
        ...    pickupCustomerNumber__c        null
        ...    transactionNumber__c           ${expected_transaction_id}
        ...    created__c                     2021-08-17
        ...    deliveredTotal__c              100.00
        ...    writtenTotal__c                ${expected_amount}
        ...    storeNum__c                    ${expected_store}
        ...    associateId__c                 102
        ...    associateName__c               System Administrator
        ...    transactionLines__c            [{"skuNumber" : "100112689","quantity" : 10,"eachPrice" : 0.85,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false},{"skuNumber" : "100584390","quantity" : 5,"eachPrice" : 5.0,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false}]
        ...    sample__c                      ${True}
        ...    contractor_number__c           0101010802

    set Test variable  ${Post_Body_Sale_Data}

Post The Sale Data Through API
    [Arguments]   ${Post_Body_Sale_Data}

    ${Post_Sale_Response}=   POST   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v41.0/sobjects/newsale__e  json=${Post_Body_Sale_Data}  headers=${SF_Authorization_Header}  expected_status=201
    log   ${Post_Sale_Response}
    ${Post_Sale_Response_Status}  Set variable   ${Post_Sale_Response.json()['success']}
    Should be True   ${Post_Sale_Response_Status}
    Sleep  1m

Initialize Regular Sale Data
    [arguments]  ${expected_customer}  ${expected_amount}  ${Quote_Id}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${expected_transaction_id} =  Convert To Integer  ${Timestamp}
    Set Test Variable    ${expected_transaction_id}

    &{Post_Body_Sale_Data}=  Create Dictionary

        ...    customerNumber__c              ${expected_customer}
        ...    pickupCustomerNumber__c        null
        ...    transactionNumber__c           ${expected_transaction_id}
        ...    created__c                     2021-08-17
        ...    deliveredTotal__c              100.00
        ...    writtenTotal__c                ${expected_amount}
        ...    storeNum__c                    ${expected_store}
        ...    associateId__c                 102
        ...    associateName__c               System Administrator
        ...    transactionLines__c            [{"skuNumber" : "100112689","quantity" : 10,"eachPrice" : 0.85,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false},{"skuNumber" : "100584390","quantity" : 5,"eachPrice" : 5.0,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false}]
        ...    sample__c                      ${False}
        ...    contractor_number__c           0101010802
        ...    moQuoteId__c                   ${Quote_Id}
    set Test variable  ${Post_Body_Sale_Data}

Post Regular Sale Data Through API
    [Arguments]   ${Post_Body_Sale_Data}

    ${Post_Sale_Response}=   POST   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v41.0/sobjects/newsale__e  json=${Post_Body_Sale_Data}  headers=${SF_Authorization_Header}  expected_status=201
    log   ${Post_Sale_Response}
    ${Post_Sale_Response_Status}  Set variable   ${Post_Sale_Response.json()['success']}
    Should be True   ${Post_Sale_Response_Status}

