*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${sqft}    100
${width}    5
${lenght}    5
${eaches}    10

*** Keywords ***
Verify Calculate Quantity screen
    Wait Until Element Is Visible    //ion-label[@id='total-boxes-text']
    Log    User has navigated to the Calculate Quantity screen
    Sleep    1

Input square feet
    Input Text    //input[@name='sqft']    ${sqft}
    Sleep    1

Input eaches
    Scroll Element Into View    //ion-label[contains(text(),'fulfillments')]
    Sleep    1
    Input Text    //input[@name='eaches']    ${eaches}

Click Add to Quote button

    Scroll Element Into View    //ion-button[contains(text(),'Add To Quote')]
    Sleep    3

    ${Add_To_Quote}    Get WebElement    //ion-button[contains(text(),'Add To Quote')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Add_To_Quote}

    #Click Element    //ion-button[contains(text(),'Add To Quote')]
    Sleep    1

Click Create New Quote button
    Scroll Element Into View    //ion-button[contains(text(),'Create New Quote')]
    Sleep    1
    Click Element    //ion-button[contains(text(),'Create New Quote')]
    Sleep    1

Verify Transition SKU modal
    Wait Until Element Is Visible    //h2[contains(text(),'Old SKU still has stock!')]
    Log    Modal is displayed
    Sleep    1

Click View Old SKU button
    Click Element    //span[contains(text(),'VIEW OLD SKU')]
    Sleep    1

Verify that user is viewing old SKU
    Wait Until Element Is Visible    //ion-toolbar[@id='new-sku-toolbar']
    Log    User is viewing the Old SKU
    Sleep    2

Click View New SKU button
    Click Element    //ion-button[contains(text(),'VIEW NEW SKU')]
    Sleep    1

Select Fulfillment Type As Instore Pickup And Select A Different Store
    Sleep    3 s
    #Click Element    (//ion-radio[@id='undefined'])[3]
    ${Instore_pickup}    Get WebElement    (//ion-radio[@id='undefined'])[3]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Instore_pickup}

    Sleep    3 s
    #Click Element    xpath=//ion-card-content
    ${Select_first_store}    Get WebElement    xpath=//ion-card[3]/ion-card-content/div/div/p[2]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Select_first_store}
    
    Sleep    3 s
    ${confirm_button}    Get WebElement    xpath=//*[@id="modal-action-button"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${confirm_button}

