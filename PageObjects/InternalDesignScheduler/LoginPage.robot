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

Click On Internal Designer Schedular Login Link
    Click Button        ${InternalDS_Login_Link}
    Sleep    5s

Wait Until The Login Form Is Displayed
    Wait Until Element Is Visible    ${InternalDS_Login_Form}      10s

Enter The Login Username
    [Arguments]     ${Username}
    Input Text    ${InternalDS_Username_Field_Text}    ${Username}

Enter The Login Password
    [Arguments]     ${Password}
    Input Password    ${InternalDS_Password_Field_Text}    ${Password}

Click On The Login Button
    Click Button    ${InternalDS_Login_Btn}

Wait Until The Login Form Is Gone
    Wait Until Element Is Not Visible    ${InternalDS_Login_Form}