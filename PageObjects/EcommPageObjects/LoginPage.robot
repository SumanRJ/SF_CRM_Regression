*** Settings ***
Documentation    All Objects Related To The Ecomm Login Page Are Located Here
Library               SeleniumLibrary
Library               String

*** Variables ***
${Login_Link}              link:Login
${Email_Field_Text}        xpath:/html/body/div[9]/div/div[2]/div/div[1]/div/div/form/fieldset/div[1]/input[1]
${Login_Password_Text}     xpath://*[@id="dwfrm_login_password"]
${Login_Button}            xpath://*[@id="sendBtn"]

*** Keywords ***

Click On Login Link
    Click Link    ${Login_Link}    
Verify Login Page Is Displayed
    Wait Until Page Contains Element    ${Login_Password_Text} 
    #Wait Until Page Contains    MY ACCOUNT LOGIN    timeout=20 s   
Enter Customer Email
    [Arguments]    ${Customer_Email}   
    Input Text    ${Email_Field_Text}    ${Customer_Email}
Enter Customer Password
    [Arguments]    ${Customer_Password}
    Input Password    ${Login_Password_Text}    ${Customer_Password}    

Click Login Button
    ${Login}    Get WebElement    ${Login_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Login}