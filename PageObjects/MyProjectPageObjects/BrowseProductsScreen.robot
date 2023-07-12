*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browseProductInput}    carson
${transitionSKU}    100248327

*** Keywords ***
Verify Browse Products screen
    Wait Until Element Is Visible    //ion-title[contains(text(),'Browse Products')]
    Log    User has navigated to the Browse Products screen
    Sleep    1

Search for a product
    Input Text    //ion-title[contains(text(),'Browse Products')]//following::input[@type='search']    ${browseProductInput}
    Log    User searched for product
    Sleep    1

Search for a product With SKU
    [Arguments]  ${Sku_Number}
    Input Text    //ion-title[contains(text(),'Browse Products')]//following::input[@type='search']    ${Sku_Number}
    Log    User searched for product
    Sleep    1

Click Search Result
    Sleep    3 s
    ${Search_Button_Icon}    Get WebElement    //*[@id="search-bar"]/div/ion-icon
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Search_Button_Icon}

    #Click Element    //*[@id="search-bar"]/div/ion-icon

    Wait Until Element Is Visible    //ion-col[@id='products-column-0']
    Sleep    1
    Click Element    //ion-col[@id='products-column-0']
    Sleep   5

Search for Transition SKU
    Input text  //ion-title[contains(text(),'Browse Products')]//following::input[@type='search']    ${transitionSKU}
    Log    User has inputted transition SKU
    Sleep     1
