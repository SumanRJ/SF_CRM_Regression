*** Settings ***
Documentation   All The Objects And The Opertions Related To The MyProject Login Screen Are Displayed Here

Library          SeleniumLibrary
Library    String


*** Variables ***
${MyProject_UserName_Text}          xpath://input[@name='username']
${MyProject_Password_Text}          xpath://input[@name='password']
${MyProject_Store_Select}           id:login-store
${MyProject_Login_Button}           xpath://ion-button[@type='submit']

*** Keywords ***

Verify MyProject Login Page Is Displayed
    Wait Until Page Contains Element  ${MyProject_UserName_Text}

Enter MyProject UserName
    [Arguments]  ${Username}
    Input Text    ${MyProject_UserName_Text}    ${Username}
    Sleep    3 s

Enter MyProject Password
    [Arguments]  ${Password}
    Input Password    ${MyProject_Password_Text}    ${Password}
    Sleep    3 s

Enter MyProject Store
    [Arguments]  ${Store}
    #Wait Until Element Is Enabled    ${MyProject_Store_Select}  timeout=5 seconds
    #${Select_Store_Input}    Get WebElement           ${MyProject_Store_Select}
    #Execute Javascript    arguments[0].value = ${Store};     ARGUMENTS    ${Select_Store_Input}
    #Sleep    2 s
    #Select From List By Value    ${MyProject_Store_Select}  ${Store}
    ${Store_Select_Count} =  SeleniumLibrary.Get Element Count    (//div[contains(text(),'store')])[1]
    IF    ${Store_Select_Count} == 1
          Click Element    (//div[contains(text(),'store')])[1]
          Sleep    3 s
          Click Element    (//div[contains(text(),'${Store}')])[1]
          Sleep    3 s
    ELSE
         ${Store_list} =  Split String  ${Store}  ${SPACE}
         ${Store_Num} =  Set Variable   ${Store_list}[0]
         Input Text    css=#login-store-text-input > .native-input    ${Store_Num}
    END


Click MyProject Login Button
    Click Element    ${MyProject_Login_Button}
    #${Login_Btn}    Get WebElement           ${MyProject_Login_Button}
    #Execute Javascript    arguments[0].click;     ARGUMENTS    ${Login_Btn}

    sleep  5 seconds
    Press Keys    None    ESC
    Wait Until Page Contains Element  //*[@id="main"]/div/ion-content/ion-grid/ion-row[4]/ion-col/ion-button  timeout=10 seconds
    #Sleep    30 seconds