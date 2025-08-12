*** Settings ***
Documentation    All Objects Related To The Guest Checkout Page Are Located Here
Library               SeleniumLibrary
Library    String

*** Variables ***
${AddTo_Cart_Button}                xpath=//button[@name='dwfrm_addToCart_add']
${View_Cart_Link}                   css=.b-pdp_added-btns_view
${Checkout_Link}                    xpath=(//div[contains(text(),'Checkout')])[1]
${Continue_As_Guest_Button}         xpath=//*[@id="dwfrm_loginGuest_guest"]
${Billing_Details_Button}           xpath=(//button[contains(text(),'next: billing')])[1]
${FirstName_Text}                   id=dwfrm_billingAddressForm_firstName
${LastName_Text}                    id=dwfrm_billingAddressForm_lastName
${Customer_Address1_Text}           id=dwfrm_billingAddressForm_address1
${Customer_City_Text}               id=dwfrm_billingAddressForm_city
${Customer_State_ListValue}         name=dwfrm_billingAddressForm_states_stateBilling
${Customer_Zipcode_Text}            id=dwfrm_billingAddressForm_postalCode
${Customer_PhoneNumber_Checkout_Text}        id=dwfrm_billingAddressForm_phone
${CheckOut_Customer_Email_Text}     xpath://*[@id="dwfrm_billingEmailForm_email"]
${Email_OptIn_Checkbox_Checkout}             id=dwfrm_billingEmailForm_addToEmailList
${Ho_Radio_Btn}                     id=dwfrm_billingEmailForm_fieldUserType_Homeowner
${P_Radio_Btn}                      id=dwfrm_billingEmailForm_fieldUserType_Professional
${Credit_Card_Number}               4012000033330026  #6011000991200035
${Credit_Card_ExpiryMonth}          12
${Credit_Card_ExpiryYear}           2027
${Credit_Card_CVV}                  999

${Credit_Number_Text}               id=dwfrm_creditCard_creditCardFields_cardNumber
${Credit_Owner_Text}                id=dwfrm_creditCard_creditCardFields_cardOwner
${Expiry_Month_ListValue}           name=dwfrm_creditCard_creditCardFields_expirationMonth
${Expiry_Year_ListValue}            name=dwfrm_creditCard_creditCardFields_expirationYear
${Security_Code_Text}               id=dwfrm_creditCard_creditCardFields_securityCode
${Place_Order_Button}               id=dwfrm_billingAddressOptions_next
${Order_Confirmation_Title}         css=.b-checkout_confirmation-title
${Quote_Id_Label_Text}              xpath=(//section/div[2]/div/div/span)[1]
${Quote_Associate_Label_Text}       xpath=(//section/div[2]/div/div/span)[2]
${SKU_Number_Label_Text}            css=.m-sku
${SKU_Desc_Label_Text}              css=.b-store_item-title_link
${SKU_Qty_Label_Text}               xpath=//div[6]/div/div/input
${SKU_Each_Price_Label_Text}        css=.m-price
${SKU_TotalPrice_Label_Text}        css=.b-store_item-subtotal_price
${Quote_SubTotal_Label_Text}        css=.m-subtotal > .b-scs_sidebar-value
${Quote_Tax_Label_Text}             css=.b-scs_sidebar-item:nth-child(4) > .b-scs_sidebar-value
${Quote_GrandTotal_Label_Text}      css=.b-scs_sidebar-total_price
${SKU_2_Number_Label_Text}          css=.b-store_item:nth-child(4) .m-sku
${SKU_2_Desc_Label_Text}            css=.b-store_item:nth-child(4) .b-store_item-title_text
${SKU_2_Qty_Label_Text}             css=.b-store_item:nth-child(4) .b-qty_selector-value
${SKU_2_Each_Price_Label_Text}      css=.b-store_item:nth-child(4) .m-price
${SKU_2_TotalPrice_Label_Text}      css=.b-store_item:nth-child(4) .b-store_item-subtotal_price
${Quote_Shipping_Tax_Label_Text}    css=div.b-scs_sidebar-item.m-dropdown > span.b-scs_sidebar-value

*** Keywords ***
Add The Item To The Cart
    Wait Until Element Is Visible    ${AddTo_Cart_Button}  timeout=45 s

    ${instore_pickup_option}    Get WebElement         id:dwfrm_addToCart_deliveryOption-in-store-pickup
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${instore_pickup_option}
    Sleep    3 s
    ${AddCart_Button}    Get WebElement         ${AddTo_Cart_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${AddCart_Button}
    #Click Button    ${AddTo_Cart_Button}
    Sleep     3 s
    Click Link      ${View_Cart_Link}
    
Checkout The Item And Continue As Guest
    #Click Link    ${Checkout_Link}
    TRY
        ${Checkout_Click}    Get WebElement         ${Checkout_Link}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Checkout_Click}
    EXCEPT
        ${Checkout_Click}    Get WebElement         xpath=(//a[contains(text(),'Checkout')])[1]
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Checkout_Click}
        #Click Link    link:Checkout
    END

    Click Button  ${Continue_As_Guest_Button}

Checkout The Item
    #Click Link    ${Checkout_Link} (//a[contains(text(),'Checkout')])[1]
    TRY
        ${Checkout_Click}    Get WebElement         ${Checkout_Link}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Checkout_Click}
    EXCEPT
        ${Checkout_Click}    Get WebElement         xpath=(//a[contains(text(),'Checkout')])[1]
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Checkout_Click}
        #Click Link    link:Checkout
    END

Click Next To Enter Customer Billing Details
    #Click Button    ${Billing_Details_Button}
    TRY
       ${Billing_Details_Button_Next}    Get WebElement    ${Billing_Details_Button}
       Execute Javascript    arguments[0].click();     ARGUMENTS    ${Billing_Details_Button_Next}
       Sleep     5 s
    EXCEPT
       Log  Move on
    END

    #capture page screenshot  Ecomm_GuestCheckOutHO_CustomerDetails.png

Click Next To Confirm Shipping Details And Enter Customer Billing Details
    Sleep    5 s
    ${Billing_Details_Button_Next}    Get WebElement    id=dwfrm_addressOptions_next
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Billing_Details_Button_Next}

    Sleep    3 s
    ${Use_Address_Button} =  SeleniumLibrary.Get Element Count    //button[contains(text(), "Use This Address")]
    IF    ${Use_Address_Button} == 1
         Click Element    //button[contains(text(), "Use This Address")]
    END

Click On The Pickup Details Button
    Sleep    3 s
    Click Element    (//span[contains(text(),'next: Pickup Details')])[1]
    Sleep    3 s

Enter Purchaser First Name
    [Arguments]  ${Cust_First_Name}
    Input Text    id=dwfrm_purchaserInformation_firstName    ${Cust_First_Name}

Enter Purchaser Last Name
    [Arguments]  ${Cust_Last_Name}
    Input Text    id=dwfrm_purchaserInformation_lastName    ${Cust_Last_Name}

Enter Purchaser Email
    [Arguments]  ${Cust_Email_Id}
    Input Text    id=dwfrm_purchaserInformation_email    ${Cust_Email_Id}

Enter Purchaser Phone Number
    [Arguments]  ${Cust_PhoneNumber}
    Input Text    id=dwfrm_purchaserInformation_phone    ${Cust_PhoneNumber}

Enter Customer FirstName
    [Arguments]  ${Cust_First_Name}
    Input Text    ${FirstName_Text}    ${Cust_First_Name}
    
Enter Customer LastName
    [Arguments]  ${Cust_Last_Name}
    Input Text    ${LastName_Text}    ${Cust_Last_Name}
    
Enter Customer Address1
    [Arguments]  ${Cust_Address1}
    Input Text    ${Customer_Address1_Text}    ${Cust_Address1}

Enter Customer City
    [Arguments]  ${Cust_City}
    Input Text    ${Customer_City_Text}    ${Cust_City}

Enter Customer State
    [Arguments]  ${State}
    #Scroll Element Into View    ${Customer_Zipcode_Text}
    #Wait Until Element Is Visible    ${Customer_State_ListValue}   timeout=20 seconds 
    #Select From List By Label    ${Customer_State_ListValue}    ${Cust_State_Ecomm} 
    ${Select_State_List}    Get WebElement         ${Customer_State_ListValue}
    Execute Javascript    arguments[0].value = '${State}';     ARGUMENTS    ${Select_State_List}
    #ARGUMENTS    ${Select_State_List}
   
Enter Customer Zipcode
    [Arguments]  ${Cust_Zipcode}
    Input Text    ${Customer_Zipcode_Text}    ${Cust_Zipcode}
    
Enter Customer PhoneNumber
    [Arguments]  ${Cust_PhoneNumber}
    Input Text    ${Customer_PhoneNumber_Checkout_Text}    ${Cust_PhoneNumber}
    
Enter Customer Email
    [Arguments]  ${Cust_Email_Id}

    TRY
       Input Text    ${CheckOut_Customer_Email_Text}    ${Cust_Email_Id}
    EXCEPT
        Log  Email already Entered
    FINALLY
        Log  Proceed Next
    END


    #Input Text    ${CheckOut_Customer_Email_Text}    ${Cust_Email_Id}
    
Unsuscribe From Email OptIn 
    #Unselect Checkbox    ${Email_OptIn_Checkbox}
    #${Email_OptIn}    Get WebElement    ${Email_OptIn_Checkbox}
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${Email_OptIn}
    Sleep    30 seconds
    ${Email_Optout}    Get WebElement    ${Email_OptIn_Checkbox_Checkout}
    Execute Javascript    arguments[0].checked = false;     ARGUMENTS    ${Email_Optout}

    
    
Suscribe To Email OptIn
    #Select Checkbox    ${Email_OptIn_Checkbox}
    ${Email_OptIn}    Get WebElement    ${Email_OptIn_Checkbox_Checkout}
    Execute Javascript    arguments[0].checked = true;     ARGUMENTS    ${Email_OptIn}

    
Select Customer Type As Homeowner
    ${Homeowner_RadioBtn}    Get WebElement    ${Ho_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Homeowner_RadioBtn}
    capture page screenshot  Ecomm_GuestCheckOutHO_CustomerDetails.png


Select Customer Type As Pro
    ${Pro_RadioBtn}    Get WebElement    ${P_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_RadioBtn}
    capture page screenshot  Ecomm_GuestCheckOutPro_CustomerDetails.png

Enter Credit Card Number
    Input Text    ${Credit_Number_Text}    ${Credit_Card_Number}
       
Enter Name On The Card
    [Arguments]  ${Cust_Name}
    Input Text    ${Credit_Owner_Text}    ${Cust_Name}

Enter Expiration Date For The Card
    ${Select_Month}    Get WebElement         ${Expiry_Month_ListValue}
    Execute Javascript    arguments[0].selectedIndex = 12;     ARGUMENTS    ${Select_Month}
    
    ${Select_Year}    Get WebElement         ${Expiry_Year_ListValue}
    Execute Javascript    arguments[0].selectedIndex = 3;     ARGUMENTS    ${Select_Year}
    
    #Select From List By Label    ${Expiry_Month_ListValue}    ${Credit_Card_ExpiryMonth}
    #Select From List By Label    ${Expiry_Year_ListValue}    ${Credit_Card_ExpiryYear}    

Enter Security Code For The Card
    Input Text    ${Security_Code_Text}    ${Credit_Card_CVV}
    Sleep    5 s
    
Click On Place Order
    #Click Button    ${Place_Order_Button}
    
    ${Place_Order}    Get WebElement    ${Place_Order_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Place_Order}
    Sleep    3 s
    ${Use_Address_Button} =  SeleniumLibrary.Get Element Count    //button[contains(text(), "Use This Address")]
    IF    ${Use_Address_Button} == 1
         Click Element    //button[contains(text(), "Use This Address")]
    END
    ${Use_Address1_Button} =  SeleniumLibrary.Get Element Count    //button[contains(text(), "Use as entered")]
    IF    ${Use_Address1_Button} == 1
         Click Element    //button[contains(text(), "Use as entered")]
    END



Click On Edit Purchaser Details Link
    #Click Element    css=.b-checkout_item-edit:nth-child(3)
    ${Edit_Link_Purchaser}    Get WebElement    css=.b-checkout_item-edit:nth-child(3)
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Edit_Link_Purchaser}
    Sleep    5 s
    
Verify Order Is Placed Successfully

    TRY
         Wait Until Page Contains Element    ${Order_Confirmation_Title}     timeout=45 seconds
    EXCEPT
         Enter Credit Card Number
         Enter Name On The Card  testfn
         Enter Expiration Date For The Card
         Enter Security Code For The Card
         ${Place_Order}    Get WebElement    ${Place_Order_Button}
         Execute Javascript    arguments[0].click();     ARGUMENTS    ${Place_Order}
         Sleep    3 s
         Wait Until Page Contains Element    ${Order_Confirmation_Title}     timeout=45 seconds
    END

Click On Someone Else
    ${Someone_else_radiobtn}    Get WebElement    xpath=/html/body/div[1]/main/div[1]/div[2]/section[2]/div/form/section[2]/a
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Someone_else_radiobtn}

    #Click Element    id:dwfrm_checkoutPickUpShipments_shipments_i0_pickupPersonType_1

Enter Third Party FirstName
    [Arguments]  ${FirstName}
    Input Text    id:dwfrm_checkoutPickUpShipments_shipments_i0_pickupPersonFirstName    ${FirstName}

Enter Third Party LastName
    [Arguments]  ${LastName}
    Input Text    id:dwfrm_checkoutPickUpShipments_shipments_i0_pickupPersonLastName    ${LastName}

Enter Third Party Email
    [Arguments]  ${Email}
    Input Text    id:dwfrm_checkoutPickUpShipments_shipments_i0_pickupPersonEmail    ${Email}

Enter Third Party Phone
    [Arguments]  ${Phone}
    Input Text    id:dwfrm_checkoutPickUpShipments_shipments_i0_pickupPersonPhone    ${Phone}

Click ADD Button For TPP Pickup
    ${Add_TPP}    Get WebElement    xpath=(//button[contains(text(),'ADD')])[1]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Add_TPP}

Get The QuoteID From The Checkout Page
    ${Quote_Id} =  Get Text  ${Quote_Id_Label_Text}
    ${Quote_Id} =  Strip String  ${Quote_Id}
    RETURN  ${Quote_Id}


Get The Quote Associate From The Checkout Page
    ${Quote_Associate} =  Get Text  ${Quote_Associate_Label_Text}
    ${Quote_Associate} =  Strip String  ${Quote_Associate}
    RETURN  ${Quote_Associate}

Get The SKU Number From The Checkout Page
    ${SKU_Number_Text} =  Get Text  ${SKU_Number_Label_Text}
    ${SKU_Number_List} =  Split String    ${SKU_Number_Text}  :
    ${SKU_Number} =  Strip String    ${SKU_Number_List}[1]
    RETURN  ${SKU_Number}

Get The SKU Desc From The Checkout Page
    ${SKU_Desc} =  Get Text  ${SKU_Desc_Label_Text}
    ${SKU_Desc} =  Strip String  ${SKU_Desc}
    RETURN  ${SKU_Desc}

Get The SKU Quantity From The Checkout Page
    ${SKU_Qty} =  Get Value  ${SKU_Qty_Label_Text}
    RETURN  ${SKU_Qty}

Get The SKU Each Price From The Checkout Page
    ${SKU_Each_Price_Text} =  Get Text  ${SKU_Each_Price_Label_Text}
    ${SKU_Each_List} =  Split String    ${SKU_Each_Price_Text}  /
    ${SKU_Each_Price} =  Strip String    ${SKU_Each_List}[0]
    ${SKU_Each_Price_Value} =  Fetch From Right  ${SKU_Each_Price}  $
    RETURN  ${SKU_Each_Price_Value}

Get The SKU Total Price From The Checkout Page
    ${SKU_TotalPrice} =  Get Text  ${SKU_TotalPrice_Label_Text}
    ${SKU_TotalPrice_Value} =  Fetch From Right  ${SKU_TotalPrice}  $
    RETURN  ${SKU_TotalPrice_Value}

Get The Quote SubTotal From The Checkout Page
    ${Quote_SubTotal} =  Get Text  ${Quote_SubTotal_Label_Text}
    ${Quote_SubTotal_Value} =  Fetch From Right  ${Quote_SubTotal}  $
    RETURN  ${Quote_SubTotal_Value}

Get The Quote Tax From The Checkout Page
    ${Quote_Tax} =  Get Text  ${Quote_Tax_Label_Text}
    ${Quote_Tax_Value} =  Fetch From Right  ${Quote_Tax}  $
    RETURN  ${Quote_Tax_Value}

Get The Quote Shipping Tax From The Checkout Page
    ${Quote_Tax} =  Get Text  ${Quote_Shipping_Tax_Label_Text}
    ${Quote_Tax_Value} =  Fetch From Right  ${Quote_Tax}  $
    RETURN  ${Quote_Tax_Value}

Get The Quote Grand Total From The Checkout Page
    ${Quote_GrandTotal} =  Get Text  ${Quote_GrandTotal_Label_Text}
    ${Quote_GrandTotal_Value} =  Fetch From Right  ${Quote_GrandTotal}  $
    RETURN  ${Quote_GrandTotal_Value}

Get The Second SKU Number From The Checkout Page
    ${SKU_Number_Text} =  Get Text  ${SKU_2_Number_Label_Text}
    ${SKU_Number_List} =  Split String    ${SKU_Number_Text}  :
    ${SKU_Number} =  Strip String    ${SKU_Number_List}[1]
    RETURN  ${SKU_Number}

Get The Second SKU Desc From The Checkout Page
    ${SKU_Desc} =  Get Text  ${SKU_2_Desc_Label_Text}
    ${SKU_Desc} =  Strip String  ${SKU_Desc}
    RETURN  ${SKU_Desc}

Get The Second SKU Quantity From The Checkout Page
    ${SKU_Qty} =  Get Value  ${SKU_2_Qty_Label_Text}
    RETURN  ${SKU_Qty}

Get The Second SKU Each Price From The Checkout Page
    ${SKU_Each_Price_Text} =  Get Text  ${SKU_2_Each_Price_Label_Text}
    ${SKU_Each_List} =  Split String    ${SKU_Each_Price_Text}  /
    ${SKU_Each_Price} =  Strip String    ${SKU_Each_List}[0]
    ${SKU_Each_Price_Value} =  Fetch From Right  ${SKU_Each_Price}  $
    RETURN  ${SKU_Each_Price_Value}

Get The Second SKU Total Price From The Checkout Page
    ${SKU_TotalPrice} =  Get Text  ${SKU_2_TotalPrice_Label_Text}
    ${SKU_TotalPrice_Value} =  Fetch From Right  ${SKU_TotalPrice}  $
    RETURN  ${SKU_TotalPrice_Value}

Enter Shipping Customer FirstName
    [Arguments]  ${Cust_First_Name}
    Input Text    id=dwfrm_addressForm_firstName    ${Cust_First_Name}

Enter Shipping Customer LastName
    [Arguments]  ${Cust_Last_Name}
    Input Text    id=dwfrm_addressForm_lastName    ${Cust_Last_Name}

Enter Shipping Customer Address1
    [Arguments]  ${Cust_Address1}
    Input Text    id=dwfrm_addressForm_address1    ${Cust_Address1}

Enter Shipping Customer City
    [Arguments]  ${Cust_City}
    Input Text    id=dwfrm_addressForm_city    ${Cust_City}

Enter Shipping Customer State
    [Arguments]  ${State}
    #Scroll Element Into View    ${Customer_Zipcode_Text}
    #Wait Until Element Is Visible    ${Customer_State_ListValue}   timeout=20 seconds
    #Select From List By Label    ${Customer_State_ListValue}    ${Cust_State_Ecomm}
    Sleep    5 s
    TRY
        Select From List By Value    name=dwfrm_addressForm_states_state   ${State}
    EXCEPT
        ${Select_State_List}    Get WebElement     name=dwfrm_addressForm_states_state
        Execute Javascript    arguments[0].value = '${State}';     ARGUMENTS    ${Select_State_List}
    END


Enter Shipping Customer Zipcode
    [Arguments]  ${Cust_Zipcode}
    Input Text    id=dwfrm_addressForm_postalCode    ${Cust_Zipcode}

Enter Shipping Customer PhoneNumber
    [Arguments]  ${Cust_PhoneNumber}
    Input Text    id=dwfrm_addressForm_phone    ${Cust_PhoneNumber}
