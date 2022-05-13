*** Settings ***
Documentation   All The Objects Related To The Welcome Screen Are Located Here
Library    SeleniumLibrary

*** Variables ***


*** Keywords ***

Verify MyProject Welcome Screen
    Wait Until Element Is Visible    //h4[contains(text(),'Hello, ')]
    Log    User has successfully navigated to the Welcome screen
    Sleep    2

Logout Of Myproject
    Click Element    //ion-menu-button[@id='app-menu']
    Sleep    1
    Click Element    //span[contains(text(),'Log Out')]
    Wait Until Element Is Visible    //p[contains(text(),'Are you sure you want to Log Out?')]
    Sleep    1
    Click Element    id: modal-action-button


Click on the Search Customers, Quotes, Projects button
    Click Element    //ion-text[contains(text(),'Search Customers, Quotes, Projects')]
    Log    Search Customer, Quotes, Projects button has been clicked
    Sleep    1

