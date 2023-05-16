*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${addJobName}   //ion-router-link[@class='quote-project-banner__job-name-link md ion-activatable hydrated']

*** Keywords ***
Verify Quote Screen
    Wait Until Element Is Visible    //ion-title[contains(text(),'Quote')]
    Log    User has navigated to the Quote Overview screen
    Sleep    1

Click Add or Create Customer button
    Click Element    id: add-create-customer-button
    Sleep    1

Click Suspend Quote button
    Scroll Element Into View    id: suspend-quote-button
    Sleep    1
    Click Element   id: suspend-quote-button
    Sleep    5

Click Suspend Confirm button
    Wait Until Element Is Visible     //*[@id="suspend-confirm-button"]
    Click Element   //*[@id="suspend-confirm-button"]
    Sleep    5

Verify Quote has been suspended
    Wait Until Element Is Visible    //h1[contains(text(),'Your quote was suspended successfully.')]
    Sleep    1



Click Add Product button
    Scroll Element Into View    (//span[contains(text(),'Total')])[4]
    Sleep    1
    Click Element    //ion-text[contains(text(),'Add Product')]
    Sleep    1

Click Edit Fulfillment button
    Scroll Element Into View  //*[@id="main"]/div/ion-content/ion-grid/ion-row[8]/ion-col/ion-row[1]/ion-col/div/p/ion-icon[2]
    Click Element    //*[@id="main"]/div/ion-content/ion-grid/ion-row[8]/ion-col/ion-row[1]/ion-col/div/p/ion-icon[2]
    Sleep    1

Click Add Job Name Link
  TRY
      Click Element    ${addJobName}
      Sleep    1
  EXCEPT
       Log    Button not visible

  END

Click Project Link
    Click Element    //ion-router-link[@class='quote-project-banner__project-name-link md ion-activatable hydrated']
    Sleep    1

Click on Copy Quote Button
    Click Element    //ion-router-link[@id='duplicate-quote']
    Sleep    1

Verify that new quote title contains copy
    Wait Until Page Contains Element    //span[contains(text(),'Copy')]
    Sleep    2

Click Estimate Total And Taxes
    #Click Link    partial link:Estimate
    #Click Element    //*[@id="main"]/div/ion-content/ion-grid/ion-row[8]/ion-col/a
    Sleep    4 s
    ${Estimate_Taxes}    Get WebElement    //*[@id="main"]/div/ion-content/ion-grid/ion-row[8]/ion-col/a
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Estimate_Taxes}

Get The OrderId From The Quote Screen
    ${Quote_OrderID} =  Get Text    //*[@id="quote-reference-id"]
    ${Quote_OrderID} =  Strip String  ${Quote_OrderID}
    [Return]  ${Quote_OrderID}

Get The SKU Number From The Quote Screen
    ${SKU_Number_Text} =  Get Text    //*[@id="sku-number"]
    ${SKU_Number_List} =  Split String    ${SKU_Number_Text}  :
    ${SKU_Number} =  Strip String    ${SKU_Number_List}[1]
    [Return]  ${SKU_Number}

Get The Total Price For The SKU On The Quote
    ${Total_Price_SKU} =  Get Text    //*[@id="lineitem-total-price"]
    ${Total_Price_SKU} =  Strip String    ${Total_Price_SKU}
    [Return]  ${Total_Price_SKU}

Get The Price On One Each
    ${Each_Price} =  Get Text    //*[@id="product-price"]
    ${Each_Price} =  Split String    ${Each_Price}  Each
    [Return]  ${Each_Price}[0]

Get The Tax On The Order For the Quote

    #Execute JavaScript    window.document.evaluate("//*[@id="quote-taxes"]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.scrollIntoView(true);
    ${Tax_Total} =  Get Text    //*[@id="quote-taxes"][1]
    [Return]  ${Tax_Total}

Get The Total Price With Tax
    ${Total_With_Tax} =  Get Text    //*[@id="quote-total"][1]
    [Return]  ${Total_With_Tax}