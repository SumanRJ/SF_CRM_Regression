*** Settings ***
Documentation    All The Page Objects Related To The CtoConnect Website Are Located Here
Library               SeleniumLibrary


*** Variables ***
${CTO_FirstName_Text}                    //input[contains(@id,'dwfrm_proMarketingSignupForm_firstName')]
${CTO_LastName_Text}                     //input[contains(@id,'dwfrm_proMarketingSignupForm_lastName')]
${CTO_Email_Text}                        //input[contains(@id,'dwfrm_proMarketingSignupForm_email')]
${CTO_Homeowner_RadioButton}             //input[contains(@id,'dwfrm_proMarketingSignupForm_userType_Homeowner')]
${CTO_Pro_RadioButton}                   //input[contains(@id,'dwfrm_proMarketingSignupForm_userType_PRO')]
${CTO_Email_OptIn_Checkbox}              id:signup_optin
${CTO_Next_Button}                       xpath://button[contains(text(), 'Next') and @type='submit']
${CTO_PhoneNumber_Text}                  id:dwfrm_proMarketingSignupForm_phone
${CTO_Password_Text}                     id:create_password
${CTO_Password_ConfirmText}              id:create_confirmPassword
${CTO_Create_Contact_Button}             xpath://button[contains(text(),'Create Account') and @type='submit']
${CTO_Login_Link}                        link:Login
${CTO_PhoneNumber_Create_Text}           id:dwfrm_proMarketingSignupForm_company

*** Keywords ***

Verify Marketing Model App Is Dispalyed
    Wait Until Page Contains Element   ${CTO_Email_Text}   timeout=15 s
    
Enter FirstName
    #${Next}    Get WebElement    ${Next_Button}
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${Next}
    Input Text    ${CTO_FirstName_Text}   ${Cust_First_Name_CtoConnect}

Enter LastName    
    Input Text    ${CTO_LastName_Text}    ${Cust_Last_Name_CtoConnect}

Enter Email  
    Input Text    ${CTO_Email_Text}    ${Cust_Email_Id_CtoConnect}

Select Customer Type As Homeowner
        Wait Until Element Is Enabled  ${CTO_Homeowner_RadioButton}  10 seconds
        ${Ho_Radio_Button}    Get WebElement    ${CTO_Homeowner_RadioButton}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Ho_Radio_Button}

Select Customer Type As Pro
        #Wait Until Element Is Enabled  ${CTO_Pro_RadioButton}  10 seconds
        ${Pro_Radio_Button}    Get WebElement    ${CTO_Pro_RadioButton}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_Radio_Button}
    
ClickEmailOptIn
    ${Email_OptIn}    Get WebElement    ${CTO_Email_OptIn_Checkbox}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Email_OptIn}


Select Pro Subtype From CtoConnect Page
        ${Pro_SubType_Option}    Get WebElement    name=dwfrm_proMarketingSignupForm_proSubtype
        Execute Javascript    arguments[0].value='Property Manager';     ARGUMENTS    ${Pro_SubType_Option}

Select Company Name From CtoConnect Page
    [Arguments]  ${Company_Name}
    Input Text    id:dwfrm_proMarketingSignupForm_company    ${Company_Name}

Click Next To Enter Customer Phone Details
    #Click Button    xpath:/html/body/div[12]/div/div/div/div[1]/div[2]/div/form/div[5]/button
    Sleep    3 seconds
    Click Button    ${CTO_Next_Button}
#    ${Next}    Get WebElement    //button[text()='Next' and @type='submit']
#    Wait Until Element Is Enabled    ${Next}  timeout=20 seconds
#    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Next}
    #Delete All Cookies
    #Set Focus To Element  (//button[contains(text(),'Next')])[1]
    #Click Element    (//button[contains(text(),'Next')])[1]
    #Sleep    30 seconds
    #Press Keys  (//button[contains(text(),'Next')])[1]  RETURN
    #Wait Until Element Is Enabled    ${Next}  timeout=20 seconds
    
Verify Contact Phone Details Page Is Displayed
        Wait Until Page Contains Element   ${CTO_PhoneNumber_Text}
    
Enter Phone    
    Input Text    ${CTO_PhoneNumber_Text}    ${Cust_PhoneNumber_CtoConnect}
    
Enter Password    
    Input Password    ${CTO_Password_Text}    ${Cust_Password_CtoConnect}

Enter Confirm Password    
    Input Password    ${CTO_Password_ConfirmText}    ${Cust_Password_CtoConnect}
    
Click Signup Button On Marketing Model

        ${Signup_Button}    Get WebElement    xpath:/html/body/div[6]/div/div/div/div[1]/form/button
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Signup_Button}

Enter FirstName In CtoConnect
    [Arguments]  ${Cust_FirstName}
    Input Text    ${CTO_FirstName_Text}   ${Cust_FirstName}

Enter LastName In CtoConnect
    [Arguments]  ${Cust_LastName}
    Input Text    ${CTO_LastName_Text}    ${Cust_LastName}

Enter Email In CtoConnect
    [Arguments]  ${Cust_Email}
    Input Text    ${CTO_Email_Text}    ${Cust_Email}

Enter Phone In CtoConnect
    [Arguments]  ${Cust_Phone}
    Input Text    ${CTO_PhoneNumber_Text}    ${Cust_Phone}

Enter Phone For Pro In CtoConnect
    [Arguments]  ${Cust_Phone}
    Input Text    ${CTO_PhoneNumber_Create_Text}    ${Cust_Phone}

Enter Password In CtoConnect
    [Arguments]  ${Cust_Password}
    Input Password    ${CTO_Password_Text}    ${Cust_Password}

Enter Confirm Password In CtoConnect
    [Arguments]  ${Cust_Password}
    Input Password    ${CTO_Password_ConfirmText}    ${Cust_Password}

Click Close Button On Marketing Model

    ${Close_Button}    Get WebElement    xpath:/html/body/div[6]/div/button
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Close_Button}