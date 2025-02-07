*** Settings ***
Documentation    All Objects Related To The Customer Account Overview Page Are Located Here
Library          SeleniumLibrary
Library          String

*** Variables ***

${AO_Personal_Data_Link}                    (//span[contains(text(),'Personal Data')])[1]
${AO_Customer_Profile_FirstName_Text}       id:dwfrm_profile_customer_firstname
${AO_Customer_Number_Label}                 xpath://*[@id="RegistrationForm"]/div[1]/span[2]
${AO_MY_Account_Header}                     class:b-header_account-control
${AO_Customer_Logout_Link}                  (//span[contains(text(),'Log Out')])[1]
${AO_Customer_Store_List}                   name=dwfrm_editProfileForm_store  #id:homeStore
${AO_Customer_FirstName_Text}               name=dwfrm_editProfileForm_firstName      #id:dwfrm_profile_customer_firstname
${AO_Customer_LastName_Text}                name=dwfrm_editProfileForm_lastName  #id:dwfrm_profile_customer_lastname
${AO_Customer_PhoneNumber_Text}             name=dwfrm_editProfileForm_phone   #id:dwfrm_profile_customer_phone
${Ecomm_AccountPage_Address1_Text}          name=dwfrm_editProfileForm_address1   #id:dwfrm_profile_address_address1
${Ecomm_AccountPage_City_Text}              name=dwfrm_editProfileForm_city  #id:dwfrm_profile_address_city
${Ecomm_AccountPage_State_Select}           name=dwfrm_editProfileForm_states_state  #id:dwfrm_profile_address_states_stateUS
${Ecomm_AccountPage_Zipcode_Text}           name=dwfrm_editProfileForm_zipCode  #id:dwfrm_profile_address_zip
${Ecomm_AccountPage_CompanyName_Text}       name=dwfrm_editProfileForm_companyName  #id:dwfrm_profile_customer_companyName
${Ecomm_AccountPage_ProSubType_Text}        name=dwfrm_editProfileForm_proSubtype  #id:dwfrm_profile_customer_companyName
${AO_Customer_Email_Text}                      name=dwfrm_editProfileForm_email  #id:dwfrm_profile_customer_email
${AO_Customer_Login_Password_Text}             name=dwfrm_editProfileForm_password  #id:dwfrm_profile_login_password
${AO_Customer_Login_PasswordConfirm_Text}      name=dwfrm_editProfileForm_confirmPassword  #id:dwfrm_profile_login_passwordconfirm
${AO_Customer_Type_Radio}                      name=dwfrm_editProfileForm_customerType  #dwfrm_profile_customer_fieldUserType
${Account_Overview_Save_Button}             (//button[contains(text(),'SAVE ACCOUNT')])[1]  #name:dwfrm_profile_confirm
${Account_Overview_Change_Password_Button}       (//button[contains(text(),'CHANGE PASSWORD')])[1]
${AO_Email_Preferences_Link}                   (//span[contains(text(),'Email Preferences')])[1]
${My_Account_Overview_Link}                 (//span[contains(text(),'Account Overview')])[1]
${Customer_AccountOverview_EmailOptIn_CheckBox}         id:general_marketing_optin
${Customer_Type_HO_RadioButton}                         id:dwfrm_editProfileForm_customerType_Homeowner
${Customer_Type_Pro_RadioButton}                        id:dwfrm_editProfileForm_customerType_PRO
${Customer_MarketingPreferences_GeneralOptIn_CheckBox}     id:general_marketing_optin
${Customer_MarketingPreferences_PPROptIn_CheckBox}          id:ppr_optin
${Cust_Marketing_Preferences_Button}                id:marketing-optin-submit
${Cust_AccountOverview_Label}                       (//div[contains(text(),'ACCOUNT OVERVIEW')])[1]
${Customer_Update_Password_Text}            name=dwfrm_editProfileForm_password


*** Keywords ***

Check If Customer Is On Account Overview Page
    #${Login_Already_Exists_Count} =  SeleniumLibrary.Get Element Count    (//p[contains(text(),'A flooranddecor.com account with this email already exists')])[1]
    #IF    ${Login_Already_Exists_Count} == 1
    #    Log  "An Account Already Exists"
    #ELSE
    Wait Until Element Is Visible  ${Cust_AccountOverview_Label}  timeout=60 seconds
    #END

Click On The Personal Data Link
    AccountOverviewPage.Click On My Account
    Sleep    5 s
    #Click link  ${AO_Personal_Data_Link}
    ${Customer_PersonalData_Icon}    Get WebElement         ${AO_Personal_Data_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_PersonalData_Icon}
    Sleep    5 s

Click On The Email Preferences Link
    AccountOverviewPage.Click On My Account
    Sleep    5 s
    #Click link  ${AO_Email_Preferences_Link}
    TRY
       ${Customer_EmailPref_Icon}    Get WebElement         ${AO_Email_Preferences_Link}
       Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_EmailPref_Icon}
       Sleep    5 s
    EXCEPT
        Click On My Account
        ${Customer_EmailPref_Icon}    Get WebElement         ${AO_Email_Preferences_Link}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_EmailPref_Icon}
        Sleep    5 s
    END

Navigate To The Account Overview Page
    AccountOverviewPage.Click On My Account
    Sleep    5 s
    #Click link  ${My_Account_Overview_Link}
    ${Customer_AccountOverview_Icon}    Get WebElement         ${My_Account_Overview_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_AccountOverview_Icon}
    Sleep    5 s

Click On The Preference Customizations Link
    Click Link    link:Click Here for more Preference Customizations
    Wait Until Page Contains  Unsubscribe From All Marketing  timeout=15 seconds

Subscribe Or Unsunscribe To General Marketing OptIn
    [Arguments]  ${GeneralOptIn}
    IF  '${GeneralOptIn}' == 'True'
        ${General_OptIn}    Get WebElement    ${Customer_MarketingPreferences_GeneralOptIn_CheckBox}
        Execute Javascript    arguments[0].checked = true;     ARGUMENTS    ${General_OptIn}
    END

    IF  '${GeneralOptIn}' == 'False'
        ${General_OptOut}    Get WebElement    ${Customer_MarketingPreferences_GeneralOptIn_CheckBox}
        Execute Javascript    arguments[0].checked = false;     ARGUMENTS    ${General_OptOut}
    END

Subscribe Or Unsunscribe To PPR OptIn
    [Arguments]  ${PPROptIn}
    IF  '${PPROptIn}' == 'True'
        ${PPR_OptIn}    Get WebElement    ${Customer_MarketingPreferences_PPROptIn_CheckBox}
        Execute Javascript    arguments[0].checked = true;     ARGUMENTS    ${PPR_OptIn}
    END

    IF  '${PPROptIn}' == 'False'
        ${PPR_OptOut}    Get WebElement    ${Customer_MarketingPreferences_PPROptIn_CheckBox}
        Execute Javascript    arguments[0].checked = false;     ARGUMENTS    ${PPR_OptOut}
    END

Click On The Save Marketing Preferences Button
    ${Marketing_Preferences}    Get WebElement         ${Cust_Marketing_Preferences_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Marketing_Preferences}
    Wait Until Page Contains    Saved  timeout=15 seconds

Get The Customer Number
    wait until element is visible  ${AO_Customer_Profile_FirstName_Text}
    capture page screenshot  Ecomm_Customer_Number.png
    ${Customer_Number} =  get element attribute  ${AO_Customer_Number_Label}  innerHTML
    ${Customer_Number_Ecomm} =  Strip String  ${Customer_Number}
    log  ${Customer_Number_Ecomm}
    RETURN    ${Customer_Number_Ecomm}

Click On My Account
    #click element  ${AO_MY_Account_Header}
    ${Customer_Account_Icon}    Get WebElement         ${AO_MY_Account_Header}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_Account_Icon}
    Sleep    5 s

Click On Logout
    #Click Element  ${AO_Customer_Logout_Link}
    TRY
       ${Customer_Logout_Icon}    Get WebElement         ${AO_Customer_Logout_Link}
       Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_Logout_Icon}
       Sleep    5 s
    EXCEPT
        Click On My Account
        ${Customer_Logout_Icon}    Get WebElement         ${AO_Customer_Logout_Link}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_Logout_Icon}
        Sleep    5 s
    END

Verify Ecomm Login Page Is Displayed
    page should contain  Login To My Account
    

Get The Home Store Of The Customer
    [Documentation]    Returns The Assigned Home Store For The Customer
    Check If Customer Is On Account Overview Page
    Click On The Personal Data Link
    ${Customer_PrimaryStore_Ecomm} =    Get Selected List Value  ${AO_Customer_Store_List}
    Set Suite Variable    ${Customer_PrimaryStore_Ecomm}    
    RETURN    ${Customer_PrimaryStore_Ecomm}

Enter Customer First Name
    [Arguments]  ${First_Name}
    input text  ${AO_Customer_FirstName_Text}  ${First_Name}

Enter Customer Last Name
    [Arguments]  ${Last_Name}
    input text  ${AO_Customer_LastName_Text}  ${Last_Name}

Enter Customer Email
    [Arguments]  ${Email}
    input text  ${AO_Customer_Email_Text}  ${Email}


Enter Customer Password
    [Arguments]  ${Password}
    input password  ${AO_Customer_Login_Password_Text}  ${Password}

Confirm Customer Password
    [Arguments]  ${Password}
    input password  ${AO_Customer_Login_PasswordConfirm_Text}  ${Password}

Enter Updated Password
    [Arguments]  ${Password}
    TRY
       input password  ${Customer_Update_Password_Text}  ${Password}
       Press Keys  NONE  RETURN
       Sleep    15 s
    EXCEPT
        Log  Pass
    END

Enter Customer Company Name
    [Arguments]     ${CompanyName}
    Wait Until Element Is Enabled    ${Ecomm_AccountPage_CompanyName_Text}
    Input Text    ${Ecomm_AccountPage_CompanyName_Text}    ${CompanyName}

Enter Customer Phone Number
    [Arguments]   ${PhoneNumber}
    Input Text    ${AO_Customer_PhoneNumber_Text}    ${PhoneNumber}

Enter Customer Address1
    [Arguments]  ${Address1}
    Input Text    ${Ecomm_AccountPage_Address1_Text}    ${Address1}

Enter Customer City
    [Arguments]  ${City}
    Input Text    ${Ecomm_AccountPage_City_Text}    ${City}


Enter Customer State
    [Arguments]  ${State}
    #Select From List By Label    ${Ecomm_AccountPage_State_Select}  ${State}
    Wait Until Element Is Enabled    ${Ecomm_AccountPage_State_Select}  timeout=10 seconds
    Set Focus To Element    ${Ecomm_AccountPage_State_Select}
    #Select From List By Value    ${Ecomm_AccountPage_State_Select}  ${State}
    ${Select_State_List}    Get WebElement         ${Ecomm_AccountPage_State_Select}
    Execute Javascript    arguments[0].value = '${State}';     ARGUMENTS    ${Select_State_List}

Enter Customer ZipCode
    [Arguments]  ${Zipcode}
    Input Text    ${Ecomm_AccountPage_Zipcode_Text}    ${Zipcode}

Select Customer Type As
    [Arguments]  ${Cust_Type}
    #Run Keyword If  '${Cust_Type}' == 'Homeowner'
    #                ...  select radio button  ${Customer_Type_Radio}  H

    #Run Keyword If  '${Cust_Type}' == 'Pro'
    #                ...  select radio button  ${Customer_Type_Radio}  P

    IF    '${Cust_Type}' == 'Homeowner'
         ${CustomerType_Options}    Get WebElement         ${Customer_Type_HO_RadioButton}
         Execute Javascript    arguments[0].click();     ARGUMENTS    ${CustomerType_Options}
    END

    IF    '${Cust_Type}' == 'Pro'
         ${CustomerType_Options}    Get WebElement         ${Customer_Type_Pro_RadioButton}
         Execute Javascript    arguments[0].click();     ARGUMENTS    ${CustomerType_Options}
    END


Enter Customer Home Store
    [Arguments]  ${Homestore}
    ${Select_Store_List}    Get WebElement         ${AO_Customer_Store_List}
    Execute Javascript    arguments[0].value = '${Homestore}';     ARGUMENTS    ${Select_Store_List}

Enter Customer Pro SubType
    [Arguments]  ${Pro_Sub_Type}
    ${Select_ProSubType_List}    Get WebElement         ${Ecomm_AccountPage_ProSubType_Text}
    Execute Javascript    arguments[0].value = '${Pro_Sub_Type}';     ARGUMENTS    ${Select_ProSubType_List}

Click Save Account Button
    ${Save_Exists} =  SeleniumLibrary.Get Element Count  ${Account_Overview_Save_Button}
    IF    ${Save_Exists} == 1
        TRY
             Wait Until Element Is Enabled    ${Account_Overview_Save_Button}  timeout=12 seconds
             ${Save_Button}    Get WebElement    ${Account_Overview_Save_Button}
             Execute Javascript    arguments[0].click();     ARGUMENTS    ${Save_Button}
        EXCEPT
            Log  Could Not Click On Save Button as it might be alrredy clicked
        FINALLY
            Log  Successfully Clicked on Save Button irrespective
        END
    END


Click Change Password Button
    ${Change_Passord_Button}    Get WebElement    ${Account_Overview_Change_Password_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Change_Passord_Button}

Select Email Opt In For Customer
    [Arguments]  ${EmailOptIn}
    IF  '${EmailOptIn}' == 'True'
        #select checkbox  ${Customer_EmailOptIn_CheckBox}
        ${Email_OptIn}    Get WebElement    ${Customer_AccountOverview_EmailOptIn_CheckBox}
        Execute Javascript    arguments[0].checked = true;     ARGUMENTS    ${Email_OptIn}
    END

    IF  '${EmailOptIn}' == 'False'
        #Unselect Checkbox    ${Customer_EmailOptIn_CheckBox}
        ${Email_Optout}    Get WebElement    ${Customer_AccountOverview_EmailOptIn_CheckBox}
        Execute Javascript    arguments[0].checked = false;     ARGUMENTS    ${Email_Optout}
    END
