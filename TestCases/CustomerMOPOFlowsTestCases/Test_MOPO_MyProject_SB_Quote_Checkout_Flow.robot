*** Settings ***
Documentation  ALl The Tests Related To The Myproject MOPO Flow Are Located Here
Library     SeleniumLibrary
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/Salesforce/SalesforceQuoteAPI.robot
Resource    ../../Resources/Ecomm/EcommLibrary.robot


Suite Setup     Intialize Setup
#Suite Teardown  Close All Browsers

*** Variables ***

${My_Project_URL}                   https://myproject-qa.app-dev.floordecor.com/login
${BROWSER}                          Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 106
${ECOMM_URL}                        https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account



*** Test Cases ***

Verify MOPO Myproject SB quote Checkout flow
    [Documentation]  Create an Contact,project, and quote with Fulfillment as Pickup later from myproject app.
    ...  Checkout quote on website.Validate quote details and transaction details in SF .Validate quote details on checkout page.
    [Tags]  MyProject_MOPO_Quote
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create New Quote For The Customer
    Create SB Fulfillment Type For The Quote
    Sleep    30 s
    ${Quote_Details_Dict} =  Get The Quote Details From MyProject APP
    Validate The Quote Details In SF  ${Quote_Details_Dict}
    Validate The Quote Line Item Details In SF  ${Quote_Details_Dict}
    Validate The Checkout Page In Ecomm  ${Website_Cart_URL}
    #Validate The Sale Transaction In SF


    Sleep    15 s
    #Validate Opportunity For The Customer With Quote Created From MyProject App  ${Customer_Number_MyProject}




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
