*** Settings ***
Library    SeleniumLibrary
Resource    QuoteScreen.robot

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
    Scroll Element Into View    //ion-label[contains(text(),'Fulfillments')]
    Sleep    1
    Input Text    //input[@name='eaches']    ${eaches}

Input Quantity  
    [Arguments]  ${quantity}
    Scroll Element Into View    //ion-label[contains(text(),'Fulfillments')]
    Sleep    1
    Input Text    //input[@name='eaches']    ${quantity}

Get The SKU Each Price From The Quote Page
    ${Product_Price} =  Get Element Attribute    //*[@id="product-price"]    innerHTML
    ${SKU_Price} =  Fetch From Left    ${Product_Price}    ${SPACE}Each
    ${SKU_EACH_Price} =  Fetch From Right    ${SKU_Price}    $
    RETURN  ${SKU_EACH_Price}

Input SKU Override Price
    [Arguments]  ${Override_Price}
    Scroll Element Into View    xpath=//ion-segment-button[contains(.,'Product Notes')]
    Sleep    3 s
    Input Text    css=#price-override > .native-input    ${Override_Price}

Click Add to Quote button

    Scroll Element Into View    //ion-button[contains(text(),'Add To Quote')]
    Sleep    3

    ${Add_To_Quote}    Get WebElement    //ion-button[contains(text(),'Add To Quote')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Add_To_Quote}

    #Click Element    //ion-button[contains(text(),'Add To Quote')]
    Sleep    1
    ${Proceed_Button_Count} =  Get Element Count    //*[contains(text(),'Proceed')]
    IF    ${Proceed_Button_Count} == 1
        Click Element    //*[contains(text(),'Proceed')]
    END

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

Select Fulfillment Type As Remote Buy And Select A Different Store
    [Arguments]  ${Zipcode}  ${Store_Number}
    Sleep    3 s
    ${Storage_Buy}    Get WebElement    //ion-radio[@value="PICKUP_LATER"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Storage_Buy}

    Sleep    3 s
    ${Remote_Buy_Link}    Get WebElement    xpath=//*[@id="change-store-link"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Remote_Buy_Link}

    Sleep    3 s
    #Click Element    xpath=//ion-card-content
    Input Text    xpath=//input[@name='zipCode']    ${Zipcode}

    ${Search_Btn}    Get WebElement    xpath=//ion-button[@id='zip-code-search-btn']
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Search_Btn}


    ${Select_store_required}    Get WebElement    xpath=//ion-row[@id='store-card-row-${Store_Number}']/ion-col/div/p
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Select_store_required}
    
    Sleep    3 s
    ${confirm_button}    Get WebElement    xpath=//*[@id="modal-action-button"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${confirm_button}

Select Fulfillment Type As Storage Buy

    Sleep    3 s
    #Click Element    (//ion-radio[@id='undefined'])[3]
    ${Storage_Buy}    Get WebElement    //ion-radio[@value="PICKUP_LATER"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Storage_Buy}

    Sleep    3 s
    #Click Element    xpath=//ion-card-content
    #${Select_Same_store}    Get WebElement    xpath=//ion-card[2]/ion-card-content/div/div/p[2]
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${Select_Same_store}

    #Sleep    3 s
    #${confirm_button}    Get WebElement    xpath=//*[@id="modal-action-button"]
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${confirm_button}

Select Fulfillment Type As Take With
    Sleep    3 s
    ${Take_With}    Get WebElement    xpath=//ion-radio[@value='TAKEWITH']
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Take_With}
    Sleep    3 s

Select Fulfillment Type As Storage Buy For The Second SKU

    Sleep    3 s
    #Click Element    (//ion-radio[@id='undefined'])[3]
    ${Storage_Buy}    Get WebElement    (//ion-radio[@id='undefined'])[3]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Storage_Buy}

    Sleep    3 s

    ${Storage_Buy_Same_Store}    Get WebElement    xpath=//div/ion-list/ion-radio-group/div/ion-item/ion-radio
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Storage_Buy_Same_Store}

    #Click Element    //ion-label[contains(text(),'In-Store Pickup -')]

Select Fulfillment Type As Shipping And Enter The Shipping Address
    [Arguments]  ${Shipping_Data_Dict}

    Sleep    3 s
    #Click Element    (//ion-radio[@id='undefined'])[3]
    ${Shipping}    Get WebElement    xpath=//ion-radio[@value='SHIPPING']
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Shipping}
    Click Next To Enter Shipping Details
    Enter Shipping Address1  ${Shipping_Data_Dict["Address1"]}
    Enter Shipping City  ${Shipping_Data_Dict["City"]}
    Enter Shipping State  ${Shipping_Data_Dict["State"]}
    Enter Shipping Zipcode  ${Shipping_Data_Dict["Zipcode"]}
    Click Next To Enter Shipping Details
    Sleep    9 s
    Click On Save Button To Confirm The Shipping
    Sleep    3 s
    
Click Save And Update button
    Click Element    id=add-product-button
    Sleep    8 s
