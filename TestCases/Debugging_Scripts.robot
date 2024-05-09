
*** Settings ***
Documentation   This is some basic info about SF Login
Library         SeleniumLibrary
Library         Collections
Library         String
Resource    ../PageObjects/MyProjectPageObjects/QuoteScreen.robot
Resource    ../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource    ../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource    ../Resources/Ecomm/EcommLibrary.robot

Suite Setup   Set Selenium Implicit Wait    18 s

*** Variables ***
${Quote_Total_Price}                   $6.60
${My_Project_URL}                      https://myproject-qa.app-dev.floordecor.com/login
${My_Project_Redirect_URL}             https://myproject-qa.app-dev.floordecor.com/quote/64b0629aade8bc3262895d65/overview
${BROWSER}                          Chrome
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 104
${My_Project_Quote_URL}             https://myproject-qa.app-dev.floordecor.com/quote/64798e6838d0230b7268faab/overview
${My_Project_New_Quote_URL}         https://myproject-qa.app-dev.floordecor.com/project/648027b7a3b3f655a8d347aa/overview
${Checkout_URL}                     https://staging-web-flooranddecor.demandware.net/on/demandware.store/Sites-floor-decor-Site/default/MyOrder-Request?quoteId=0Q0Dg000000D2JG
${ECOMM_URL}                        https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
${SF_URL}                           https://flooranddecor--devint.sandbox.lightning.force.com/one/one.app#eyJjb21wb25lbnREZWYiOiJvbmU6YWxvaGFQYWdlIiwiYXR0cmlidXRlcyI6eyJhZGRyZXNzIjoiaHR0cHM6Ly9mbG9vcmFuZGRlY29yLS1kZXZpbnQtLWMuc2FuZGJveC52Zi5mb3JjZS5jb20vYXBleC9FY29tbV9Mb2dpbl9VcGRhdGU%2FaWQ9MDAzVEkwMDAwMDdlYmtuWUFBIn0sInN0YXRlIjp7fX0%3D

*** Test Cases ***

Input Tests
    [Tags]  Debug
    Open Browser    ${SF_URL}   ${BROWSER}
    Sleep     5s
    Input Text    id=username    madhava.krishna@flooranddecor.com
    Input Password    id=password    Salesfource@5
    Click Element    id=Login
    Sleep    5 s
    Go To    ${SF_URL}
    Sleep    15 s
    ${frme_count} =   Get Element Count    xpath://iframe
    Log  frme_count
    Select Frame    xpath://iframe
    Input Text    id=EcommLoginUpdatePage:ecommLoginUpdateForm:formBlock:j_id3:textEcommLoginInput    ABCDED
    Click Element    id=EcommLoginUpdatePage:ecommLoginUpdateForm:formBlock:j_id5:submitButton

Place Order On WebSite
    [Tags]  Order
    Open The Staging Ecomm
    Go To    ${Checkout_URL}
    Sleep    5 s
    &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       test FN
                                 ...    LastName        testLN
                                 ...    Email           testfnts7132023195226@test.com
                                 ...    Password        TestAutomation123!
                                 ...    CustomerType    Homeowner
                                 ...    EmailOptIn      True
                                 ...    PhoneNumber     2142960929
                                 ...    CompanyName     Flooring
                                 ...    Address1        11700 luna road
                                 ...    City            Dallas
                                 ...    State           Texas
                                 ...    Zipcode         75234

    Place The Shipping Order From The Checkout Page  ${Cust_Data_Create_Dict}
    Sleep    90 s
Delete Contact In SF
    [Tags]  Delete
    Delete The Customer From Salesforce Through API    910015094

Get Ecomm Checkout Values
    [Documentation]    This is some basic info about test
    [Tags]  Smoke
    Open The Staging Ecomm
    Go To    ${Checkout_URL}
    Sleep    5 s
    ${Quote_Id_Ecomm_Checkout} =  Get The QuoteID From The Checkout Page

    ${Quote_Associate_Ecomm_Checkout} =  Get The Quote Associate From The Checkout Page

    ${Quote_SKUNumber_Ecomm_Checkout} =  Get The SKU Number From The Checkout Page

    ${Quote_SKUDesc_Ecomm_Checkout} =  Get The SKU Desc From The Checkout Page

    ${Quote_SKUQty_Ecomm_Checkout} =  Get The SKU Quantity From The Checkout Page

    ${Quote_SKUEachPrice_Ecomm_Checkout} =  Get The SKU Each Price From The Checkout Page

    ${Quote_SKUTotalPrice_Ecomm_Checkout} =  Get The SKU Total Price From The Checkout Page

    ${Quote_SubTotal_Ecomm_Checkout} =  Get The Quote SubTotal From The Checkout Page

    ${Quote_Tax_Ecomm_Checkout} =  Get The Quote Tax From The Checkout Page

    ${Quote_Shipping_Tax_Checkout} =  Get The Quote Shipping Tax From The Checkout Page

    ${Quote_GrandTotal_Ecomm_Checkout} =  Get The Quote Grand Total From The Checkout Page

Create New Quote
    [Tags]  newquote
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Sleep    5 s
    Go To    ${My_Project_New_Quote_URL}
    Sleep    5 s
    Create A New Quote For The Customer    Remote Buy
Add Shipping Details
    [Tags]  Shipping
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Sleep    5 s
    Go To    ${My_Project_Quote_URL}
    Sleep    5 s
    Click Estimate Shipping And Taxes

Get The Quote Details From MyProject APP
    [Tags]  TC2
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Sleep    5 s
    Go To    ${My_Project_Redirect_URL}
    Sleep    5 s
    Capture Page Screenshot   Quote_Details_MyProject.png
    ${MyProject_OrderID} =  Get The OrderId From The Quote Screen
    ${SKU_Number} =  Get The SKU Number From The Quote Screen
    ${SKU_Description} =  Get The SKU Desc From The Quote Screen
    ${SKU_Total_Price} =  Get The Total Price For The SKU On The Quote
    ${SKU_Each_Price} =  Get The SKU Price On One Each

    ${Quote_SubTotal} =  Get The SubTotal On The Order For the Quote
    ${Quote_Tax} =  Get The Tax On The Order For the Quote
    ${Quote_Total_With_Tax} =  Get The Total Price With Tax For The Quote
    ${Quote_Creation_Date} =  Get The Creation Date For the Quote
    ${Quote_Fullfillment_Store_Num} =  Get The Fulfillment Store For The Quote

    ${Shipping_Carrier} =  Get The Shipping Carrier Type For The Quote
    ${Shipping_Address1} =  Get The Shipping Address1 For The Quote
    ${Shipping_Address1} =  Get The Shipping Zipcode For The Quote
    ${Shipping_Store} =  Get The Shipping Fullfillment Store


    &{Quote_Details_Dict} =  Create Dictionary
                                 ...    QuoteId                 ${MyProject_OrderID}
                                 ...    AssociateName           System Administrator
                                 ...    CreatedBySystem         MY_Project
                                 ...    AssociateId             102
                                 ...    QuoteCreationDate       ${Quote_Creation_Date}
                                 ...    QuoteSubTotal           ${Quote_SubTotal}
                                 ...    QuoteTax                ${Quote_Tax}
                                 ...    QuoteTotalPrice         ${Quote_SubTotal}
                                 ...    QuoteGrandTotal         ${Quote_Total_With_Tax}
                                 ...    QuoteFullfillmentStore  ${Quote_Fullfillment_Store_Num}
                                 ...    SKUNumber               ${SKU_Number}
                                 ...    SKUDescription          ${SKU_Description}
                                 ...    SKUQuantity             10
                                 ...    SKUTotalPrice           ${SKU_Total_Price}
                                 ...    SKUEachPrice            ${SKU_Each_Price}

    Log  ${Quote_Details_Dict}

Compare Float And String Values
    [Arguments]  ${num1}  ${num2}
    ${num1_value} =  Fetch From Right  ${num1}  $
    Should Be Equal As Numbers    ${num1_value}    ${num2}