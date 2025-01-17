*** Settings ***
Library    SeleniumLibrary

*** Variables ***

*** Keywords ***
Verify Create New Project Screen
    Wait Until Element Is Visible    //ion-title[contains(text(),'Create New Project')]
    Sleep    1
    Log    User has navigated to the create new project screen

Click Add Rooms and Areas button
    Scroll Element Into View    //ion-button[@id='add-rooms-and-areas-button']
    Sleep    1
    Click Element    //ion-button[@id='add-rooms-and-areas-button']
    Sleep    1

Verify Room and Areas Modal
    Wait Until Element Is Visible    //div[@class='custom-modal']
    Sleep    1

Click the Kitchen Room
    Click Element    //ion-label[contains(text(),'Kitchen')]
    Sleep    1

Click Add Room Link
    Click Element   //ion-router-link/p[contains(text(),'ADD ROOM')]

Click the Living Room
    Click Element    //ion-label[contains(text(),'Living Room')]
    Sleep    1

Click the Floor Area
    Wait Until Element Is Visible    (//ion-label[contains(text(),'Floor')])[1]
    Sleep    1
    Click Element    (//ion-label[contains(text(),'Floor')])[1]
    Sleep    1
    Scroll Element Into View    //p[contains(text(),'ADD AREA')]
    Sleep    1

Click Save New Project
    Scroll Element Into View    //ion-button[@id='save-project-button']
    Sleep    1
    Click Element    //ion-button[@id='save-project-button']
    Sleep    1

Click the Second Floor Area
    Click Element  (//ion-label[contains(text(),'Floor')])[3]