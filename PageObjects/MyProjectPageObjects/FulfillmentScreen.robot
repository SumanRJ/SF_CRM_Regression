*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Verify Fulfillment Screen
    Wait Until Element Is Visible    //ion-title[contains(text(),'Fulfillment')]
    Log    User has navigated to the Quote Overview screen
    Sleep    2

Click Select All link
    Click Element    //ion-router-link[contains(text(),'Select All')]
    Sleep    1

Click Choose Fulfillment for Selected Items dropdown
    #Execute javascript       document.body.style.zoom="80%"
    Wait Until Element Is Visible  //*[@id="quote-fulfillment-select"]
    Execute javascript    document.getElementById('quote-fulfillment-select').click()
    Sleep    5

Click Storage Buy Fulfillment type
    Set Focus To Element    //button[contains(@class,'action-sheet-button') and contains(.//span,'Store Pickup')]
    ${ele}    Get WebElement    //button[contains(@class,'action-sheet-button') and contains(.//span,'Store Pickup')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${ele}
    Sleep  2
    Press Keys  None  ESC
    Sleep    5

Click Take With Fulfillment type
    Set Focus To Element    //button[contains(@class,'action-sheet-button') and contains(.//span,'Take With')]
    ${ele}    Get WebElement    //button[contains(@class,'action-sheet-button') and contains(.//span,'Take With')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${ele}
    Sleep  2
    Press Keys  None  ESC
    Sleep    5

Click Remote Buy Fulfillment type
    Set Focus To Element    //button[contains(@class,'action-sheet-button') and contains(.//span,'Remote Buy')]
    ${ele}    Get WebElement    //button[contains(@class,'action-sheet-button') and contains(.//span,'Remote Buy')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${ele}
    Sleep  2
    Press Keys  None  ESC
    Sleep    5

Click Shipping Fulfillment Type
     Set Focus To Element    //button[contains(@class,'action-sheet-button') and contains(.//span,'Shipping')]
    ${ele}    Get WebElement    //button[contains(@class,'action-sheet-button') and contains(.//span,'Shipping')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${ele}
    Sleep  2
    Press Keys  None  ESC
    Sleep    5

Click Save and Update
    Click Element    //ion-button[@id='quote-fulfillment-save-button']
    Sleep    1