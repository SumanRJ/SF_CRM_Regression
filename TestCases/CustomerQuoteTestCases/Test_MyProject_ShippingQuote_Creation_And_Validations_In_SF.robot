*** Settings ***
Documentation  This Suite Validates Different Types Of MyProject Quotes And Quote Data In SF

Resource             ../../Resources/MyProject/ProjectAPI.robot
Resource             ../../Resources/MyProject/ProjectAreasAPI.robot
Resource             ../../Resources/MyProject/ProjectRoomsAPI.robot
Resource             ../../Resources/MyProject/MyprojectQuoteAPI.robot
Resource             ../../Resources/MyProject/QuoteLineItemsAPI.robot
Resource             ../../Resources/MyProject/ProjectFulfillmentAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot

Test Setup           Initialize Test Setup

*** Variables ***

${Project_Create_API}               https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project
${Project_CreateRoom_API}           https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project-room
${Project_CreateArea_API}           https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project-area
${Project_CreateQuote_API}          https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project-quote
${Project_CreateFulfillment_API}    https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-quote-fulfillments
${Project_CreateLineItems_API}      https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-quote-line-items
${Project_Query_URL}                https://fdazapiqa.azure-api.net/graphql-universal-project-service-qa/v1/query
${expected_projectname}             MyProject_Project_13
${expected_customernumber}          910007678
${Expected_status}                  PURCHASING
${expected_initiatingcustomer}      testFN testLN
${expected_store}                   104
${expected_role}                    PRIMARY
${expected_roomtype}                KITCHEN
${expected_areatype}                FLOOR
${expected_lengthFt}                ${15}
${expected_widthFt}                 ${15}
${expected_SKU1}                    100080639

${expected_rb_projectname}          MyProject_RB_Project_13
${Project_MultiRooms_API}           https://fdazapiqa.azure-api.net/universal-project-service/v1/create-project-multi-rooms
#${ECOMM_URL}                        https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${BROWSER}                          Chrome
#${My_Project_URL}                   https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104
*** Test Cases ***

Verify MyProject Shipping Quote Creation
    [Documentation]  This Test Validates MyProject Shipping Quote Creation And The Quote Fulfillment Details In SF
    [Tags]    MyProject_Shipping_Quote  Regression_Customer_Quote  Regression_Update  QAERP

    Initialize Test Data    MyProject_Quote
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
    ${Post_Body_Fulfillment} =  Initialize Data For Shipping Fulfillment  ${Project_QuoteId}  ${Shipping_Address}  ${CreatedBy_User}
    ${Project_Fulfillments_Response} =  Create Fulfillments Request For The Project  ${Project_CreateFulfillment_API}  ${Post_Body_Fulfillment}  ${Authorization_Header_MyProject}
    #Fulfillment creation through API
    ${Project_Fulfillment_Id} =  Get Fulfillment Id From The Response  ${Project_Fulfillments_Response}
    ${Post_Body_Quote_LineItems} =  Initialize Post Data For Quote Line Items  ${Project_Area_Id}  ${Project_QuoteId}  ${Project_Fulfillment_Id}  ${CreatedBy_User}
    #Creating Quote line items for a quote through API
    ${Project_QuoteLineItems_Response} =  Create Quote Line Items Request For The Project  ${Project_CreateLineItems_API}  ${Post_Body_Quote_LineItems}  ${Authorization_Header_MyProject}
    ${Project_Quote_LineItemsId} =  Get Quote LineItemsId From The Response  ${Project_QuoteLineItems_Response}

    #Get Quote line id From The Response of API
    Sleep  30 s
    #Post query to get Quote details from SF
    ${Project_Validation_Response} =  Get The Project Details From SF By Passing The Post Query  ${Project_Query_URL}  ${Project_Id}  ${Authorization_Header_MyProject}
     Sleep  120 s
    Validate The Project Details In SF  ${Project_Validations_Dict}  ${Project_RoomId}  ${Project_Area_Id}
    Get The Quote Fulfillments Details From SF By Passing The Post Query  ${Project_Query_URL}  ${Project_QuoteId}  ${Authorization_Header_MyProject}
    Validate The Quote Fulfillment Details In SF  ${Post_Body_Fulfillment}  ${Project_Fulfillment_Id}  ${Post_Body_Quote_LineItems['lineItems']}


    #Validate MyprojectQuote response from SF with expected values
Verify MyProject Remote Buy Quote Creation
    [Documentation]  This Test Validates MyProject Remote Buy Quote Creation And The Quote Fulfillment Details In SF
    [Tags]    MyProject_Remote_Quote  Regression_Customer_Quote  Regression_Update  QAERP

    Initialize Test Data    MyProject_Quote
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Close The MyProject App
    ${Post_Body_Shipping_Project} =   Intialize Post Data For Remote Buy Project Creation  ${CreatedBy_User}  ${Customer_Number_MyProject}
    ${Project_Create_Response} =  Create A Project Through API  ${Project_Create_API}  ${Post_Body_Shipping_Project}  ${Authorization_Header_MyProject}
    ${Project_Id} =  Get Project Id From The Response  ${Project_Create_Response}
    ${Post_Body_ProjectRoom} =   Intialize Post Data For Project Room Creation    ${Project_Id}  ${CreatedBy_User}  LIVING_ROOM  Living1
    ${Project_Room_Response} =    Create Project Room For The Project  ${Project_CreateRoom_API}  ${Post_Body_ProjectRoom}  ${Authorization_Header_MyProject}
    ${Project_RoomId} =  Get Project Room Id From The Response  ${Project_Room_Response}
    ${Post_Body_ProjectArea} =  Intialize Post Data For Project Area Creation  ${Project_RoomId}    ${CreatedBy_User}
    ${Project_Area_Response}=    Create Project Area For The Project  ${Project_CreateArea_API}  ${Post_Body_ProjectArea}  ${Authorization_Header_MyProject}
    ${Project_Area_Id} =    Get Project Area Id From The Response  ${Project_Area_Response}
    ${Project_Quote_Body} =  Intialize Post Data For Quote Creation  ${Project_Id}  ${Project_Area_Id}  ${CreatedBy_User}
    ${Project_Quote_Response} =  Create The Quote For The Project  ${Project_CreateQuote_API}  ${Project_Quote_Body}  ${Authorization_Header_MyProject}
    ${Project_QuoteId} =  Get Quote Id From The Response  ${Project_Quote_Response}

    ${Post_Body_Fulfillment} =  Initialize Data For Remote Buy Fulfillment  ${Project_QuoteId}  ${CreatedBy_User}
    ${Project_Fulfillments_Response} =  Create Fulfillments Request For The Project  ${Project_CreateFulfillment_API}  ${Post_Body_Fulfillment}  ${Authorization_Header_MyProject}
    ${Project_Fulfillment_Id} =  Get Fulfillment Id From The Response  ${Project_Fulfillments_Response}
    ${Post_Body_Quote_LineItems} =  Initialize Post Data For Quote Line Items  ${Project_Area_Id}  ${Project_QuoteId}  ${Project_Fulfillment_Id}  ${CreatedBy_User}
    #Creating Quote line items for a quote through API
    ${Project_QuoteLineItems_Response} =  Create Quote Line Items Request For The Project  ${Project_CreateLineItems_API}  ${Post_Body_Quote_LineItems}  ${Authorization_Header_MyProject}
    ${Project_Quote_LineItemsId} =  Get Quote LineItemsId From The Response  ${Project_QuoteLineItems_Response}

    #Get Quote line id From The Response of API
    Sleep  30 s
    #Post query to get Quote details from SF
    ${Project_Validation_Response} =  Get The Project Details From SF By Passing The Post Query  ${Project_Query_URL}  ${Project_Id}  ${Authorization_Header_MyProject}
    Sleep  90 s
    Validate The Project Details In SF  ${Project_RB_Validations_Dict}  ${Project_RoomId}  ${Project_Area_Id}
    Get The Quote Fulfillments Details From SF By Passing The Post Query  ${Project_Query_URL}  ${Project_QuoteId}  ${Authorization_Header_MyProject}
    Validate The RB Quote Fulfillment Details In SF  ${Post_Body_Fulfillment}  ${Project_Fulfillment_Id}  ${Post_Body_Quote_LineItems['lineItems']}

*** Keywords ***

Initialize Test Setup
    ${Authorization_Header_MyProject}=  Create Dictionary  Ocp-Apim-Subscription-Key  e312ce7ee7f5444ebbab599ae3de150e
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

    ${Project_Validations_Dict} =   Create Dictionary
                                    ...  Expected_Project_Name     ${expected_projectname}
                                    ...  Expected_Project_Status   ${Expected_status}
                                    ...  Initiating_Customer       ${expected_initiatingcustomer}
                                    ...  Expected_Store            ${expected_store}
                                    ...  Customer_Role             ${expected_role}
                                    ...  Expected_RoomType         ${expected_roomtype}
                                    ...  Expected_AreaType         ${expected_areatype}
                                    ...  Expected_AreaLength       ${expected_lengthFt}
                                    ...  Expected_AreaWidth        ${expected_widthFt}
                                    ...  Expected_SKU1             ${expected_SKU1}

    Set Test Variable    ${Project_Validations_Dict}

    ${Project_RB_Validations_Dict} =   Create Dictionary
                                    ...  Expected_Project_Name     ${expected_rb_projectname}
                                    ...  Expected_Project_Status   ${Expected_status}
                                    ...  Initiating_Customer       ${expected_initiatingcustomer}
                                    ...  Expected_Store            104
                                    ...  Customer_Role             ${expected_role}
                                    ...  Expected_RoomType         LIVING_ROOM
                                    ...  Expected_AreaType         ${expected_areatype}
                                    ...  Expected_AreaLength       ${expected_lengthFt}
                                    ...  Expected_AreaWidth        ${expected_widthFt}
                                    ...  Expected_SKU1             ${expected_SKU1}

    Set Test Variable    ${Project_RB_Validations_Dict}

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF    '${Scenario}' == 'MyProject_Quote'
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
