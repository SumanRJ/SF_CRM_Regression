*** Settings ***
Documentation    All Objects Related To The Ecomm Customer Registration Page Are Located Here
Library               SeleniumLibrary
Library               String

*** Variables ***
${MY_Account_Header}                    class:b-header_account-control
${MY_Account_Register_Link}             link:Register
${Customer_FirstName_Text}              name=dwfrm_accountRegistration_firstName  #firstName      #id:dwfrm_profile_customer_firstname
${Customer_LastName_Text}               name=dwfrm_accountRegistration_lastName       #id:dwfrm_profile_customer_lastname
${Customer_Email_Text}                  name=dwfrm_accountRegistration_email          #id:dwfrm_profile_customer_email
${Customer_EmailConfirm_Text}           name=dwfrm_accountRegistration_confirmEmail   #id:dwfrm_profile_customer_emailconfirm
${Customer_Phone_Text}                  name=dwfrm_accountRegistration_phone   #id:dwfrm_profile_customer_emailconfirm

${Customer_Login_Password_Text}         name=dwfrm_accountRegistration_password   #id:dwfrm_profile_login_password
${Customer_Login_PasswordConfirm_Text}  name=dwfrm_accountRegistration_confirmpassword  #id:dwfrm_profile_login_passwordconfirm
${Customer_Type_Radio}                  name=dwfrm_accountRegistration_customerType
${Customer_EmailOptIn_CheckBox}         name=dwfrm_accountRegistration_newsletterOptIn    #id:dwfrm_profile_customer_addtoemaillist
${Customer_Submit_Button}               (//button[contains(text(),'CREATE ACCOUNT')])[1]   #xpath://*[@id="sendBtn"]
${Customer_ProPPROptIn_CheckBox}        name=dwfrm_accountRegistration_pprOptIn  #id:dwfrm_profile_customer_enrollPpr
${Ecomm_RegisterPage_CompanyName_Text}  id:dwfrm_pprenroll_companyName    #id:dwfrm_profile_customer_companyNameMandatory
${Customer_HomeStore_Select}            name=store      #xpath://*[@id="pprStorePicker"]/h3
${Customer_HomeStore_Zipcode_Text}      xpath://*[@id="pprStorePicker"]/div[2]/input
${Customer_HomeStore_Search_Button}     xpath://*[@id="pprStorePicker"]/div[2]/div[2]/button
${First_HomeStore_Link}                 xpath://*[@id="pprStorePicker"]/div[2]/div[3]/div/div[2]/div[1]/h4
${Ecomm_RegisterPage_PhoneNumber_Text}  id:dwfrm_profile_customer_phone
${Ecomm_RegisterPage_State_Select}      name=dwfrm_pprenroll_states_state         #id:dwfrm_profile_address_states_stateUS
${Ecomm_RegisterPage_PPRTerms_Checkbox}  id:dwfrm_pprenroll_pprTerms      #name:dwfrm_profile_customer_acceptPprTerms
${Customer_PPR_Submit_Button}            (//button[contains(text(),'ENROLL')])[1]   #xpath://*[@id="PprEnrollForm"]/div/button
${Ecomm_RegisterPage_Address1_Text}      id:dwfrm_pprenroll_address1      #id:dwfrm_profile_address_address1
${Ecomm_RegisterPage_City_Text}          id:dwfrm_pprenroll_city      #id:dwfrm_profile_address_city
${Ecomm_RegisterPage_Zipcode_Text}       id:dwfrm_pprenroll_postalCode   #id:dwfrm_profile_address_zip
${Ecomm_RegisterPage_Enroll_Button}      (//button[contains(text(),'ENROLL NEW ACCOUNT')])[1]

*** Keywords ***

Click On My Account
    Press Keys   NONE   ESC
    click element  ${MY_Account_Header}

Click On Register
    #click link  ${MY_Account_Register_Link}
    ${Register_Link}    Get WebElement    ${MY_Account_Register_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Register_Link}


Enter Customer First Name
    [Arguments]  ${First_Name}
    input text  ${Customer_FirstName_Text}  ${First_Name}

Enter Customer Last Name
    [Arguments]  ${Last_Name}
    input text  ${Customer_LastName_Text}  ${Last_Name}

Enter Customer Email
    [Arguments]  ${Email}
    input text  ${Customer_Email_Text}  ${Email}

Confirm Customer Email
    [Arguments]  ${Email}
    input text  ${Customer_EmailConfirm_Text}  ${Email}

Enter Customer PhoneNumber
    [Arguments]  ${PhoneNumber}
    Input Text    ${Customer_Phone_Text}    ${PhoneNumber}

Enter Customer Password
    [Arguments]  ${Password}
    input password  ${Customer_Login_Password_Text}  ${Password}

Confirm Customer Password
    [Arguments]  ${Password}
    input password  ${Customer_Login_PasswordConfirm_Text}  ${Password}

Select Customer Type As
    [Arguments]  ${Cust_Type}

    IF  '${Cust_Type}' == 'Homeowner'
        ${Customer_Type_HO}    Get WebElement    id:dwfrm_accountRegistration_customerType_Homeowner
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_Type_HO}
    END

    IF  '${Cust_Type}' == 'Pro'
        ${Customer_Type_Pro}    Get WebElement    id:dwfrm_accountRegistration_customerType_PRO
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Customer_Type_Pro}
    END

Select Customer Pro SubType In Account Registraion Page
    [Arguments]  ${Pro_Sub_Type}
    ${Cust_ProSubType_Option}    Get WebElement    name=dwfrm_accountRegistration_proSubtype
    Execute Javascript    arguments[0].value='${Pro_Sub_Type}';     ARGUMENTS    ${Cust_ProSubType_Option}

Select Customer Company Name In Account Registraion Page
    [Arguments]  ${Company_Name}
    Input Text    name=dwfrm_accountRegistration_companyName    ${Company_Name}

Select Pro Customer Address1 In Account Registraion Page
    [Arguments]  ${Cust_Address1}
    Input Text    id=dwfrm_accountRegistration_address1    ${Cust_Address1}
    
Select Pro Customer City In Account Registraion Page
    [Arguments]  ${Cust_City}
    Input Text    id=dwfrm_accountRegistration_city    ${Cust_City}

Select Pro Customer State In Account Registraion Page
    [Arguments]  ${Cust_State}
    ${Cust_State_ListElement}    Get WebElement    id=dwfrm_accountRegistration_states_state
    Execute Javascript    arguments[0].value='${Cust_State}';     ARGUMENTS    ${Cust_State_ListElement}

Select Pro Customer Zipcode In Account Registraion Page
    [Arguments]  ${Cust_Zipcode}
    Input Text    id=dwfrm_accountRegistration_zipCode    ${Cust_Zipcode}

Select Pro Customer Preferred Store In Account Registraion Page
    [Arguments]  ${Cust_Store}
    ${Cust_Store_ListElement}    Get WebElement    id=dwfrm_accountRegistration_store
    Execute Javascript    arguments[0].value='${Cust_Store}';     ARGUMENTS    ${Cust_Store_ListElement}

Select Email Opt In For Customer
    [Arguments]  ${EmailOptIn}
    #Scroll Element Into View  ${Customer_Type_Radio}
    IF  '${EmailOptIn}' == 'True'
        #select checkbox  ${Customer_EmailOptIn_CheckBox}
        ${Email_OptIn}    Get WebElement    ${Customer_EmailOptIn_CheckBox}
        Execute Javascript    arguments[0].checked = true;     ARGUMENTS    ${Email_OptIn}
    END

    IF  '${EmailOptIn}' == 'False'
        #Unselect Checkbox    ${Customer_EmailOptIn_CheckBox}
        ${Email_Optout}    Get WebElement    ${Customer_EmailOptIn_CheckBox}
        Execute Javascript    arguments[0].checked = false;     ARGUMENTS    ${Email_Optout}
    END

Select Pro PPR Opt In For Customer
    [Arguments]  ${ProPPROptIn}
    IF  '${ProPPROptIn}' == 'True'
        #select checkbox  ${Customer_ProPPROptIn_CheckBox}
        ${Pro_PPR_Opt_In}    Get WebElement    ${Customer_ProPPROptIn_CheckBox}
        Execute Javascript    arguments[0].checked = true;     ARGUMENTS    ${Pro_PPR_Opt_In}
    END
    IF  '${ProPPROptIn}' == 'False'
        #select checkbox  ${Customer_ProPPROptIn_CheckBox}
        ${Pro_PPR_Opt_Out}    Get WebElement    ${Customer_ProPPROptIn_CheckBox}
        Execute Javascript    arguments[0].checked = false;     ARGUMENTS    ${Pro_PPR_Opt_Out}
    END

Enter Customer Company Name
    [Arguments]     ${CompanyName}
    Wait Until Element Is Visible    ${Ecomm_RegisterPage_CompanyName_Text}  timeout=45 seconds
    Input Text    ${Ecomm_RegisterPage_CompanyName_Text}    ${CompanyName}

Enter Customer Home Store
    [Arguments]   ${Zipcode}
    #Click On Home Store Picker Link
    #Enter The Customer HomeStore Zipcode  ${Zipcode}
    #Click The HomeStore Search Button
    #Select The First Home Store From The Search Results
    ${Cust_Homestore_104}    Get WebElement    ${Customer_HomeStore_Select}
    Execute Javascript    arguments[0].value="104";     ARGUMENTS    ${Cust_Homestore_104}


#Enter Customer Phone Number
#    [Arguments]   ${PhoneNumber}
#    Input Text    ${Ecomm_RegisterPage_PhoneNumber_Text}    ${PhoneNumber}

Enter Customer Address1
    [Arguments]  ${Address1}
    Input Text    ${Ecomm_RegisterPage_Address1_Text}    ${Address1}

Enter Customer City
    [Arguments]  ${City}
    Input Text    ${Ecomm_RegisterPage_City_Text}    ${City}


Enter Customer State
    [Arguments]  ${State}
    Sleep    3 s
    #Select From List By Label    ${Ecomm_RegisterPage_State_Select}  ${State}
    ${Cust_State_Texas}    Get WebElement    ${Ecomm_RegisterPage_State_Select}
    Execute Javascript    arguments[0].value='${State}';     ARGUMENTS    ${Cust_State_Texas}

Enter Customer ZipCode
    [Arguments]  ${Zipcode}
    Input Text    ${Ecomm_RegisterPage_Zipcode_Text}    ${Zipcode}


Select PPR Terms And Conditions
    #Select Checkbox    ${Ecomm_RegisterPage_PPRTerms_Checkbox}
    ${PPRTerms_Checkbox}    Get WebElement    ${Ecomm_RegisterPage_PPRTerms_Checkbox}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${PPRTerms_Checkbox}

Click Submit To Register The Customer
    Wait Until Element Is Enabled  ${Customer_Submit_Button}  10 seconds
    ${Submit_Button}    Get WebElement    ${Customer_Submit_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Submit_Button}

Click Submit To Register The Pro Customer In PPR
    Wait Until Element Is Enabled  ${Customer_PPR_Submit_Button}  10 seconds
    ${Submit_Button}    Get WebElement    ${Customer_PPR_Submit_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Submit_Button}
    Sleep    5 seconds

#Click On Home Store Picker Link
#    ${HomeStore_Link}    Get WebElement    ${Customer_HomeStore_Link}
#    Execute Javascript    arguments[0].click();     ARGUMENTS    ${HomeStore_Link}

Enter The Customer HomeStore Zipcode
    [Arguments]  ${Zipcode}
    Input Text    ${Customer_HomeStore_Zipcode_Text}    ${Zipcode}


Click The HomeStore Search Button
    ${Search_Button}    Get WebElement    ${Customer_HomeStore_Search_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Search_Button}

Select The First Home Store From The Search Results
    ${Store_Link}    Get WebElement    ${First_HomeStore_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Store_Link}

Click On Enroll New Account To Enroll The Pro PPR Customer
    Wait Until Element Is Enabled    ${Ecomm_RegisterPage_Enroll_Button}
    #Click Element    ${Ecomm_RegisterPage_Enroll_Button}
    ${PPR_Enroll}    Get WebElement    ${Ecomm_RegisterPage_Enroll_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${PPR_Enroll}

Verify Account Is Enrolled In PPR

    Wait Until Element Is Visible    (//a[contains(text(),'Redeem Points Now')])[1]  timeout=45 seconds
    Run Keyword And Continue On Failure    Page Should Contain    Redeem Points Now