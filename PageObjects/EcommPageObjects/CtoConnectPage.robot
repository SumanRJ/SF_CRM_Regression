*** Settings ***
Documentation    All The Page Objects Related To The CtoConnect Website Are Located Here
Library               SeleniumLibrary


*** Variables ***
${FirstName_Text}                    id:signup_firstname
${LastName_Text}                     id:signup_lastname
${Email_Text}                        id:signup_email
${Homeowner_RadioButton}             id:signup_homeowner
${Pro_RadioButton}                   id:signup_pro
${Email_OptIn_Checkbox}              id:signup_optin
${Next_Button}                       xpath://button[contains(text(), 'Next') and @type='submit']
${PhoneNumber_Text}                  id:create_phone
${Password_Text}                     id:create_password
${Password_ConfirmText}              id:create_confirmPassword
${Create_Contact_Button}             xpath://button[contains(text(),'Create Account') and @type='submit']
${Login_Link}                        link:Login

*** Keywords ***

Verify Cto Connect App Is Dispalyed`
    Wait Until Page Contains Element   ${FirstName_Text}   error=cto connect app not displayed
    
Enter FirstName
    #${Next}    Get WebElement    ${Next_Button}
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${Next}
    Input Text    ${FirstName_Text}   ${Cust_First_Name_CtoConnect}

Enter LastName    
    Input Text    ${LastName_Text}    ${Cust_Last_Name_CtoConnect}

Enter Email  
    Input Text    ${Email_Text}    ${Cust_Email_Id_CtoConnect}

Select Customer Type As Homeowner
        Wait Until Element Is Enabled  ${Homeowner_RadioButton}  10 seconds
        ${Ho_Radio_Button}    Get WebElement    ${Homeowner_RadioButton}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Ho_Radio_Button}

Select Customer Type As Pro
        Wait Until Element Is Enabled  ${Pro_RadioButton}  10 seconds
        ${Pro_Radio_Button}    Get WebElement    ${Pro_RadioButton}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_Radio_Button}
    
ClickEmailOptIn
    ${Email_OptIn}    Get WebElement    ${Email_OptIn_Checkbox}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Email_OptIn}
    
 
Click Next To Enter Customer Phone Details
    #Click Button    xpath:/html/body/div[12]/div/div/div/div[1]/div[2]/div/form/div[5]/button
    Sleep    3 seconds
    Click Button    ${Next_Button}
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
        Wait Until Page Contains Element   ${PhoneNumber_Text}
    
Enter Phone    
    Input Text    ${PhoneNumber_Text}    ${Cust_PhoneNumber_CtoConnect}
    
Enter Password    
    Input Password    ${Password_Text}    ${Cust_Password_CtoConnect}    

Enter Confirm Password    
    Input Password    ${Password_ConfirmText}    ${Cust_Password_CtoConnect}    
    
Click Submit Button
    click button   ${Create_Contact_Button}
#        ${Submit_Button}    Get WebElement    ${Create_Contact_Button}
#        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Submit_Button}

Enter FirstName In CtoConnect
    [Arguments]  ${Cust_FirstName}
    Input Text    ${FirstName_Text}   ${Cust_FirstName}

Enter LastName In CtoConnect
    [Arguments]  ${Cust_LastName}
    Input Text    ${LastName_Text}    ${Cust_LastName}

Enter Email In CtoConnect
    [Arguments]  ${Cust_Email}
    Input Text    ${Email_Text}    ${Cust_Email}

Enter Phone In CtoConnect
    [Arguments]  ${Cust_Phone}
    Input Text    ${PhoneNumber_Text}    ${Cust_Phone}

Enter Password In CtoConnect
    [Arguments]  ${Cust_Password}
    Input Password    ${Password_Text}    ${Cust_Password}

Enter Confirm Password In CtoConnect
    [Arguments]  ${Cust_Password}
    Input Password    ${Password_ConfirmText}    ${Cust_Password}
