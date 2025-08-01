*** Settings ***
Documentation    All The Keywords Related To The Ecomm Website Are Located Here
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot
Resource        ../../PageObjects/EcommPageObjects/RegisterCustomerPage.robot
Resource        ../../PageObjects/EcommPageObjects/AccountOverviewPage.robot
Resource        ../../PageObjects/EcommPageObjects/LoginPage.robot
Resource        ../../PageObjects/EcommPageObjects/CatalogPage.robot
Resource        ../../PageObjects/EcommPageObjects/GuestCheckoutPage.robot
Resource        ../../PageObjects/EcommPageObjects/ContactUsPage.robot
Resource        ../../Resources/FD_Global_Environment_Variables.robot

*** Variables ***


*** Keywords ***

Open The Staging Ecomm

    Open The Ecomm App On The Chrome Browser
    #Add Sign In Details On The PopUp
    Sleep     5s 
    Click Accept Cookies On The Ecomm Site
    Sleep    5 seconds
    #Close The Catalog Popup
    Go To    ${ECOMM_URL_WITHOUT_CREDS}
    Sleep    5 seconds

Register A Customer As
    [Arguments]  ${Cust_Type}

    RegisterCustomerPage.Click On My Account
    Click On Register
    RegisterCustomerPage.Enter Customer First Name  ${Cust_First_Name_Ecomm}
    RegisterCustomerPage.Enter Customer Last Name   ${Cust_Last_Name_Ecomm}
    RegisterCustomerPage.Enter Customer Email   ${Cust_Email_Id_Ecomm}
    #RegisterCustomerPage.Confirm Customer Email  ${Cust_Email_Id_Ecomm}
    RegisterCustomerPage.Enter Customer PhoneNumber  ${Cust_PhoneNumber_Ecomm}

    RegisterCustomerPage.Enter Customer Password    ${Cust_Password_Ecomm}
    RegisterCustomerPage.Confirm Customer Password  ${Cust_Password_Ecomm}
    RegisterCustomerPage.Select Customer Type As  ${Cust_CustType_Ecomm}
    IF    '${Cust_CustType_Ecomm}' == 'Pro'
         RegisterCustomerPage.Select Customer Pro SubType In Account Registraion Page  ${Cust_CustProSubType_Ecomm}
         RegisterCustomerPage.Select Customer Company Name In Account Registraion Page  ${Cust_CompanyName}
         RegisterCustomerPage.Select Pro Customer Address1 In Account Registraion Page  ${Cust_Address1_Ecomm}
         RegisterCustomerPage.Select Pro Customer City In Account Registraion Page  ${Cust_City_Ecomm}
         RegisterCustomerPage.Select Pro Customer State In Account Registraion Page  ${Cust_State_Ecomm}
         RegisterCustomerPage.Select Pro Customer Zipcode In Account Registraion Page  ${Cust_Zipcode_Ecomm}
         RegisterCustomerPage.Select Pro Customer Preferred Store In Account Registraion Page  ${Cust_Store_Ecomm}

    END
    RegisterCustomerPage.Select Email Opt In For Customer  ${Cust_Marketing_Opt_In_Ecomm}
    RegisterCustomerPage.Click Submit To Register The Customer
    Check If Customer Is On Account Overview Page

Register A Customer From Account Registration Page
    [Arguments]  ${Cust_Create_Dict}

    RegisterCustomerPage.Click On My Account
    Click On Register
    RegisterCustomerPage.Enter Customer First Name  ${Cust_Create_Dict['FirstName']}
    RegisterCustomerPage.Enter Customer Last Name   ${Cust_Create_Dict['LastName']}
    RegisterCustomerPage.Enter Customer Email   ${Cust_Create_Dict['Email']}
    #RegisterCustomerPage.Confirm Customer Email  ${Cust_Create_Dict['Email']}
    RegisterCustomerPage.Enter Customer PhoneNumber   ${Cust_Create_Dict['PhoneNumber']}
    RegisterCustomerPage.Enter Customer Password    ${Cust_Create_Dict['Password']}
    RegisterCustomerPage.Confirm Customer Password  ${Cust_Create_Dict['Password']}
    RegisterCustomerPage.Select Customer Type As  ${Cust_Create_Dict['CustomerType']}
    IF    '${Cust_Create_Dict['CustomerType']}' == 'Pro'
         RegisterCustomerPage.Select Customer Pro SubType In Account Registraion Page  ${Cust_Create_Dict['ProSubType']}
         RegisterCustomerPage.Select Customer Company Name In Account Registraion Page  ${Cust_Create_Dict['CompanyName']}
         RegisterCustomerPage.Select Pro Customer Address1 In Account Registraion Page  ${Cust_Create_Dict['Address1']}
         RegisterCustomerPage.Select Pro Customer City In Account Registraion Page  ${Cust_Create_Dict['City']}
         RegisterCustomerPage.Select Pro Customer State In Account Registraion Page  ${Cust_Create_Dict['State']}
         RegisterCustomerPage.Select Pro Customer Zipcode In Account Registraion Page  ${Cust_Create_Dict['Zipcode']}
         RegisterCustomerPage.Select Pro Customer Preferred Store In Account Registraion Page  ${Cust_Create_Dict['HomeStore']}
    END
    RegisterCustomerPage.Select Email Opt In For Customer  ${Cust_Create_Dict['EmailOptIn']}
    RegisterCustomerPage.Click Submit To Register The Customer
    Check If Customer Is On Account Overview Page

Register A Pro Customer And Enroll In PPR From Account Registration Page
    [Arguments]  ${Cust_Create_Dict}

    RegisterCustomerPage.Click On My Account
    RegisterCustomerPage.Click On Register
    RegisterCustomerPage.Enter Customer First Name  ${Cust_Create_Dict['FirstName']}
    RegisterCustomerPage.Enter Customer Last Name   ${Cust_Create_Dict['LastName']}
    RegisterCustomerPage.Enter Customer Email   ${Cust_Create_Dict['Email']}
    #RegisterCustomerPage.Confirm Customer Email  ${Cust_Create_Dict['Email']}
    RegisterCustomerPage.Enter Customer PhoneNumber   ${Cust_Create_Dict['PhoneNumber']}
    RegisterCustomerPage.Enter Customer Password    ${Cust_Create_Dict['Password']}
    RegisterCustomerPage.Confirm Customer Password  ${Cust_Create_Dict['Password']}
    RegisterCustomerPage.Select Customer Type As  ${Cust_Create_Dict['CustomerType']}
    RegisterCustomerPage.Select Customer Pro SubType In Account Registraion Page  ${Cust_Create_Dict['ProSubType']}
    RegisterCustomerPage.Select Customer Company Name In Account Registraion Page  ${Cust_Create_Dict['CompanyName']}
    RegisterCustomerPage.Select Pro Customer Address1 In Account Registraion Page  ${Cust_Create_Dict['Address1']}
    RegisterCustomerPage.Select Pro Customer City In Account Registraion Page  ${Cust_Create_Dict['City']}
    RegisterCustomerPage.Select Pro Customer State In Account Registraion Page  ${Cust_Create_Dict['State']}
    RegisterCustomerPage.Select Pro Customer Zipcode In Account Registraion Page  ${Cust_Create_Dict['Zipcode']}
    RegisterCustomerPage.Select Pro Customer Preferred Store In Account Registraion Page  ${Cust_Create_Dict['HomeStore']}
    RegisterCustomerPage.Select Email Opt In For Customer  ${Cust_Create_Dict['EmailOptIn']}
    RegisterCustomerPage.Select Pro PPR Opt In For Customer  ${Cust_Create_Dict['ProPPROptIn']}
    RegisterCustomerPage.Click Submit To Register The Customer
    RegisterCustomerPage.Enter Customer Company Name  ${Cust_Create_Dict['CompanyName']}
    RegisterCustomerPage.Enter Customer Home Store  ${Cust_Create_Dict['HomeStore']}
    #RegisterCustomerPage.Enter Customer PhoneNumber  ${Cust_Create_Dict['PhoneNumber']}
    #Press Keys    None    ESC
    RegisterCustomerPage.Enter Customer Address1  ${Cust_Create_Dict['Address1']}
    RegisterCustomerPage.Enter Customer City  ${Cust_Create_Dict['City']}
    RegisterCustomerPage.Enter Customer State  ${Cust_Create_Dict['State']}
    RegisterCustomerPage.Enter Customer ZipCode  ${Cust_Create_Dict['Zipcode']}
    RegisterCustomerPage.Select PPR Terms And Conditions
    RegisterCustomerPage.Click Submit To Register The Pro Customer In PPR
    RegisterCustomerPage.Verify Account Is Enrolled In PPR

Update The Customer On The Account Overview Page
    [Arguments]  ${Cust_Data_Dict}
    Click On The Personal Data Link
    AccountOverviewPage.Enter Customer First Name    ${Cust_Data_Dict['FirstName']}
    AccountOverviewPage.Enter Customer Last Name   ${Cust_Data_Dict['LastName']}
    AccountOverviewPage.Enter Customer Phone Number  ${Cust_Data_Dict['PhoneNumber']}
    AccountOverviewPage.Enter Customer Email   ${Cust_Data_Dict['Email']}
    #AccountOverviewPage.Enter Customer Company Name  ${Cust_Data_Dict['CompanyName']}
    AccountOverviewPage.Enter Customer Address1  ${Cust_Data_Dict['Address1']}
    AccountOverviewPage.Enter Customer City  ${Cust_Data_Dict['City']}
    AccountOverviewPage.Enter Customer State  ${Cust_Data_Dict['State']}
    AccountOverviewPage.Enter Customer ZipCode  ${Cust_Data_Dict['Zipcode']}
    AccountOverviewPage.Enter Customer Home Store  ${Cust_Data_Dict['HomeStore']}
    AccountOverviewPage.Select Customer Type As  ${Cust_Data_Dict['CustomerType']}
    AccountOverviewPage.Enter Updated Password  ${Cust_Data_Dict['Password']}
    AccountOverviewPage.Click Save Account Button
    Check If Customer Is On Account Overview Page
    #Click On The Personal Data Link
    #AccountOverviewPage.Enter Customer Password   ${Cust_Data_Dict['Password']}
    #AccountOverviewPage.Confirm Customer Password   ${Cust_Data_Dict['Password']}
    #AccountOverviewPage.Click Change Password Button
    #Check If Customer Is On Account Overview Page
    Click On The Email Preferences Link
    AccountOverviewPage.Select Email Opt In For Customer    ${Cust_Data_Dict['EmailOptIn']}
    AccountOverviewPage.Click On The Save Marketing Preferences Button
    Navigate To The Account Overview Page
    Check If Customer Is On Account Overview Page

Update The Customer Personal Details On The Account Edit Page
    [Arguments]  ${Cust_Data_Dict}
    Click On The Personal Data Link
    AccountOverviewPage.Enter Customer First Name    ${Cust_Data_Dict['FirstName']}
    AccountOverviewPage.Enter Customer Last Name   ${Cust_Data_Dict['LastName']}
    AccountOverviewPage.Enter Customer Phone Number  ${Cust_Data_Dict['PhoneNumber']}
    AccountOverviewPage.Enter Customer Email   ${Cust_Data_Dict['Email']}
    #AccountOverviewPage.Enter Customer Company Name  ${Cust_Data_Dict['CompanyName']}
    AccountOverviewPage.Enter Customer Address1  ${Cust_Data_Dict['Address1']}
    AccountOverviewPage.Enter Customer City  ${Cust_Data_Dict['City']}
    AccountOverviewPage.Enter Customer State  ${Cust_Data_Dict['State']}
    AccountOverviewPage.Enter Customer ZipCode  ${Cust_Data_Dict['Zipcode']}
    AccountOverviewPage.Enter Customer Home Store  ${Cust_Data_Dict['HomeStore']}
    AccountOverviewPage.Select Customer Type As  ${Cust_Data_Dict['CustomerType']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
        AccountOverviewPage.Enter Customer Company Name  ${Cust_Data_Dict['CompanyName']}
        AccountOverviewPage.Enter Customer Pro SubType  ${Cust_Data_Dict['ProSubType']}
    END

    AccountOverviewPage.Enter Updated Password  ${Cust_Data_Dict['Password']}
    AccountOverviewPage.Click Save Account Button
    Check If Customer Is On Account Overview Page
    Sleep  15 seconds
    #Click On The Personal Data Link
    #AccountOverviewPage.Enter Customer Password   ${Cust_Data_Dict['Password']}
    #AccountOverviewPage.Confirm Customer Password   ${Cust_Data_Dict['Password']}
    #AccountOverviewPage.Click Change Password Button
    #Check If Customer Is On Account Overview Page
    #Click On The Email Preferences Link
    #AccountOverviewPage.Select Email Opt In For Customer    ${Cust_Data_Dict['EmailOptIn']}
    #AccountOverviewPage.Click On The Save Marketing Preferences Button
    #Navigate To The Account Overview Page
    #Check If Customer Is On Account Overview Page

Update Personal Details For The Customer On The Account Overview Page
    [Arguments]  ${Cust_Data_Dict}
    AccountOverviewPage.Enter Customer First Name    ${Cust_Data_Dict['FirstName']}
    AccountOverviewPage.Enter Customer Last Name   ${Cust_Data_Dict['LastName']}
    AccountOverviewPage.Enter Customer Phone Number  ${Cust_Data_Dict['PhoneNumber']}
    AccountOverviewPage.Enter Customer Address1  ${Cust_Data_Dict['Address1']}
    AccountOverviewPage.Enter Customer City  ${Cust_Data_Dict['City']}
    AccountOverviewPage.Enter Customer State  ${Cust_Data_Dict['State']}
    AccountOverviewPage.Enter Customer ZipCode  ${Cust_Data_Dict['Zipcode']}
    AccountOverviewPage.Enter Customer Home Store  ${Cust_Data_Dict['HomeStore']}
    AccountOverviewPage.Select Customer Type As  ${Cust_Data_Dict['CustomerType']}
    AccountOverviewPage.Click Save Account Button
    Check If Customer Is On Account Overview Page

Get The Customer Number From Account Overview Page
    [Documentation]    Returns The Customer Number From The Account Overview Page In Ecomm
    Check If Customer Is On Account Overview Page
    Click On The Personal Data Link
    ${Customer_Number_Ecomm} =  Get The Customer Number
    set suite variable  ${Customer_Number_Ecomm}
    RETURN    ${Customer_Number_Ecomm}

Add Or Update Marketing Preferences For The Contact In Ecomm
    [Arguments]  ${Customer_Data_Dict}
    Check If Customer Is On Account Overview Page
    Click On The Email Preferences Link
    #Click On The Preference Customizations Link
    Subscribe Or Unsunscribe To General Marketing OptIn  ${Customer_Data_Dict['EmailOptIn']}
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
        TRY
           Subscribe Or Unsunscribe To PPR OptIn  ${Customer_Data_Dict['PPRMarketingOptIn']}
        EXCEPT
           Log  Account Not Enrolled In PPR
        END
    END
    Click On The Save Marketing Preferences Button
    Sleep  10 s
    Navigate To The Account Overview Page
    #Click On The Personal Data Link

Get The Marketing Marketing Preferences Values From Ecomm
    Click On The Email Preferences Link
    ${Email_OptIn_Checkbox}    Get WebElement    ${Customer_MarketingPreferences_GeneralOptIn_CheckBox}
    ${PPR_OptIn_CheckBox}    Get WebElement    ${Customer_MarketingPreferences_PPROptIn_CheckBox}

    TRY
         ${Email_OptIn_Value} =    Run Keyword And Return Status    Checkbox Should Be Selected    ${Email_OptIn_Checkbox}
         ${PPR_Marketing_OptIn_Value} =    Run Keyword And Return Status    Checkbox Should Be Selected    ${PPR_OptIn_CheckBox}
    EXCEPT
        Log  message
    FINALLY
        Log  ${Email_OptIn_Value}
        Log  ${PPR_Marketing_OptIn_Value}
        Capture Page Screenshot  Marketing_Preferences_Ecomm.png
    END

Validate The Marketing Preferences In Ecomm
    [Arguments]  ${Customer_Email_Preferences_Dict}
    #Log  Pass
    Click On The Email Preferences Link
    ${Email_OptIn_Checkbox}    Get WebElement    ${Customer_MarketingPreferences_GeneralOptIn_CheckBox}
    ${PPR_OptIn_CheckBox}    Get WebElement    ${Customer_MarketingPreferences_PPROptIn_CheckBox}
    
    TRY
         ${Email_OptIn_Value} =    Run Keyword And Return Status    Checkbox Should Be Selected    ${Email_OptIn_Checkbox}
         ${PPR_Marketing_OptIn_Value} =    Run Keyword And Return Status    Checkbox Should Be Selected    ${PPR_OptIn_CheckBox}
    EXCEPT
        Log  message
    FINALLY
        Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Email_OptIn_Value}    False  ignore_case=True
        Run Keyword And Continue On Failure    Should Be Equal As Strings    ${PPR_Marketing_OptIn_Value}    False  ignore_case=True
        Capture Page Screenshot  Marketing_Preferences_Ecomm_1.png
    END

Get The EmailOptIn Value From Ecomm Preferences
    [Documentation]  Returns The Email Opt In Value From Ecomm Marketing Preferences
    Click On The Email Preferences Link
    ${Email_OptIn_Checkbox}    Get WebElement    ${Customer_MarketingPreferences_GeneralOptIn_CheckBox}

    TRY
         ${Email_OptIn_Value} =    Run Keyword And Return Status    Checkbox Should Be Selected    ${Email_OptIn_Checkbox}
    EXCEPT
        Log  message
    FINALLY
        Capture Page Screenshot  Email_OptIn_Screen.png
    END
    RETURN  ${Email_OptIn_Value}


Logout From Ecomm

    AccountOverviewPage.Click On My Account
    Sleep    5 s
    Click On Logout
    #Verify Ecomm Login Page Is Displayed
    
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
    #Open The Staging Ecomm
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

Register A Customer In Ecomm Through Newsletter Signup
    [Arguments]  ${Customer_Data_Dict}
    [Documentation]  Register Customer Through Newsletter Signup
    #Open The Staging Ecomm
    HomePage.Scroll To Newsletter Signup
    HomePage.Enter The FirstName In The Newsletter Signup  ${Customer_Data_Dict['FirstName']}

    HomePage.Enter The LastName In The Newsletter Signup  ${Customer_Data_Dict['LastName']}
    HomePage.Enter The Email In The Newsletter Signup   ${Customer_Data_Dict['Email']}
    Run Keyword If  '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
                    ...  HomePage.Select Customer Type In The Newsletter Signup As Homeowner

    Run Keyword If  '${Customer_Data_Dict['CustomerType']}' == 'Pro'
                    ...  HomePage.Select Customer Type In The Newsletter Signup As Pro

    HomePage.Click SignUp Button
    HomePage.Verify Customer Signed Up Successfully
    Sleep    10 s

Register A Customer In Ecomm Through Catalog Request
   [Documentation]  Register Customer As Homeowner Through Catalog Request
   [Arguments]  ${Customer_Data_Dict}
   #Open The Staging Ecomm

   HomePage.Scroll To Newsletter Signup
   HomePage.Click On The Request Catalog Link
   CatalogPage.Enter Customer First Name  ${Customer_Data_Dict['FirstName']}
   CatalogPage.Enter Customer Last Name   ${Customer_Data_Dict['LastName']}
   CatalogPage.Enter Customer Address 1   ${Customer_Data_Dict['Address1']}
   CatalogPage.Enter Customer City        ${Customer_Data_Dict['City']}
   CatalogPage.Enter Customer State       ${Customer_Data_Dict['State']}
   CatalogPage.Enter Customer Zipcode     ${Customer_Data_Dict['Zipcode']}
   CatalogPage.Enter Customer Email       ${Customer_Data_Dict['Email']}
   CatalogPage.Enter Customer PhoneNumber  ${Customer_Data_Dict['PhoneNumber']}
   IF    '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
       CatalogPage.Click On The Homeowner Radio Btn
   ELSE
       CatalogPage.Click On The Pro Radio Btn
       CatalogPage.Enter Customer CompanyName    ${Customer_Data_Dict['CompanyName']}
       CatalogPage.Enter Customer ProSubtype    ${Customer_Data_Dict['ProSubType']}


   END

   IF    '${Customer_Data_Dict['EmailOptIn']}' == 'True'
       CatalogPage.Click Email OptIn For The Customer
   ELSE
       CatalogPage.Uncheck Email OptIn For The Customer
   END
   CatalogPage.Click Request Catalog Button
   CatalogPage.Verify Registration Successfull
   Sleep    30 seconds



Validate The Checkout Page In Ecomm
    [Arguments]  ${Checkout_URL}  ${Quote_Details_Dict}
    Open The Dev Ecomm
    Go To    ${Checkout_URL}
    Sleep    10 s

    TRY
        Click Link    link:Return To Cart
    EXCEPT
        Log  Already on Checkout Page
    END
    Capture Page Screenshot   ECOMM_CHECOUT_Page.png
    ${Quote_Id_Ecomm_Checkout} =  Get The QuoteID From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_Id_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteId']}  ignore_case=True

    ${Quote_Associate_Ecomm_Checkout} =  Get The Quote Associate From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_Associate_Ecomm_Checkout}   ${Quote_Details_Dict['AssociateName']}  ignore_case=True

    ${Quote_SKUNumber_Ecomm_Checkout} =  Get The SKU Number From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUNumber_Ecomm_Checkout}   ${Quote_Details_Dict['SKUNumber']}  ignore_case=True

    ${Quote_SKUDesc_Ecomm_Checkout} =  Get The SKU Desc From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUDesc_Ecomm_Checkout}   ${Quote_Details_Dict['SKUDescription']}  ignore_case=True

    ${Quote_SKUQty_Ecomm_Checkout} =  Get The SKU Quantity From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUQty_Ecomm_Checkout}   ${Quote_Details_Dict['SKUQuantity']}

    ${Quote_SKUEachPrice_Ecomm_Checkout} =  Get The SKU Each Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUEachPrice_Ecomm_Checkout}   ${Quote_Details_Dict['SKUEachPrice']}

    ${Quote_SKUTotalPrice_Ecomm_Checkout} =  Get The SKU Total Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUTotalPrice_Ecomm_Checkout}   ${Quote_Details_Dict['SKUTotalPrice']}

    ${Quote_SubTotal_Ecomm_Checkout} =  Get The Quote SubTotal From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SubTotal_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteSubTotal']}

    ${Quote_Tax_Ecomm_Checkout} =  Get The Quote Tax From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_Tax_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteTax']}

    ${Quote_GrandTotal_Ecomm_Checkout} =  Get The Quote Grand Total From The Checkout Page
    ${Difference_In_Total} =  Evaluate    ${Quote_Details_Dict['QuoteGrandTotal']} - ${Quote_GrandTotal_Ecomm_Checkout}
    Run Keyword And Continue On Failure    Should Be True    ${Difference_In_Total} < 1

Validate The Shipping Quote Checkout Page In Ecomm
    [Arguments]  ${Checkout_URL}  ${Quote_Details_Dict}
    Open The Staging Ecomm
    Go To    ${Checkout_URL}
    Sleep    5 s
    TRY
        Click Link    link:Return To Cart
        Sleep    10 s
    EXCEPT
        Log  Already on Checkout Page
    END
    Capture Page Screenshot   ECOMM_CHECOUT_Page.png
    ${Quote_Id_Ecomm_Checkout} =  Get The QuoteID From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_Id_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteId']}  ignore_case=True

    ${Quote_Associate_Ecomm_Checkout} =  Get The Quote Associate From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_Associate_Ecomm_Checkout}   ${Quote_Details_Dict['AssociateName']}  ignore_case=True

    ${Quote_SKUNumber_Ecomm_Checkout} =  Get The SKU Number From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUNumber_Ecomm_Checkout}   ${Quote_Details_Dict['SKUNumber']}  ignore_case=True

    ${Quote_SKUDesc_Ecomm_Checkout} =  Get The SKU Desc From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUDesc_Ecomm_Checkout}   ${Quote_Details_Dict['SKUDescription']}  ignore_case=True

    ${Quote_SKUQty_Ecomm_Checkout} =  Get The SKU Quantity From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUQty_Ecomm_Checkout}   ${Quote_Details_Dict['SKUQuantity']}

    ${Quote_SKUEachPrice_Ecomm_Checkout} =  Get The SKU Each Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUEachPrice_Ecomm_Checkout}   ${Quote_Details_Dict['SKUEachPrice']}

    ${Quote_SKUTotalPrice_Ecomm_Checkout} =  Get The SKU Total Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUTotalPrice_Ecomm_Checkout}   ${Quote_Details_Dict['SKUTotalPrice']}

    ${Quote_SubTotal_Ecomm_Checkout} =  Get The Quote SubTotal From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SubTotal_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteSubTotal']}

    ${Quote_Tax_Ecomm_Checkout} =  Get The Quote Tax From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_Tax_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteTax']}

    ${Quote_Shipping_Tax_Ecomm_Checkout} =  Get The Quote Shipping Tax From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_Shipping_Tax_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteShippingTax']}

    ${Quote_GrandTotal_Ecomm_Checkout} =  Get The Quote Grand Total From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_GrandTotal_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteGrandTotal']}


Validate The Multi Sku Checkout Page In Ecomm
    [Arguments]  ${Checkout_URL}  ${Quote_Details_Dict}
    Open The Staging Ecomm
    Go To    ${Checkout_URL}
    Sleep    10 s
    TRY
        Click Link    link:Return To Cart
    EXCEPT
        Log  Already on Checkout Page
    END

    Capture Page Screenshot   ECOMM_CHECOUT_Page.png
    ${Quote_Id_Ecomm_Checkout} =  Get The QuoteID From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_Id_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteId']}  ignore_case=True

    ${Quote_Associate_Ecomm_Checkout} =  Get The Quote Associate From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_Associate_Ecomm_Checkout}   ${Quote_Details_Dict['AssociateName']}  ignore_case=True

    ${Quote_SKUNumber_Ecomm_Checkout} =  Get The SKU Number From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUNumber_Ecomm_Checkout}   ${Quote_Details_Dict['SKUNumber']}  ignore_case=True

    ${Quote_SKUDesc_Ecomm_Checkout} =  Get The SKU Desc From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUDesc_Ecomm_Checkout}   ${Quote_Details_Dict['SKUDescription']}  ignore_case=True

    ${Quote_SKUQty_Ecomm_Checkout} =  Get The SKU Quantity From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUQty_Ecomm_Checkout}   ${Quote_Details_Dict['SKUQuantity']}

    ${Quote_SKUEachPrice_Ecomm_Checkout} =  Get The SKU Each Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUEachPrice_Ecomm_Checkout}   ${Quote_Details_Dict['SKUEachPrice']}

    ${Quote_SKUTotalPrice_Ecomm_Checkout} =  Get The SKU Total Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUTotalPrice_Ecomm_Checkout}   ${Quote_Details_Dict['SKUTotalPrice']}

    ${Quote_SubTotal_Ecomm_Checkout} =  Get The Quote SubTotal From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SubTotal_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteSubTotal']}

    ${Quote_Tax_Ecomm_Checkout} =  Get The Quote Tax From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_Tax_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteTax']}

    ${Quote_GrandTotal_Ecomm_Checkout} =  Get The Quote Grand Total From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_GrandTotal_Ecomm_Checkout}   ${Quote_Details_Dict['QuoteGrandTotal']}

    ${Quote_SKUNumber2_Ecomm_Checkout} =  Get The Second SKU Number From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUNumber2_Ecomm_Checkout}   ${Quote_Details_Dict['SKUNumber2']}  ignore_case=True

    ${Quote_SKUDesc2_Ecomm_Checkout} =  Get The Second SKU Desc From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Quote_SKUDesc2_Ecomm_Checkout}   ${Quote_Details_Dict['SKUDescription2']}  ignore_case=True

    ${Quote_SKUQty2_Ecomm_Checkout} =  Get The Second SKU Quantity From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUQty2_Ecomm_Checkout}   ${Quote_Details_Dict['SKUQuantity2']}

    ${Quote_SKUEachPrice2_Ecomm_Checkout} =  Get The Second SKU Each Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUEachPrice2_Ecomm_Checkout}   ${Quote_Details_Dict['SKUEachPrice2']}

    ${Quote_SKUTotalPrice2_Ecomm_Checkout} =  Get The Second SKU Total Price From The Checkout Page
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${Quote_SKUTotalPrice2_Ecomm_Checkout}   ${Quote_Details_Dict['SKUTotalPrice2']}


Register A Customer In Ecomm Through Contact Us Form
    [Arguments]  ${Customer_Data_Dict}
    HomePage.Scroll To Newsletter Signup
    HomePage.Click On The Contact Us Form Link
    Enter Customer First Name On Contact Form  ${Customer_Data_Dict['FirstName']}
    Enter Customer Last Name On Contact Form  ${Customer_Data_Dict['LastName']}
    Enter Customer Email On Contact Form  ${Customer_Data_Dict['Email']}
    Enter Customer PhoneNumber On Contact Form  ${Customer_Data_Dict['PhoneNumber']}
    Enter Reason For Contact On Contact Form  ${Customer_Data_Dict['Reason']}
    Enter Subject On Contact Form  ${Customer_Data_Dict['Subject']}
    Enter Comments On Contact Form  ${Customer_Data_Dict['Comments']}
    Click Submit Button On Contact Form

Change The Store On The Account
    [Arguments]  ${Store_Name}  ${Store_Number}

    TRY
       Click Element    css=.b-store_finder-control
       Sleep    3 s
    EXCEPT
        Press Keys  NONE   ESC
        Click Element    css=.b-store_finder-control
        Sleep    3 s
    END
    ${Store_Name_App} =  Get Element Attribute    css=.m-default .b-store_details-name  innerHTML
    ${Store_Name_App} =  Strip String  ${Store_Name_App}
    IF    '${Store_Name_App}' == '${Store_Name}'
         Press Keys   NONE   ESC
    ELSE
        #Click Element    css=.b-store_finder-control  css=.b-store_details-find_text
        Click Element    css=.b-store_details-find_text
        Click Element    id=dwfrm_storeLocator_search
        Input Text    id=dwfrm_storeLocator_search    ${Store_Number}
        Click Element    xpath=//button[@name='search']
        Sleep    5 s
        IF  '${Store_Number}' == '30144'
            Click Element  xpath=//div[@id='106']/div/div/div[2]/button
        END
        IF  '${Store_Number}' == '30076'
            Click Element  xpath=//div[@id='130']/div/div/div[2]/button
        END
        Sleep    9 s
    END

Validate The Store Details In Ecomm
    [Arguments]  ${Store_details_Dict}
    Log  Starting
    Open The Ecomm Store URL  ${Store_details_Dict['StoreNumber']}
    Sleep    5 s
    ${Store_Address_Ecomm} =  Get The Store Address From The Ecomm Store Page
    Run Keyword And Continue On Failure    Should Contain  ${Store_Address_Ecomm}  ${Store_details_Dict['Address']}  ignore_case=True

    ${Store_PhoneNumber_Ecomm} =  Get The Store Phone Number From The Ecomm Store Page
    ${Store_PhoneNumber_Ecomm_Actual} =	Get Substring	${Store_PhoneNumber_Ecomm}	 -4
    ${PhoneNumber_Store_LastFour_SF} =	Get Substring	${Store_details_Dict['PhoneNumber']}	 -4
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Store_PhoneNumber_Ecomm_Actual}    ${PhoneNumber_Store_LastFour_SF}  ignore_case=True

    ${Store_Manager_Ecomm} =  Get The Store Manager From The Ecomm Store Page
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Store_Manager_Ecomm}    ${Store_details_Dict['CEM']}  ignore_case=True
    Click On See Store Hours
    Validate The Store Hours  ${Store_details_Dict['StoreHoursOpen']}  ${Store_details_Dict['StoreHoursClose']}
    Validate The Store Pickup Hours  ${Store_details_Dict['PickupHoursOpen']}  ${Store_details_Dict['PickupHoursClose']}
    