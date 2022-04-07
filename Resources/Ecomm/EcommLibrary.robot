*** Settings ***
Documentation    All The Keywords Related To The Ecomm Website Are Located Here
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot
Resource        ../../PageObjects/EcommPageObjects/RegisterCustomerPage.robot
Resource        ../../PageObjects/EcommPageObjects/AccountOverviewPage.robot

*** Variables ***


*** Keywords ***
Open The Staging Ecomm

    Open The Ecomm App On The Chrome Browser
    Click Accept Cookies On The Ecomm Site
    Close The Catalog Popup


Register A Customer As
    [Arguments]  ${Cust_Type}

    RegisterCustomerPage.Click On My Account
    Click On Register
    Enter Customer First Name
    Enter Customer Last Name
    Enter Customer Email
    Confirm Customer Email
    Enter Customer Password
    Confirm Customer Password
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  Select Customer Type As  "Homeowner"

    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  Select Customer Type As  "Pro"
    Select Email Opt In For Customer
    Click Submit To Register The Customer


Get The Customer Number From Account Overview Page

    Check If Customer Is On Account Overview Page
    Click On The Personal Data Link
    Get The Customer Number

Logout From Ecomm

    AccountOverviewPage.Click On My Account
    Click On Logout
    Verify Ecomm Login Page Is Displayed
