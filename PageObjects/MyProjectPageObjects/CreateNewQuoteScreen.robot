*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Verify Create New Quote screen
    Wait Until Element Is Visible    //ion-title[contains(text(),'Create New Quote')]
    Log    User has navigated to the Create New Quote screen
    Sleep    1

Click on the Create Quote button
    Scroll Element Into View    (//ion-button[contains(text(),'Create Quote')])[1]
    Sleep    1
    Click Element    (//ion-button[contains(text(),'Create Quote')])[1]
    Sleep    1

Click On The Create New Quote Button
    Sleep    1
    Click Element    (//ion-button[contains(text(),'Create New Quote')])[1]
    Sleep    1
