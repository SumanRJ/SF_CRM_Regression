*** Settings ***
Documentation    All The Keywords Related To The Ecomm Website Are Located Here
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot
Resource        ../../PageObjects/EcommPageObjects/RegisterCustomerPage.robot
Resource        ../../PageObjects/EcommPageObjects/AccountOverviewPage.robot
Resource        ../../PageObjects/EcommPageObjects/LoginPage.robot
Resource        ../../PageObjects/EcommPageObjects/CatalogPage.robot

*** Variables ***


*** Keywords ***
Open The Staging Ecomm

    Open The Ecomm App On The Chrome Browser
    #Add Sign In Details On The PopUp
    Click Accept Cookies On The Ecomm Site
    #Close The Catalog Popup


Register A Customer As
    [Arguments]  ${Cust_Type}

    RegisterCustomerPage.Click On My Account
    Click On Register
    RegisterCustomerPage.Enter Customer First Name
    RegisterCustomerPage.Enter Customer Last Name
    RegisterCustomerPage.Enter Customer Email
    RegisterCustomerPage.Confirm Customer Email
    RegisterCustomerPage.Enter Customer Password
    RegisterCustomerPage.Confirm Customer Password
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  RegisterCustomerPage.Select Customer Type As  "Homeowner"

    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  RegisterCustomerPage.Select Customer Type As  "Pro"
    RegisterCustomerPage.Select Email Opt In For Customer
    RegisterCustomerPage.Click Submit To Register The Customer
    


Get The Customer Number From Account Overview Page
    [Documentation]    Returns The Customer Number From The Account Overview Page In Ecomm
    Check If Customer Is On Account Overview Page
    Click On The Personal Data Link
    ${Customer_Number_Ecomm} =  Get The Customer Number
    set suite variable  ${Customer_Number_Ecomm}
    [Return]    ${Customer_Number_Ecomm}

Logout From Ecomm

    AccountOverviewPage.Click On My Account
    Click On Logout
    Verify Ecomm Login Page Is Displayed
    
Login Into Ecomm
    [Documentation]  Logs Into The Ecomm Website For The Customer With Valid Email and Password
    [Arguments]    ${Customer_Email}    ${Customer_Password}
    RegisterCustomerPage.Click On My Account
    Click On Login Link
    Verify Login Page Is Displayed
    LoginPage.Enter Customer Email    ${Customer_Email}
    LoginPage.Enter Customer Password    ${Customer_Password}
    Click Login Button
    
Register A Customer In Ecomm Through Newsletter Signup As
    [Documentation]  Register Customer Through Newsletter Signup
    [Arguments]    ${Customer_Type}
    Open The Staging Ecomm
    HomePage.Scroll To Newsletter Signup
    HomePage.Enter FirstName In The Newsletter Signup
    HomePage.Enter LastName In The Newsletter Signup
    HomePage.Enter Email In The Newsletter Signup
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  HomePage.Select Customer Type In The Newsletter Signup As Homeowner 
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  HomePage.Select Customer Type In The Newsletter Signup As Pro 
    
    HomePage.Click SignUp Button
    HomePage.Verify Customer Signed Up Successfully
    Sleep    60 s

Register A Customer In Ecomm Through Catalog Request As Homeowner
   [Documentation]  Register Customer As Homeowner Through Catalog Request
   Open The Staging Ecomm
   HomePage.Scroll To Newsletter Signup
   HomePage.Click On The Request Catalog Link
   CatalogPage.Enter Customer First Name
   CatalogPage.Enter Customer Last Name
   CatalogPage.Enter Customer Address 1
   CatalogPage.Enter Customer City
   CatalogPage.Enter Customer State
   CatalogPage.Enter Customer Zipcode
   CatalogPage.Enter Customer Email
   CatalogPage.Enter Customer PhoneNumber
   CatalogPage.Click Email OptIn For The Customer
   CatalogPage.Click Request Catalog Button
   CatalogPage.Verify Registration Successfull
   Sleep    30 seconds
