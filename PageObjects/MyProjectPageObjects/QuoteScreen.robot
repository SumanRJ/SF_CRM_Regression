*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${addJobName}   //ion-router-link[@class='quote-project-banner__job-name-link md ion-activatable hydrated']

*** Keywords ***

Click On The Quote SKU To Update
    Click Element    xpath=//ion-col/ion-row/ion-col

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
    Scroll Element Into View    (//ion-text[contains(text(),'Add Product')])[1]
    Sleep    1
    #Click Element    //ion-text[contains(text(),'Add Product')]
    Sleep    1
    ${Add_Product}    Get WebElement    //ion-text[contains(text(),'Add Product')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Add_Product}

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
    TRY
       ${Estimate_Taxes}    Get WebElement    //*[@id="main"]/div/ion-content/ion-grid/ion-row[8]/ion-col/a
       Execute Javascript    arguments[0].click();     ARGUMENTS    ${Estimate_Taxes}
    EXCEPT
       ${Estimate_Taxes}    Get WebElement    //*[@id='main']/div/ion-content/ion-grid/ion-row[9]/ion-col/a
       Execute Javascript    arguments[0].click();     ARGUMENTS    ${Estimate_Taxes}
    END
    Sleep    7 s
    
Click Estimate Shipping And Taxes
    Sleep    4 s
    ${Estimate_Shipping_Taxes}    Get WebElement    //*[@id="main"]/div/ion-content/ion-grid/ion-row[8]/ion-col/a
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Estimate_Shipping_Taxes}
    Sleep    7 s

Get The OrderId From The Quote Screen
    ${Quote_OrderID} =  Get Element Attribute    //*[@id="quote-reference-id"]  innerHTML
    ${Quote_OrderID} =  Strip String  ${Quote_OrderID}
    RETURN  ${Quote_OrderID}

Get The ProjectReferenceId From The Quote Screen
    ${Project_RefID} =  Get Element Attribute    //*[@id="project-reference-id"]  innerHTML
    ${Project_RefID} =  Strip String  ${Project_RefID}
    RETURN  ${Project_RefID}


Get The SKU Number From The Quote Screen
    ${SKU_Number_Text} =  Get Element Attribute    //*[@id="sku-number"]  innerHTML
    ${SKU_Number_List} =  Split String    ${SKU_Number_Text}  :
    ${SKU_Number} =  Strip String    ${SKU_Number_List}[1]
    RETURN  ${SKU_Number}

Get The Second SKU Number From The Quote Screen
    ${SKU_Number_Text} =  Get Element Attribute    (//*[@id="sku-number"])[2]  innerHTML
    ${SKU_Number_List} =  Split String    ${SKU_Number_Text}  :
    ${SKU_Number} =  Strip String    ${SKU_Number_List}[1]
    RETURN  ${SKU_Number}

Get The Total Price For The SKU On The Quote
    ${Total_Price_SKU} =  Get Element Attribute    //*[@id="lineitem-total-price"]  innerHTML
    ${Total_Price_SKU} =  Strip String    ${Total_Price_SKU}
    ${Total_Price_SKU_Value} =  Fetch From Right  ${Total_Price_SKU}  $
    RETURN  ${Total_Price_SKU_Value}

Get The Total Price For The Second SKU On The Quote
    ${Total_Price_SKU} =  Get Element Attribute    (//*[@id="lineitem-total-price"])[2]  innerHTML
    ${Total_Price_SKU} =  Strip String    ${Total_Price_SKU}
    ${Total_Price_SKU_Value} =  Fetch From Right  ${Total_Price_SKU}  $
    RETURN  ${Total_Price_SKU_Value}

Get The SKU Price On One Each
    ${Each_Price} =  Get Element Attribute    //*[@id="product-price"]  innerHTML
    ${Each_Price} =  Split String    ${Each_Price}  Each
    ${Each_Price_Value} =  Fetch From Right  ${Each_Price}[0]  $
    RETURN  ${Each_Price_Value}

Get The SKU Qty For The Line Item
    ${SKU_Qty} =  Get Element Attribute    //*[@id="lineitem-quantity"]  innerHTML
    ${SKU_Qty} =  Fetch From Left  ${SKU_Qty}  ${SPACE}EA
    RETURN  ${SKU_Qty}

Get The Second SKU Price On One Each
    ${Each_Price} =  Get Element Attribute    (//*[@id="product-price"])[2]  innerHTML
    ${Each_Price} =  Split String    ${Each_Price}  Each
    ${Each_Price_Value} =  Fetch From Right  ${Each_Price}[0]  $
    RETURN  ${Each_Price_Value}
    #RETURN  ${Each_Price}[0]

Get The Tax On The Order For the Quote

    #Execute JavaScript    window.document.evaluate("//*[@id="quote-taxes"]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.scrollIntoView(true);
    ${Quote_Tax} =  Get Element Attribute    xpath=//span[@id='quote-taxes']  innerHTML
    ${Quote_Tax_Value} =  Fetch From Right  ${Quote_Tax}  $
    RETURN  ${Quote_Tax_Value}

Get The Total Price With Tax For The Quote
    ${Total_With_Tax} =  Get Element Attribute    //*[@id="quote-total"][1]  innerHTML
    ${Total_With_Tax_Value} =  Fetch From Right  ${Total_With_Tax}  $
    RETURN  ${Total_With_Tax_Value}

Get The SubTotal On The Order For the Quote
    ${Quote_SubTotal_String} =  Get Element Attribute  //*[@id="main"]/div/ion-content/ion-grid/ion-row[5]/ion-col/div[4]/span  innerHTML
    ${Quote_SubTotal_List} =  Split String    ${Quote_SubTotal_String}  :
    ${Quote_SubTotal} =  Strip String    ${Quote_SubTotal_List}[1]
    ${Quote_SubTotal_Value} =  Fetch From Right  ${Quote_SubTotal}  $
    RETURN  ${Quote_SubTotal_Value}

Get The Creation Date For the Quote
    ${Quote_CreationDate} =  Get Element Attribute  //*[@id="quote-created-date"]  innerHTML
    RETURN  ${Quote_CreationDate}

Get The Fulfillment Store For The Quote
    ${Quote_Fulfillment_Store_Text} =  Get Element Attribute  xpath=//ion-row[2]/ion-col/div/p  innerHTML
    ${Quote_Fulfillment_Store_Split} =  Split String    ${Quote_Fulfillment_Store_Text}
    RETURN  ${Quote_Fulfillment_Store_Split}[2]

Get The SKU Desc From The Quote Screen
    ${SKU_Description} =  Get Text  //*[@id="product-title"]
    ${SKU_Description} =  Strip String    ${SKU_Description}
    RETURN  ${SKU_Description}

Get The Second SKU Desc From The Quote Screen
    ${SKU_Description} =  Get Element Attribute  (//*[@id="product-title"])[2]  innerHTML
    ${SKU_Description} =  Strip String    ${SKU_Description}
    RETURN  ${SKU_Description}

Get The Shipping Carrier Type For The Quote
    ${Shipping_Carrier} =  Get Element Attribute  css=.base-text-meta:nth-child(2) > .quote-overview__meta--value  innerHTML
    ${Shipping_Carrier} =  Strip String    ${Shipping_Carrier}
    RETURN  ${Shipping_Carrier}

Get The Shipping Address1 For The Quote
    ${Shipping_Address1} =  Get Element Attribute  css=.form__subheading:nth-child(1)  innerHTML
    ${Shipping_Address1} =  Strip String    ${Shipping_Address1}
    RETURN  ${Shipping_Address1}

Get The Shipping Zipcode For The Quote
    ${Shipping_Zipcode} =  Get Element Attribute  css=.form__subheading:nth-child(4)  innerHTML
    ${Shipping_Zipcode} =  Strip String    ${Shipping_Zipcode}
    RETURN  ${Shipping_Zipcode}

Get The Shipping Fullfillment Store
    ${Shipping_Store} =  Get Element Attribute  xpath=//ion-row[2]/ion-col/div/p  innerHTML
    ${Shipping_Store} =  Strip String    ${Shipping_Store}
    ${Shipping_Store_List} =  Split String    ${Shipping_Store}  :
    ${Shipping_Store} =  Fetch From Left    ${Shipping_Store_List}[1]    -
    ${Shipping_Store} =  Strip String    ${Shipping_Store}
    ${Shipping_Store_List} =  Split String    ${Shipping_Store}
    RETURN  ${Shipping_Store_List}[0]

Get The Shipping Tax For The Quote
    ${Quote_Shipping_Tax} =  Get Element Attribute    id=quote-shipping  innerHTML
    ${Quote_Shipping_Tax} =  Fetch From Right  ${Quote_Shipping_Tax}  $
    RETURN  ${Quote_Shipping_Tax}

Add Shipping Address For The Quote
    [Arguments]  ${Shipping_Data_Dict}
    Sleep    5 s
    Click On Add Shipping Address Button
    Click Next To Enter Shipping Details
    Enter Shipping Address1  ${Shipping_Data_Dict["Address1"]}
    Enter Shipping City  ${Shipping_Data_Dict["City"]}
    Enter Shipping State  ${Shipping_Data_Dict["State"]}
    Enter Shipping Zipcode  ${Shipping_Data_Dict["Zipcode"]}
    Click Next To Enter Shipping Details
    Click On Save Button To Confirm The Shipping

Click On Add Shipping Address Button
    Sleep    2 s
    #Click Element    //*[@id="fulfillment-address-error"]
    ${Add_Shipping_Address_Button}    Get WebElement    //*[@id="fulfillment-address-error"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Add_Shipping_Address_Button}

Click Next To Enter Shipping Details
    Sleep    2 s
    Click Element    //*[@id="address-modal-next"]

Enter Shipping Address1
    [Arguments]  ${Address1}
    Sleep    2 s
    Input Text    css=#shipping-address-address1 > .native-input    ${Address1}

Enter Shipping City
    [Arguments]  ${City}
    Sleep    2 s
    Input Text    css=#shipping-address-city > .native-input    ${City}

Enter Shipping State
    [Arguments]  ${State}
    Sleep    2 s
    Input Text    css=#shipping-address-state > .native-input    ${State}

Enter Shipping Zipcode
    [Arguments]  ${Zipcode}
    Sleep    2 s
    Input Text    css=#shipping-address-zip > .native-input    ${Zipcode}
    
Click On Save Button To Confirm The Shipping
    Sleep    2 s
    Click Element    //*[@id="address-modal-save"]

Click On Quotes Tab
    Sleep    2 s
    Click Element    //*[@id="quotes-tab-button"]