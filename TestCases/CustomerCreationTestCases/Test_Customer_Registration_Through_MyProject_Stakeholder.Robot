*** Settings ***
Documentation  ALl The Tests Related To The Myproject Stakeholder Creation Are Located Here

Library    SeleniumLibrary
Library    Collections
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/CRM/CRMAPILibrary.robot


Suite Setup     Intialize Setup
#Suite Teardown  Close All Browsers

*** Variables ***

#${My_Project_URL}                   https://myproject-qa.app-dev.floordecor.com/login
#${BROWSER}                          Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104



*** Test Cases ***

TC1:Verify Customer Registration Flow Through Myproject Stakeholder Page For A Ho Stakeholder
    [Documentation]  Login to Myproject and create a project. Now click on more on project screen and create a new Ho stakeholder.
    ...  Validate new Ho contact is created in CRM/SF.Validate opportunity contact role details updated with Stakeholder Ho info on opportunity object.
    [Tags]  MyProject_SH_Creation_Ho  Regression_Update  CRM_Regression  QAERP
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
    [Tags]  MyProject_SH_Creation_Pro  Regression_Update  CRM_Regression  QAERP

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

TC3: Validate Automate Stakeholder Update In Myproject And Validate in SF
    [Documentation]  Create a stakeholder pro without phone number during Add process in myproject.
    ...  Now edit the stakeholder page and add the phone number for pro. Now in SF validate if the phone number data
    ...  updated on opportunity contact role.
    [Tags]  TC3  Regression_Update  CRM_Regression  QAERP
    Initialize Test Data    MyProject_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    Create New Project For The Customer
    Create A New Stakeholder Contact For The Project  ${Stakeholder_Dict_Pro_BlankPhone}
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Stakeholder_Dict_Pro['Email']}
    ${Customer_Number_SH} =  Get The Customer Number Of The Customer From The Response
    Validate The Customer Created From MyProject Stakeholder Data In SF   ${Customer_Number_SH}  ${Stakeholder_Dict_Pro_BlankPhone}
    Sleep    15 s
    Validate Contact Role On The Opportunity For The Contact  ${StakeholderPro_Contact_Role_Expected_Dict_BlankPhone}
    Set To Dictionary  ${Stakeholder_Dict_Pro_BlankPhone}   PhoneNumber=${Stakeholder_Pro_PhoneNumber_Updated}
    Set To Dictionary  ${StakeholderPro_Contact_Role_Expected_Dict_BlankPhone}   PhoneNumber=${Stakeholder_Pro_PhoneNumber_Updated}
    Update The Stakeholder Contact PhoneNumber For The Project  ${Stakeholder_Dict_Pro_BlankPhone}
    Sleep    15 s
    Validate Contact Role On The Opportunity For The Contact  ${StakeholderPro_Contact_Role_Expected_Dict_BlankPhone}

TC4: Validate Automate Stakeholder Delete In Myproject And Validate In SF
    [Documentation]  Automate Stakeholder delete in Myproject and validate in SF
    [Tags]  TC4  Regression_Update  CRM_Regression  QAERP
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
    Validate The Customer Created From MyProject Stakeholder Data In SF   ${Customer_Number_SH}  ${Stakeholder_Dict_Pro}
    Sleep    15 s
    Validate Contact Role On The Opportunity For The Contact  ${StakeholderPro_Contact_Role_Expected_Dict}
    Delete The Stakeholder Contact For The Project
    Sleep    15 s
    Validate Contact Role Is Deleted On The Opportunity For The Contact  ${Stakeholder_Dict_Pro}


*** Keywords ***

Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait  15 seconds
    set suite variable  ${Implicit_Wait_Time}

Initialize Test Data
    [Arguments]  ${Scenario}

    IF    '${Scenario}' == 'MyProject_Opportunity'
            ${Authorization_Header_MyProject}=  Create Dictionary  Ocp-Apim-Subscription-Key  e312ce7ee7f5444ebbab599ae3de150e
            Set Test Variable    ${Authorization_Header_MyProject}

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

            &{Stakeholder_Dict_Pro_BlankPhone} =  Create Dictionary
                                 ...    FirstName       MyProjectSHPro${Cust_First_Name}
                                 ...    LastName        MyProjectSHPro${Cust_Last_Name}
                                 ...    Email           MyProjectSHPro${Cust_Email_Id}
                                 ...    PhoneNumber     ${EMPTY}
                                 ...    OriginSystem    MyProject - Add Person Page
                                 ...    LastUpdatedSystem     Salesforce
                                 ...    CustomerType     Pro

            Set Test Variable    ${Stakeholder_Dict_Pro_BlankPhone}

            &{StakeholderPro_Contact_Role_Expected_Dict_BlankPhone} =  Create Dictionary
                                                  ...    FirstName       MyProjectSHPro${Cust_First_Name}
                                                  ...    LastName        MyProjectSHPro${Cust_Last_Name}
                                                  ...    Email           MyProjectSHPro${Cust_Email_Id}
                                                  ...    CompanyName     MyProjectSHPro${Cust_Last_Name} household
                                                  ...    PhoneNumber     ${EMPTY}
                                                  ...    Role            Installer
                                                  ...    IsPrimaryFlag   False
                                                  ...    OriginSource    MyProject Quote

            Set Test Variable    ${StakeholderPro_Contact_Role_Expected_Dict_BlankPhone}

            ${Stakeholder_Pro_PhoneNumber_Updated} =  Generate Random String    length=10  chars=[NUMBERS]
            Set Test Variable    ${Stakeholder_Pro_PhoneNumber_Updated}
    END
