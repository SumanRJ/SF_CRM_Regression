*** Settings ***
Documentation    All Objects Related To The Ecomm Customer Registration Page Are Located Here
Library               SeleniumLibrary
Library               String

*** Variables ***
${MY_Account_Header}                    class:b-header_account-control
${MY_Account_Register_Link}             link:Register
${Customer_FirstName_Text}              id:dwfrm_profile_customer_firstname
${Customer_LastName_Text}               id:dwfrm_profile_customer_lastname
${Customer_Email_Text}                  id:dwfrm_profile_customer_email
${Customer_EmailConfirm_Text}           id:dwfrm_profile_customer_emailconfirm
${Customer_Login_Password_Text}         id:dwfrm_profile_login_password
${Customer_Login_PasswordConfirm_Text}  id:dwfrm_profile_login_passwordconfirm
${Customer_Type_Radio}                  dwfrm_profile_customer_fieldUserType
${Customer_EmailOptIn_CheckBox}         id:dwfrm_profile_customer_addtoemaillist
${Customer_Submit_Button}               xpath://*[@id="sendBtn"]

*** Keywords ***

Click On My Account
    click element  ${MY_Account_Header}

Click On Register
    click link  ${MY_Account_Register_Link}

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

Enter Customer Password
    [Arguments]  ${Password}
    input password  ${Customer_Login_Password_Text}  ${Password}

Confirm Customer Password
    [Arguments]  ${Password}
    input password  ${Customer_Login_PasswordConfirm_Text}  ${Password}

Select Customer Type As
    [Arguments]  ${Cust_Type}
    Run Keyword If  '${Cust_Type}' == 'Homeowner'
                    ...  select radio button  ${Customer_Type_Radio}  H

    Run Keyword If  '${Cust_Type}' == 'Pro'
                    ...  select radio button  ${Customer_Type_Radio}  P


Select Email Opt In For Customer
    [Arguments]  ${EmailOptIn}
    Scroll Element Into View  ${Customer_Type_Radio}
    Run Keyword If  '${EmailOptIn}' == 'True'
                    ...  select checkbox  ${Customer_EmailOptIn_CheckBox}

    Run Keyword If  '${EmailOptIn}' == 'False'
                    ...  Unselect Checkbox    ${Customer_EmailOptIn_CheckBox}


Click Submit To Register The Customer
    Wait Until Element Is Enabled  ${Customer_Submit_Button}  10 seconds
    ${Submit_Button}    Get WebElement    ${Customer_Submit_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Submit_Button}