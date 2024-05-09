*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***

*** Keywords ***
Enter Stakeholder First Name
    [Arguments]  ${FirstName}
    Input Text    css=#stakeholder-firstname > .native-input    ${FirstName}

Enter Stakeholder Last Name
    [Arguments]  ${LastName}
    Input Text    css=#stakeholder-lastname > .native-input    ${LastName}

Enter Stakeholder Email
    [Arguments]  ${Email}
    Input Text    css=#stakeholder-email > .native-input    ${Email}

Enter Stakeholder Phone Number
    [Arguments]  ${PhoneNumber}
    Input Text    css=#stakeholder-phone-number > .native-input    ${PhoneNumber}

Click Submit Button To Register The Stakeholder
    Click Element    xpath=//ion-button[@id='add-stakeholder']
    
Click Remove Pro Button To Delete The Stakeholder
    Click Element    //ion-button[@id="delete-stakeholder"]
    Sleep    5 s