*** Settings ***
Documentation  ALl The Tests Related To The Myproject APP Are Located Here
Library    SeleniumLibrary
Library    Collections
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot


Suite Setup     Intialize Setup
Suite Teardown  Close All Browsers

*** Variables ***

#${My_Project_URL}                   https://myproject-qa.app-dev.floordecor.com/login
#${BROWSER}                          Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104 Dallas



*** Test Cases ***

Verify MyProject Quote Creation From MyProject App And Validating Project Opportunity In SF
    [Documentation]  Create a contact, create a project from myproject app and validate project opportunity is created in SF for that contact.
    ...  Validate customer, project stage, project id  fields in SF on opportunity object
    [Tags]  MyProject_APP_Quote  Smoke_Suite  Regression_Update  QAERP
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create New Quote For The Customer
    Sleep    15 s
    Validate Opportunity For The Customer With Quote Created From MyProject App  ${Customer_Number_MyProject}

Validate Automate Updating Project from Myproject and validate data in SF on project opportunity
    [Documentation]  Automate Updating Project from Myproject and validate data in SF on project opportunity
    [Tags]  MyProject_APP_Update  QAERP
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    ${Project_Details_Dict} =  Get The Project Details From The Overview Page
    Sleep    30 s
    Validate Project Room And Area From The Opportunity In SF  ${Customer_Number_MyProject}  ${Project_Details_Dict}
    Add New Room And Area To The Project
    Set To Dictionary   ${Project_Details_Dict}   ProjectRoomType=living_room  ProjectRoomAreaType=shower_floor
    Sleep    18 s
    Validate Project Room And Area From The Opportunity In SF  ${Customer_Number_MyProject}  ${Project_Details_Dict}




*** Keywords ***

Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait  15 seconds
    set suite variable  ${Implicit_Wait_Time}

Initialize Test Data
    [Arguments]  ${Scenario}

    IF    '${Scenario}' == 'MyProject_Quote_Opportunity'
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
                                 ...    CompanyName     Flooring

            Set Test Variable    ${Cust_Data_Create_Dict}
    END
