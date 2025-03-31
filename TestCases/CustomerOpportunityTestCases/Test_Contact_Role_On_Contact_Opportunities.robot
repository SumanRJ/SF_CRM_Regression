*** Settings ***
Documentation    Verify Contact Role On Contact Opportunities From Various Origin Systems

Library    SeleniumLibrary
Library    Collections
Resource    ../../Resources/Ecomm/EcommLibrary.robot
Resource    ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/IME/IMEAPI_Customer_Creation.robot
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/MyProject/ProjectAPI.robot
Resource    ../../Resources/MyProject/MyprojectQuoteAPI.robot
Resource    ../../Resources/Ecomm/GuestCheckoutLibrary.robot


Suite Setup           Initialize Suite Variables
Suite Teardown        Close All Browsers

*** Variables ***
#${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104 Dallas
${Project_Create_API}                          https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project
${Project_CreateRoom_API}                      https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project-room
${Project_CreateArea_API}                      https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project-area
${Project_CreateQuote_API}                     https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-project-quote
${Project_CreateFulfillment_API}               https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-quote-fulfillments
${Project_CreateLineItems_API}                 https://fdazapiqa.azure-api.net/universal-project-service-qa/v1/create-quote-line-items
${Project_Query_URL}                           https://fdazapiqa.azure-api.net/graphql-universal-project-service-qa/v1/query
${Project_StakeholderCreate_API}               https://api-qa.flooranddecor.com/universal-project-service-qa/v1/upsert-project-stakeholder
${expected_projectname}                        MyProject_Project_18
${TPP_URL}                                     https://flooranddecor--qaerp.sandbox.my.salesforce.com/services/apexrest/v1/thirdPartyPickup


*** Test Cases ***
Verify Contact Role On Opportunity For A New Contact Created Through IME
    [Documentation]  Create a contact through IME Contact API, Validate on opportunity contact role is created and data
    ...  on contact role date (name, email, phone number, company name)is matching with contact data.
    ...  Also validate role is set as Primary and primary flag is set as true on contact role object and origin source as Salesforce
    [Tags]    Contact_Role_Opportunity_IME  Regression_Customer_Opportunity  Regression_Update  QAERP
    Initialize Post Data For Customer Creation To Send The Post Request For The IME API
    Make The Post Request To The IME API Endpoint For Customer Creation    ${Post_Body_IME_API}
    ${Customer_Number_IME} =  Get The Customer Number From The IME Post Response
    Sleep    10 s
    Validate The Contact Role On Opportunity For The IME Contact In SF  ${Post_Body_IME_API}

Verify Contact Role Is Created On Contact Opportunity For A Contact Created Through Third Party API
    [Documentation]  Validate contact role on contact opportunity when contact is created from Third party API
    [Tags]  Contact_Role_Opportunity_TPP  Regression_Update
    Initialize Test Data  Test_Web_Guest_Checkout_HO
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request  ${Cust_Data_Create_Dict}
    Register A Customer In Ecomm Website Through Guest Checkout Along With Third Party Pickup Details  ${Cust_Data_GuestCheckout_Dict}  ${Third_Party_Pickup_Dict}
    Sleep    45 seconds
    Validate Contact Role On The Opportunity For The Contact  ${Cust_Contact_Role_Expected_Dict}

Verify Contact Roles Are Created On Opportunity When A New Contact With Contratcor Info Is Created Through Website Design Appointment
    [Documentation]  Validate contact role on contact opportunity when contact is created from design appointment with contractor info
    [Tags]    Contact_Role_Opportunity_DA
    Initialize Test Data  Design_Appointment
    Open The Staging Ecomm
    Add A Contractor For The Customer Through Ecomm Design Services And Schedule Appointment  ${Cust_Data_Create_Dict}  ${Contractor_Data_Dict}
    Sleep    15 s
    Validate The Contact Role On Opportunity For The Design Appointment Contact In SF   ${Cust_Data_Expected_Dict_With_Contractor}
    Validate The Contact Role For Contractor On Opportunity For The Design Appointment Contact In SF  ${Contractor_Data_Dict}

Verify Contact Role Is Created On Opportunity When A New Contact Without Contratcor Info Is Created Through Website Design Appointment
    [Documentation]  Validate contact role on contact opportunity when contact is created from design appointment without contractor info
    [Tags]    Contact_Role_Opportunity_Contractor_DA
    Initialize Test Data  Design_Appointment
    Open The Staging Ecomm
    Add Customer Data And Schedule Appointment In Ecomm Design Appointment  ${Cust_Data_Create_Dict}
    Sleep    15 s
    Validate The Contact Role On Opportunity For The Design Appointment Contact In SF   ${Cust_Data_Expected_Dict_Without_Contractor}

Verify Contact Roles Are Created On HO Contact Opportunity When A when myproject quote is created with stakeholder info
    [Documentation]  Validate contact role on contact opportunity when myproject quote is updated with stakeholder info
    [Tags]  Contact_Role_Opportunity_MyProjectStakeholder  Regression_Update  QAERP
    Initialize Test Data    MyProject_Quote_Opportunity_HO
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
    Sleep    45 s
    Set To Dictionary   ${Stakeholder_Info_Dict}   projectId    ${Project_Id}
    Update Project With Stakeholder Info Through API  ${Project_StakeholderCreate_API}  ${Stakeholder_Info_Dict}  ${Authorization_Header_MyProject}
    Sleep    15 seconds
    Validate Contact Role On The Opportunity For The Contact  ${Cust_Contact_Role_Expected_Dict}
    Validate Contact Role On The Opportunity For The Contact  ${Stakeholder_Contact_Role_Expected_Dict}

Verify Contact Roles Are Created On Pro Contact Opportunity When A when myproject quote is created with stakeholder info
    [Documentation]  Validate contact role on contact opportunity when myproject quote is Created with stakeholder info
    [Tags]  Contact_Role_Opportunity_MyProjectStakeholder_Pro  Regression_Update  QAERP
    Initialize Test Data    MyProject_Quote_Opportunity_Pro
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
    Sleep    45 s
    Set To Dictionary   ${Stakeholder_Info_Dict}   projectId    ${Project_Id}
    Update Project With Stakeholder Info Through API  ${Project_StakeholderCreate_API}  ${Stakeholder_Info_Dict}  ${Authorization_Header_MyProject}
    Sleep    15 seconds
    Validate Contact Role On The Opportunity For The Contact  ${Cust_Contact_Role_Expected_Dict}
    Validate Contact Role On The Opportunity For The Contact  ${Stakeholder_Contact_Role_Expected_Dict}



*** Keywords ***

Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Design_Appointment'
        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name}  Household
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Contractor_Email} =  Catenate	    SEPARATOR=@  testcontractorts${Timestamp}  test.com
        ${Contractor_EmailOptIn} =  convert to boolean  False
        ${Contractor_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Contractor_FirstName} =  Catenate	    SEPARATOR=   Johnson
        ${Contractor_LastName} =  Catenate	    SEPARATOR=   Decors

        ${Contractor_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Contractor_FirstName}  ${Contractor_LastName}
        ${Contractor_CustomerType} =    Set Variable  Pro
        ${Contractor_CompanyName} =  Catenate	SEPARATOR=${SPACE}   ${Contractor_LastName}   no assigned company
        ${Contractor_OriginSystem} =  Set Variable   Pro/Homeowner Linking - Design Appointment

        &{Contractor_Data_Dict} =  Create Dictionary
                             ...    Email           ${Contractor_Email}
                             ...    CustomerType    ${Contractor_CustomerType}
                             ...    EmailOptIn      ${Contractor_EmailOptIn}
                             ...    PhoneNumber     ${Contractor_PhoneNumber}
                             ...    Name            ${Contractor_Name}
                             ...    CompanyName     ${Contractor_CompanyName}
                             ...    OriginSystem    ${Contractor_OriginSystem}
                             ...    PrimaryStore    106
                             ...    LeadFlag        True
                             ...    LeadSource      Pro/Homeowner Linking
                             ...    LeadStage       Gathered


        Set Test Variable    ${Contractor_Data_Dict}

        &{Cust_Data_Expected_Dict_Without_Contractor} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    Role            DIY
                             ...    IsPrimaryFlag   True

        Set Test Variable    ${Cust_Data_Expected_Dict_Without_Contractor}

        &{Cust_Data_Expected_Dict_With_Contractor} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CompanyName     ${Cust_CompanyName}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    Role            Purchaser
                             ...    IsPrimaryFlag   True

        Set Test Variable    ${Cust_Data_Expected_Dict_With_Contractor}
    END

    IF    '${Scenario}' == 'MyProject_Quote_Opportunity_HO'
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
                                 ...    CompanyName     Flooring Inc

            Set Test Variable    ${Cust_Data_Create_Dict}

            ${Permission_List} =  Create List  PICKUP
            ${Stakeholder_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]

            &{Stakeholder_Info_Dict}=    Create Dictionary
                                     ...    emailAddress             testshts${Timestamp}@test.com
                                     ...    firstName                testshfn
                                     ...    lastName                 testshln
                                     ...    permissions              ${Permission_List}
                                     ...    phoneNumber              ${Stakeholder_PhoneNumber}
                                     ...    role                     INSTALLER
                                     ...    lastUpdatedSystem        MyProject - Add Customer Page

            Set Test Variable    ${Stakeholder_Info_Dict}

            &{Cust_Contact_Role_Expected_Dict} =  Create Dictionary
                                                  ...    FirstName       ${Cust_First_Name}
                                                  ...    LastName        ${Cust_Last_Name}
                                                  ...    Email           ${Cust_Email_Id}
                                                  ...    CompanyName     Flooring Inc
                                                  ...    PhoneNumber     214${Cust_PhoneNumber}
                                                  ...    Role            Primary
                                                  ...    IsPrimaryFlag   True
                                                  ...    OriginSource    Salesforce
            Set Test Variable    ${Cust_Contact_Role_Expected_Dict}

            &{Stakeholder_Contact_Role_Expected_Dict} =  Create Dictionary
                                                  ...    FirstName       testshfn
                                                  ...    LastName        testshln
                                                  ...    Email           testshts${Timestamp}@test.com
                                                  ...    CompanyName     testshln household
                                                  ...    PhoneNumber     ${Stakeholder_PhoneNumber}
                                                  ...    Role            INSTALLER
                                                  ...    IsPrimaryFlag   False
                                                  ...    OriginSource    MyProject Quote
            Set Test Variable    ${Stakeholder_Contact_Role_Expected_Dict}
    END

    IF    '${Scenario}' == 'MyProject_Quote_Opportunity_Pro'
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

            ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
            log  ${Timestamp}

            ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
            ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
            ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
            ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
            ${Cust_CustType} =  Catenate	    SEPARATOR=  Pro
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
                                 ...    CompanyName     Flooring Inc
                                 ...    ProSubType      Property Manager

            Set Test Variable    ${Cust_Data_Create_Dict}

            ${Permission_List} =  Create List  PICKUP
            ${Stakeholder_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]

            &{Stakeholder_Info_Dict}=    Create Dictionary
                                     ...    emailAddress             testshts${Timestamp}@test.com
                                     ...    firstName                testshfn
                                     ...    lastName                 testshln
                                     ...    permissions              ${Permission_List}
                                     ...    phoneNumber              ${Stakeholder_PhoneNumber}
                                     ...    role                     INSTALLER
                                     ...    lastUpdatedSystem        MyProject - Add Customer Page
            Set Test Variable    ${Stakeholder_Info_Dict}

            &{Cust_Contact_Role_Expected_Dict} =  Create Dictionary
                                                  ...    FirstName       ${Cust_First_Name}
                                                  ...    LastName        ${Cust_Last_Name}
                                                  ...    Email           ${Cust_Email_Id}
                                                  ...    CompanyName     Flooring Inc
                                                  ...    PhoneNumber     214${Cust_PhoneNumber}
                                                  ...    Role            Primary
                                                  ...    IsPrimaryFlag   True
                                                  ...    OriginSource    Salesforce
            Set Test Variable    ${Cust_Contact_Role_Expected_Dict}

            &{Stakeholder_Contact_Role_Expected_Dict} =  Create Dictionary
                                                  ...    FirstName       testshfn
                                                  ...    LastName        testshln
                                                  ...    Email           testshts${Timestamp}@test.com
                                                  ...    CompanyName     testshln household
                                                  ...    PhoneNumber     ${Stakeholder_PhoneNumber}
                                                  ...    Role            INSTALLER
                                                  ...    IsPrimaryFlag   False
                                                  ...    OriginSource    MyProject Quote
            Set Test Variable    ${Stakeholder_Contact_Role_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_Web_Guest_Checkout_HO'

        ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_Marketing_Opt_In} =  convert to boolean  True
        ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name}  ${Cust_Last_Name}

        ${Cust_Address1} =    Set Variable  11900 Research Rd
        ${Cust_City} =  Set Variable  Frisco
        ${Cust_State} =  Set Variable  TX
        ${Cust_Zipcode} =  Set Variable  75033

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    Name            ${Cust_Name}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_GuestCheckout_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name}
                             ...    LastName        ${Cust_Last_Name}
                             ...    Email           ${Cust_Email_Id}
                             ...    CustomerType    ${Cust_CustType}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                             ...    PhoneNumber     ${Cust_PhoneNumber}
                             ...    Address1        ${Cust_Address1}
                             ...    City            ${Cust_City}
                             ...    State           ${Cust_State}
                             ...    Zipcode         ${Cust_Zipcode}
                             ...    Name            ${Cust_First_Name}

        Set Test Variable    ${Cust_Data_GuestCheckout_Dict}

        ${Cust_PhoneNumber_TPP} =  Generate Random String    length=10  chars=[NUMBERS]

        &{Third_Party_Pickup_Dict} =  Create Dictionary
                                ...     FirstName=tpp${Cust_First_Name}
                                ...     LastName=tpp${Cust_Last_Name}
                                ...     PhoneNumber=${Cust_PhoneNumber_TPP}
                                ...     Email=tpp${Cust_Email_Id}

        Set Test Variable    ${Third_Party_Pickup_Dict}

        &{Cust_Contact_Role_Expected_Dict} =  Create Dictionary
                                                  ...    FirstName       ${Cust_First_Name}
                                                  ...    LastName        ${Cust_Last_Name}
                                                  ...    Email           ${Cust_Email_Id}
                                                  ...    CompanyName     ${Cust_Last_Name} household
                                                  ...    PhoneNumber     ${Cust_PhoneNumber}
                                                  ...    Role            Primary
                                                  ...    IsPrimaryFlag   True
                                                  ...    OriginSource    Salesforce

        Set Test Variable    ${Cust_Contact_Role_Expected_Dict}
    END

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}