*** Settings ***

Library     SeleniumLibrary

*** Variables ***

*** Keywords ***

Input Customer into Search Bar
    [Arguments]  ${Customer_Number}
    Input Text    //input[@aria-label='search text']    ${Customer_Number}
    Sleep    1

Click on Search Result
    Wait Until Element Is Visible    (//ion-label[contains(text(),'customers')]//following::ion-card)[1]
    Sleep     1
    Click Element    (//ion-label[contains(text(),'customers')]//following::ion-card)[1]
    Sleep    1

