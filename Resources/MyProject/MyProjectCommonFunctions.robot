*** Settings ***
Documentation   All The Common Reusable Functions Related To The MyProject App Are Located Here
Library    SeleniumLibrary
Resource    ../../PageObjects/MyProjectPageObjects/LoginPage.robot
Resource    ../../PageObjects/MyProjectPageObjects/DashboardPage.robot
Resource    ../../PageObjects/MyProjectPageObjects/AddNewCustomerPage.robot

*** Variables ***


*** Keywords ***

Open The MyProject App
    OPEN BROWSER  ${My_Project_URL}  ${BROWSER}    alias=My_Chrome    options=add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_experimental_option('excludeSwitches', ['enable-logging'])
    MAXIMIZE BROWSER WINDOW

Close The MyProject App
    Close All Browsers

Login Into MyProject
    [Arguments]     ${Username}     ${Password}   ${Store}
    Verify Login Page Is Displayed
    Enter MyProject UserName    ${Username}
    Enter MyProject Password    ${Password}
    Enter MyProject Store       ${Store}
    Click Login Button


Register A New Customer Through My Project As
    [Arguments]  ${Customer_Type}
    Verify MyProject Welcome Screen
    Click on the Search Customers, Quotes, Projects button
    Click Create New Customer Button
    Input First Name    ${Cust_First_Name_MyProject}
    Input Last Name    ${Cust_Last_Name_MyProject}
    Input Phone Number    ${Cust_PhoneNumber_MyProject}
    Input Email Address    ${Cust_Email_Id_MyProject}
    IF    '${Cust_Marketing_Opt_In_MyProject}' == 'True'
        Select Email Opt In
    ELSE
        UnSelect Email Opt In
    END
    IF    '${Cust_CustType__MyProject}' == 'Homeowner'
         Click Customer Type Drop Down
         Click Custmer Type Homeowner
         Input Company Name     ${Cust_CompanyName_MyProject}
    END
    IF    '${Cust_CustType__MyProject}' == 'Pro'
         Click Customer Type Drop Down
         Click Customer Type Pro
         Select Customer Pro SubType   ${Cust_Pro_SubType_MyProject}
         Input Company Name     ${Cust_CompanyName_MyProject}
    END
    Click Create Customer On The Add New Customer
    Sleep    5 seconds