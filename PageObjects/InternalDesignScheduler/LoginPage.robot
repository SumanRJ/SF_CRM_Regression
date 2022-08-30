*** Settings ***
Documentation    All Objects Related To The Internal Designer Login Page Are Located Here
Library               SeleniumLibrary
Library               String

*** Variables ***
${InternalDS_Login_Link}              LoginBtn
${InternalDS_Login_Form}               css:div[class='modal-body ng-scope']
${InternalDS_Username_Field_Text}         LoginUsernameInput
${InternalDS_Password_Field_Text}          LoginPasswordInput
${InternalDS_Login_Btn}               LoginModalLoginBtn

*** Keywords ***

Click on Internal Designer Schedular login link
    Click Button        ${InternalDS_Login_Link}
    Sleep    5s

Wait until the login form is displayed
    Wait Until Element Is Visible    ${InternalDS_Login_Form}      10s

Enter the Login Username
    [Arguments]     ${Username}
    Input Text    ${InternalDS_Username_Field_Text}    ${Username}

Enter the Login Password
    [Arguments]     ${Password}
    Input Password    ${InternalDS_Password_Field_Text}    ${Password}

Click on the login button
    Click Button    ${InternalDS_Login_Btn}

Wait Until the login form is gone
    Wait Until Element Is Not Visible    ${InternalDS_Login_Form}