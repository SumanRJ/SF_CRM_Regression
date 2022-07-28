*** Settings ***
Documentation    All Objects Related To The Internal Designer Login Page Are Located Here
Library               SeleniumLibrary
Library               String

*** Variables ***
${Loggin_Link}              LoginBtn
${Login_Form}               css:div[class='modal-body ng-scope']
${Username_Field_Text}         LoginUsernameInput
${Pass_Field_Text}          LoginPasswordInput
${Loggin_Btn}               LoginModalLoginBtn

*** Keywords ***

Click on Internal Designer Schedular login link
    Click Button        ${Loggin_Link}
    Sleep    5s

Wait until the login form is displayed
    Wait Until Element Is Visible    ${Login_Form}      10s

Enter the Login Username
    [Arguments]     ${Username}
    Input Text    ${Username_Field_Text}    ${Username}

Enter the Login Password
    [Arguments]     ${Password}
    Input Password    ${Pass_Field_Text}    ${Password}

Click on the login button
    Click Button    ${Loggin_Btn}

Wait Until the login form is gone
    Wait Until Element Is Not Visible    ${Login_Form}