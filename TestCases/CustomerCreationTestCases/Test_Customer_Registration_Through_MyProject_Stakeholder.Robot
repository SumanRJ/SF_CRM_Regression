*** Settings ***
Documentation  ALl The Tests Related To The Myproject Stakeholder Creation Are Located Here

Library    SeleniumLibrary
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/CRM/CRMAPILibrary.robot


Suite Setup     Intialize Setup
#Suite Teardown  Close All Browsers

*** Variables ***

${My_Project_URL}                   https://myproject-qa.app-dev.floordecor.com/login
${BROWSER}                          Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104 Dallas



*** Test Cases ***

TC1:Verify Customer Registration Flow Through Myproject Stakeholder Page For A Ho Stakeholder
    [Documentation]  Login to Myproject and create a project. Now click on more on project screen and create a new Ho stakeholder.
    ...  Validate new Ho contact is created in CRM/SF.Validate opportunity contact role details updated with Stakeholder Ho info on opportunity object.
    [Tags]  MyProject_SH_Creation_Ho  Regression_Update
    Initialize Test Data    MyProject_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Stakeholder Contact For The Project  ${Stakeholder_Dict_Ho}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Stakeholder_Dict_Ho['Email']}
    ${Customer_Number_SH} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Created From MyProject Stakeholder In CRM  ${Stakeholder_Dict_Ho}
    Validate The Customer Created From MyProject Stakeholder Data In SF   ${Customer_Number_SH}  ${Stakeholder_Dict_Ho}
    Sleep    15 s
    Validate Contact Role On The Opportunity For The Contact  ${StakeholderHo_Contact_Role_Expected_Dict}

TC2:Verify Customer Registration Flow Through Myproject Stakeholder Page For A Pro Stakeholder
    [Documentation]  Login to Myproject and create a project. Now click on more on project screen and create a new Pro stakeholder.
    ...  Validate new pro contact is created in CRM/SF.Validate opportunity contact role details updated with Stakeholder pro info on opportunity object.
    [Tags]  MyProject_SH_Creation_Pro  Regression_Update

    Initialize Test Data    MyProject_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Stakeholder Contact For The Project  ${Stakeholder_Dict_Pro}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Stakeholder_Dict_Pro['Email']}
    ${Customer_Number_SH} =  Get The Customer Number Of The Customer From The Response

    Validate The Customer Created From MyProject Stakeholder In CRM  ${Stakeholder_Dict_Pro}
    Validate The Customer Created From MyProject Stakeholder Data In SF   ${Customer_Number_SH}  ${Stakeholder_Dict_Pro}
    Sleep    15 s
    Validate Contact Role On The Opportunity For The Contact  ${StakeholderPro_Contact_Role_Expected_Dict}



*** Keywords ***

Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait  15 seconds
    set suite variable  ${Implicit_Wait_Time}

Initialize Test Data
    [Arguments]  ${Scenario}

    IF    '${Scenario}' == 'MyProject_Opportunity'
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

            &{Stakeholder_Dict_Pro} =  Create Dictionary
                                 ...    FirstName       MyProjectSHPro${Cust_First_Name}
                                 ...    LastName        MyProjectSHPro${Cust_Last_Name}
                                 ...    Email           MyProjectSHPro${Cust_Email_Id}
                                 ...    PhoneNumber     972${Cust_PhoneNumber}
                                 ...    OriginSystem    MyProject - Add Person Page
                                 ...    LastUpdatedSystem     Salesforce
                                 ...    CustomerType     Pro
            Set Test Variable    ${Stakeholder_Dict_Pro}

            &{Stakeholder_Dict_Ho} =  Create Dictionary
                                 ...    FirstName       MyProjectSHHO${Cust_First_Name}
                                 ...    LastName        MyProjectSHHO${Cust_Last_Name}
                                 ...    Email           MyProjectSHHO${Cust_Email_Id}
                                 ...    PhoneNumber     469${Cust_PhoneNumber}
                                 ...    OriginSystem    MyProject - Add Person Page
                                 ...    LastUpdatedSystem     Salesforce
                                 ...    CustomerType     Homeowner
            Set Test Variable    ${Stakeholder_Dict_Ho}

            &{StakeholderHo_Contact_Role_Expected_Dict} =  Create Dictionary
                                                  ...    FirstName       MyProjectSHHO${Cust_First_Name}
                                                  ...    LastName        MyProjectSHHO${Cust_Last_Name}
                                                  ...    Email           MyProjectSHHO${Cust_Email_Id}
                                                  ...    CompanyName     MyProjectSHHO${Cust_Last_Name} household
                                                  ...    PhoneNumber     469${Cust_PhoneNumber}
                                                  ...    Role            Homeowner
                                                  ...    IsPrimaryFlag   False
                                                  ...    OriginSource    MyProject Quote

            Set Test Variable    ${StakeholderHo_Contact_Role_Expected_Dict}

            &{StakeholderPro_Contact_Role_Expected_Dict} =  Create Dictionary
                                                  ...    FirstName       MyProjectSHPro${Cust_First_Name}
                                                  ...    LastName        MyProjectSHPro${Cust_Last_Name}
                                                  ...    Email           MyProjectSHPro${Cust_Email_Id}
                                                  ...    CompanyName     MyProjectSHPro${Cust_Last_Name} household
                                                  ...    PhoneNumber     972${Cust_PhoneNumber}
                                                  ...    Role            Installer
                                                  ...    IsPrimaryFlag   False
                                                  ...    OriginSource    MyProject Quote

            Set Test Variable    ${StakeholderPro_Contact_Role_Expected_Dict}

    END
