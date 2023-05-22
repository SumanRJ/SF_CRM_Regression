
*** Settings ***
Documentation   This is some basic info about SF Login
Library         SeleniumLibrary
Library         Collections
Library         String
Resource    ../PageObjects/MyProjectPageObjects/QuoteScreen.robot
Resource    ../Resources/MyProject/MyProjectCommonFunctions.robot

*** Variables ***
${Quote_Total_Price}                   $6.60
${My_Project_URL}                      https://myproject-qa.app-dev.floordecor.com/login
${My_Project_Redirect_URL}             https://myproject-qa.app-dev.floordecor.com/quote/646a5ce266d7374486e4647b/overview
${BROWSER}                          Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 106


*** Test Cases ***

Get Ecomm Checkout Values
    [Documentation]    This is some basic info about test
    [Tags]  Smoke
    ${Quote_Float_Price} =  Convert To Number    6.6
    Compare Float And String Values  ${Quote_Total_Price}  ${Quote_Float_Price}

Get The Quote Details From MyProject APP
    [Tags]  TC2
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Sleep    5 s
    Go To    ${My_Project_Redirect_URL}
    Sleep    5 s
    ${MyProject_OrderID} =  Get The OrderId From The Quote Screen
    ${SKU_Number} =  Get The SKU Number From The Quote Screen
    ${SKU_Description} =  Get The SKU Desc From The Quote Screen
    ${SKU_Total_Price} =  Get The Total Price For The SKU On The Quote
    ${SKU_Each_Price} =  Get The SKU Price On One Each

    ${Quote_SubTotal} =  Get The SubTotal On The Order For the Quote
    ${Quote_Tax} =  Get The Tax On The Order For the Quote
    ${Quote_Total_With_Tax} =  Get The Total Price With Tax For The Quote
    ${Quote_Creation_Date} =  Get The Creation Date For the Quote

    &{Quote_Details_Dict} =  Create Dictionary
                                 ...    OrderId                 ${MyProject_OrderID}
                                 ...    AssociateName           System Administrator
                                 ...    CreatedBySystem         MY_Project
                                 ...    AssociateId             102
                                 ...    QuoteSubTotal           ${Quote_SubTotal}
                                 ...    QuoteTax                ${Quote_Tax}
                                 ...    QuoteTotalPrice         ${Quote_SubTotal}
                                 ...    QuoteGrandTotal         ${Quote_Total_With_Tax}
                                 ...    SKUNumber               ${SKU_Number}
                                 ...    SKUDescription          ${SKU_Description}
                                 ...    SKUQuantity             10
                                 ...    SKUTotalPrice           ${SKU_Total_Price}
    Set Test Variable    ${Quote_Details_Dict}
*** Keywords ***

Compare Float And String Values
    [Arguments]  ${num1}  ${num2}
    ${num1_value} =  Fetch From Right  ${num1}  $
    Should Be Equal As Numbers    ${num1_value}    ${num2}