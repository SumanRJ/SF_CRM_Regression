*** Settings ***
Documentation    All The Keywords Related To The Salesforce Quote Objecct is Located Here

Resource    SalesforceContactAPI.robot

*** Variables ***


*** Keywords ***
Validate The Quote Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    Get The Quote Details For The Contact In SF  ${Quote_Details_Expected_Dict['QuoteId']}
    Verify OrderId Matches With The Value  ${Quote_Details_Expected_Dict['QuoteId']}
    Verify Associate Name Matches With The Value  ${Quote_Details_Expected_Dict['AssociateName']}
    Verify Created By System Matches With The Value  ${Quote_Details_Expected_Dict['CreatedBySystem']}
    Verify Associate Id Matches With The Value  ${Quote_Details_Expected_Dict['AssociateId']}
    Verify SubTotal Matches With The Value  ${Quote_Details_Expected_Dict['QuoteSubTotal']}
    Verify Tax Matches With The Value  ${Quote_Details_Expected_Dict['QuoteTax']}
    Verify Total Price Matches With The Value  ${Quote_Details_Expected_Dict['QuoteTotalPrice']}
    Verify Grand Total Matches With The Value  ${Quote_Details_Expected_Dict['QuoteGrandTotal']}
    #${Fullfillment_Name} =  Get Quote Fullfillment Name From The Quote Fullfillment In SF  ${Quote_Details_Expected_Dict['QuoteId']}  ${Quote_Details_Expected_Dict['FullfillmentName']}
    #Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Fullfillment_Name}    ${Quote_Details_Expected_Dict['FullfillmentName']}  ignore_case=True
    ${Website_Cart_URL} =  Get Checkout URL From The Website
    Set Test Variable    ${Website_Cart_URL}

Validate Quick Quote Details In SF
    [Arguments]  ${Quote_Data_Dict}
    Get The Quote Details For The Contact In SF  ${Quote_Data_Dict['QuoteId']}
    Verify OrderId Matches With The Value  ${Quote_Data_Dict['QuoteId']}
    Verify Store Number On The Quote Matches With The Value  ${Quote_Data_Dict['StoreNumber']}
    Verify Store Name On The Quote Matches With The Value  ${Quote_Data_Dict['StoreName']}

Validate The Shipping Quote Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    Get The Shipping Quote Details For The Contact In SF  ${Quote_Details_Expected_Dict['QuoteId']}
    Verify OrderId Matches With The Value  ${Quote_Details_Expected_Dict['QuoteId']}
    Verify Associate Name Matches With The Value  ${Quote_Details_Expected_Dict['AssociateName']}
    Verify Created By System Matches With The Value  ${Quote_Details_Expected_Dict['CreatedBySystem']}
    Verify Associate Id Matches With The Value  ${Quote_Details_Expected_Dict['AssociateId']}
    #Verify SubTotal Matches With The Value  ${Quote_Details_Expected_Dict['QuoteSubTotal']}
    Verify Tax Matches With The Value  ${Quote_Details_Expected_Dict['QuoteTax']}
    Verify Shipping Tax Matches With The Value  ${Quote_Details_Expected_Dict['QuoteShippingTax']}
    #Verify Total Price Matches With The Value  ${Quote_Details_Expected_Dict['QuoteTotalPrice']}
    #Verify Grand Total Matches With The Value  ${Quote_Details_Expected_Dict['QuoteGrandTotal']}
    ${Website_Cart_URL} =  Get Checkout URL From The Website
    Set Test Variable    ${Website_Cart_URL}

Validate The Quote Line Item Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    ${Fulfillment_Id} =  Get The Fullfillment Id For The Quote Line Item  ${Quote_Details_Expected_Dict['QuoteId']}  ${Quote_Details_Expected_Dict['FulfillmentName']}
    Get The Quote Line Item Details For The Contact In SF  ${Fulfillment_Id}
    Verify SKU Number Matches With The Value  ${Quote_Details_Expected_Dict['SKUNumber']}
    Verify SKU Description Matches With The Value  ${Quote_Details_Expected_Dict['SKUDescription']}
    Verify SKU Quantity Matches With The Value  ${Quote_Details_Expected_Dict['SKUQuantity']}
    Verify SKU Total Price Matches With The Value  ${Quote_Details_Expected_Dict['SKUTotalPrice']}

Validate The Quote Line Item Price Override Details In SF
    [Arguments]  ${Quote_Details_Dict}
    ${Fulfillment_Id} =  Get The Fullfillment Id For The Quote Line Item  ${Quote_Details_Dict['QuoteId']}  ${Quote_Details_Dict['FulfillmentName']}
    ${Quote_LineItem_Number} =  Get The Quote Line Item Number From SF  ${Fulfillment_Id}
    ${SF_Quote_PriceOverride_Response} =  Get The Quote Line Item Price Override Details In SF   ${Quote_LineItem_Number}
    Verify New Price On The Quote Line Item Matches With The Value  ${SF_Quote_PriceOverride_Response}  ${Quote_Details_Dict['SKUEachPriceNew']}
    Verify Overridden Price On The Quote Line Item Matches With The Value  ${SF_Quote_PriceOverride_Response}  ${Quote_Details_Dict['SKUEachPrice']}

Validate The First Quote Line Item Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    ${Fulfillment_Id} =  Get The Fullfillment Id For The Quote Line Item  ${Quote_Details_Expected_Dict['QuoteId']}  ${Quote_Details_Expected_Dict['FulfillmentName']}
    Get The First Quote Line Item Details For The Contact In SF  ${Fulfillment_Id}  ${Quote_Details_Expected_Dict['SKUNumber']}
    Verify SKU Number Matches With The Value  ${Quote_Details_Expected_Dict['SKUNumber']}
    Verify SKU Description Matches With The Value  ${Quote_Details_Expected_Dict['SKUDescription']}
    Verify SKU Quantity Matches With The Value  ${Quote_Details_Expected_Dict['SKUQuantity']}
    Verify SKU Total Price Matches With The Value  ${Quote_Details_Expected_Dict['SKUTotalPrice']}

Validate The Second Quote Line Item Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    ${Fulfillment_Id} =  Get The Fullfillment Id For The Quote Line Item  ${Quote_Details_Expected_Dict['QuoteId']}  ${Quote_Details_Expected_Dict['FulfillmentName']}
    Get The First Quote Line Item Details For The Contact In SF  ${Fulfillment_Id}  ${Quote_Details_Expected_Dict['SKUNumber2']}
    Verify SKU Number Matches With The Value  ${Quote_Details_Expected_Dict['SKUNumber2']}
    Verify SKU Description Matches With The Value  ${Quote_Details_Expected_Dict['SKUDescription2']}
    Verify SKU Quantity Matches With The Value  ${Quote_Details_Expected_Dict['SKUQuantity2']}
    Verify SKU Total Price Matches With The Value  ${Quote_Details_Expected_Dict['SKUTotalPrice2']}

Validate The Quote Fulfillment Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    Get The Quote Fulfillments Details For The Contact In SF  ${Quote_Details_Expected_Dict['QuoteId']}
    Verify Store Number For The Quote Fulfillment Matches With The Value  ${Quote_Details_Expected_Dict['QuoteFullfillmentStore']}
    Verify Delivery Type For The Quote Fulfillment Matches With The Value  ${Quote_Details_Expected_Dict['FulfillmentDeliveryType']}

Validate The Shipping Quote Fulfillment Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    Get The Shipping Quote Fulfillments Details For The Contact In SF  ${Quote_Details_Expected_Dict['QuoteId']}
    #Verify Store Number For The Quote Fulfillment Matches With The Value  ${Quote_Details_Expected_Dict['QuoteFullfillmentStore']}
    Verify Delivery Type For The Quote Fulfillment Matches With The Value  ${Quote_Details_Expected_Dict['FulfillmentDeliveryType']}
    Verify Shipping Address1 For The Quote Fulfillment Matches With The Value  ${Quote_Details_Expected_Dict['ShippingAddress1']}
    Verify Shipping Zipcode For The Quote Fulfillment Matches With The Value  ${Quote_Details_Expected_Dict['ShippingZipcode']}
    Verify Shipping Carrier For The Quote Fulfillment Matches With The Value  ${Quote_Details_Expected_Dict['ShippingCarrier']}

Validate Sale Transaction In SF For The Quote
    [Arguments]  ${Sale_Line_Expected_Dict}
    Get The Sale Transaction Line Item Details For The Contact In SF  ${Sale_Line_Expected_Dict['QuoteId']}   ${Sale_Line_Expected_Dict['SKUNumber']}
    Verify Sale Line SKU Number Matches With The Value  ${Sale_Line_Expected_Dict['SKUNumber']}
    Verify Sale Line SKU Quantity Matches With The Value  ${Sale_Line_Expected_Dict['SKUQuantity']}
    Verify Sale Line SKU Total Price Matches With The Value  ${Sale_Line_Expected_Dict['SKUTotalPrice']}
    Verify Sale Line SKU Each Price Matches With The Value  ${Sale_Line_Expected_Dict['SKUEachPrice']}
    Verify Sale Is Attached To The Quote  ${Sale_Line_Expected_Dict['QuoteId']}

Validate The Second Sale Line Item Transaction In SF For The Quote
    [Arguments]  ${Sale_Line_Expected_Dict}
    Get The Sale Transaction Line Item Details For The Contact In SF  ${Sale_Line_Expected_Dict['QuoteId']}  ${Sale_Line_Expected_Dict['SKUNumber2']}
    Verify Sale Line SKU Number Matches With The Value  ${Sale_Line_Expected_Dict['SKUNumber2']}
    Verify Sale Line SKU Quantity Matches With The Value  ${Sale_Line_Expected_Dict['SKUQuantity2']}
    Verify Sale Line SKU Total Price Matches With The Value  ${Sale_Line_Expected_Dict['SKUTotalPrice2']}
    Verify Sale Line SKU Each Price Matches With The Value  ${Sale_Line_Expected_Dict['SKUEachPrice2']}
    Verify Sale Is Attached To The Quote  ${Sale_Line_Expected_Dict['QuoteId']}

Validate Quote Creation And Quote Store Details In SF
    [Arguments]  ${Cust_Quote_Salesforce_UI_Dict}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    Get The Quote Details Using Quote Name For The Contact In SF  ${Cust_Quote_Salesforce_UI_Dict['QuoteName']}  ${SF_Authorization_Header}
    Verify Quote Store Matches With The Value  ${Cust_Quote_Salesforce_UI_Dict['QuoteStore']}
    Verify Quote Order Store Number Matches With The Value  ${Cust_Quote_Salesforce_UI_Dict['QuoteOrderStore']}

Get The Quote Line Item Price Override Details In SF
    [Arguments]  ${Quote_LineItem_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_PriceOverride_Query} =  CATENATE  SEPARATOR=+  q=SELECT  New_Price__c,  Overriden_Price__c  FROM  Quote_Price_Override__c  WHERE  Quote_Line_Item__r.LineNumber='${Quote_LineItem_Number}'
    ${SF_Quote_PriceOverride_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_PriceOverride_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${SF_Quote_PriceOverride_Response}
    RETURN   ${SF_Quote_PriceOverride_Response}

Get The Quote Line Item Number From SF
    [Arguments]  ${Fulfillment_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_LineNumber_Query} =  CATENATE  SEPARATOR=+  q=SELECT  LineNumber  FROM  QuoteLineItem  WHERE  Fulfillment_Id__c='${Fulfillment_Id}'
    ${SF_Quote_LineNumber_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_LineNumber_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${SF_Quote_LineNumber_Response}
    RETURN   ${SF_Quote_LineNumber_Response.json()['records'][0]["LineNumber"]}

Get The Sale Transaction Line Details For The Contact In SF
    [Arguments]  ${Quote_ID}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Sales_LineQuery} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Quantity__c,  Unit_Price__c,  Total__c,  Sale__r.MyOrder_Quote__r.myOrderId__c  FROM  JDA_Line__c  WHERE  Sale__r.MyOrder_Quote__r.myOrderId__c='${Quote_ID}'
    ${GET_SF_Sales_Line_Response} =  Get  url=${SF_Query_URL}  params=${SF_Sales_LineQuery}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Sales_Line_Response}
    Set Test Variable    ${GET_SF_Sales_Line_Response}

Get The Sale Transaction Line Item Details For The Contact In SF
    [Arguments]  ${QuoteId}  ${SKUNumber}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Sales_LineQuery} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Quantity__c,  Unit_Price__c,  Total__c,  Sale__r.MyOrder_Quote__r.myOrderId__c  FROM  JDA_Line__c  WHERE  Sale__r.MyOrder_Quote__r.myOrderId__c='${Quote_ID}'  AND  SKU__c='${SKUNumber}'
    ${GET_SF_Sales_Line_Response} =  Get  url=${SF_Query_URL}  params=${SF_Sales_LineQuery}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Sales_Line_Response}
    Set Test Variable    ${GET_SF_Sales_Line_Response}

Get The Quote Details For The Contact In SF
    [Arguments]  ${Order_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_Query} =  CATENATE  SEPARATOR=+  q=SELECT  myOrderId__c,  Created_By_System__c,  myoCreatedDate__c,  Associate_ID__c,  Associate_Name__c,  Subtotal,  Tax,  TotalPrice,  GrandTotal,  Store_No__c,  Store_Name__c,  MyOrder_Cart_URL__c  FROM  Quote  WHERE  myOrderId__c='${Order_Id}'
    ${GET_SF_Quote_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_Response}
    Set Test Variable    ${GET_SF_Quote_Response}

Get The Quote Details Using Quote Name For The Contact In SF
    [Arguments]  ${QuoteName}  ${SF_Authorization_Header}
    ${SF_Quote_Query} =  CATENATE  SEPARATOR=+  q=SELECT  QuoteNumber,  MyOrder_Store__c,  Store__r.Name  FROM  Quote  WHERE  Name='${QuoteName}'
    ${GET_SF_Quote_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_Response}
    Set Test Variable    ${GET_SF_Quote_Response}

Get The Shipping Quote Details For The Contact In SF
    [Arguments]  ${Order_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_Query} =  CATENATE  SEPARATOR=+  q=SELECT  myOrderId__c,  Created_By_System__c,  myoCreatedDate__c,  Associate_ID__c,  Associate_Name__c,  Subtotal,  Tax,  ShippingHandling,  TotalPrice,  GrandTotal,  Store_No__c,  MyOrder_Cart_URL__c  FROM  Quote  WHERE  myOrderId__c='${Order_Id}'
    ${GET_SF_Quote_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_Response}
    Set Test Variable    ${GET_SF_Quote_Response}

Get The Quote Fulfillments Details For The Contact In SF
    [Arguments]  ${Order_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Fulfillment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  External_Id__c,  Store_Number__c,  Delivery_Type__c  FROM  Fulfillment__c  WHERE  Quote__r.myOrderId__c='${Order_Id}'
    ${GET_SF_Fulfillment_Response} =  Get  url=${SF_Query_URL}  params=${SF_Fulfillment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Fulfillment_Response}
    Set Test Variable    ${GET_SF_Fulfillment_Response}

Get The Shipping Quote Fulfillments Details For The Contact In SF
    [Arguments]  ${Order_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Fulfillment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  External_Id__c,  Address_Line_1__c,  Zip_Code__c,  ShippingType__c,  Store_Number__c,  Delivery_Type__c  FROM  Fulfillment__c  WHERE  Quote__r.myOrderId__c='${Order_Id}'
    ${GET_SF_Fulfillment_Response} =  Get  url=${SF_Query_URL}  params=${SF_Fulfillment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Fulfillment_Response}
    Set Test Variable    ${GET_SF_Fulfillment_Response}

Get The Fullfillment Id For The Quote Line Item
    [Arguments]  ${Order_Id}  ${Fullfillment_Type}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Fulfillment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  External_Id__c  FROM  Fulfillment__c  WHERE  Quote__r.myOrderId__c='${Order_Id}'  AND  Name='${Fullfillment_Type}'
    ${GET_SF_Fulfillment_Response} =  Get  url=${SF_Query_URL}  params=${SF_Fulfillment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Fulfillment_Response}
    ${Fullfillment_Id} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["External_Id__c"]}
    RETURN  ${Fullfillment_Id}

Get Quote Fullfillment Name From The Quote Fullfillment In SF
    [Arguments]  ${Order_Id}  ${Fullfillment_Type}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Fulfillment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  External_Id__c  FROM  Fulfillment__c  WHERE  Quote__r.myOrderId__c='${Order_Id}'  AND  Name='${Fullfillment_Type}'
    ${GET_SF_Fulfillment_Response} =  Get  url=${SF_Query_URL}  params=${SF_Fulfillment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Fulfillment_Response}
    ${Fullfillment_Name} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["Name"]}
    RETURN  ${Fullfillment_Name}

Get The Quote Line Item Details For The Contact In SF
    [Arguments]  ${Fulfillment_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_LineItem_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Product_Description__c,  Quantity,  TotalPrice  FROM  QuoteLineItem  WHERE  Fulfillment_Id__c='${Fulfillment_Id}'
    ${GET_SF_Quote_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_LineItem_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_LineItem_Response}
    Set Test Variable    ${GET_SF_Quote_LineItem_Response}

Get The First Quote Line Item Details For The Contact In SF
    [Arguments]  ${Fulfillment_Id}  ${SKU_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_LineItem_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Product_Description__c,  Quantity,  TotalPrice  FROM  QuoteLineItem  WHERE  Fulfillment_Id__c='${Fulfillment_Id}'  AND  SKU__c='${SKU_Number}'
    ${GET_SF_Quote_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_LineItem_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_LineItem_Response}
    Set Test Variable    ${GET_SF_Quote_LineItem_Response}

Get The Second Quote Line Item Details For The Contact In SF
    [Arguments]  ${Fulfillment_Id}  ${SKU_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_LineItem_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Product_Description__c,  Quantity,  TotalPrice  FROM  QuoteLineItem  WHERE  Fulfillment_Id__c='${Fulfillment_Id}'  AND  SKU__c='${SKU_Number}'
    ${GET_SF_Quote_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_LineItem_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_LineItem_Response}
    Set Test Variable    ${GET_SF_Quote_LineItem_Response}

Verify OrderId Matches With The Value
    [Arguments]  ${Order_Id}
    ${Quote_Order_Id_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["myOrderId__c"]}
    log  ${Quote_Order_Id_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Order_Id_SF}  ${Order_Id}  ignore_case=True  msg=The Quote OrderId In SF Should Be ${Order_Id} But The Actual Value Is ${Quote_Order_Id_SF}

Verify Quote Store Matches With The Value
    [Arguments]  ${QuoteStore}
    ${Quote_Store_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Store__r"]["Name"]}
    log  ${Quote_Store_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Store_SF}  ${QuoteStore}  ignore_case=True  msg=The Quote OrderId In SF Should Be ${QuoteStore} But The Actual Value Is ${Quote_Store_SF}

Verify Quote Order Store Number Matches With The Value
    [Arguments]  ${QuoteOrderStore}
    ${Quote_Order_Store_Number_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["MyOrder_Store__c"]}
    log  ${Quote_Order_Store_Number_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Order_Store_Number_SF}  ${QuoteOrderStore}  ignore_case=True  msg=The Quote OrderId In SF Should Be ${QuoteOrderStore} But The Actual Value Is ${Quote_Order_Store_Number_SF}

Verify Store Number On The Quote Matches With The Value
    [Arguments]  ${StoreNumber}
    ${Quote_StoreNumber_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Store_No__c"]}
    log  ${Quote_StoreNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_StoreNumber_SF}  ${StoreNumber}  ignore_case=True  msg=The Quote Store Number In SF Should Be ${StoreNumber} But The Actual Value Is ${Quote_StoreNumber_SF}

Verify Store Name On The Quote Matches With The Value
    [Arguments]  ${StoreName}
    ${Quote_StoreName_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Store_Name__c"]}
    log  ${Quote_StoreName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_StoreName_SF}  ${StoreName}  ignore_case=True  msg=The Quote Store Number In SF Should Be ${StoreName} But The Actual Value Is ${Quote_StoreName_SF}

Verify Associate Name Matches With The Value
    [Arguments]  ${Associate_Name}
    ${Quote_Associate_Name_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Associate_Name__c"]}
    log  ${Quote_Associate_Name_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Associate_Name_SF}  ${Associate_Name}  ignore_case=True  msg=The Quote Associate Name In SF Should Be ${Associate_Name} But The Actual Value Is ${Quote_Associate_Name_SF}

Verify Associate Id Matches With The Value
    [Arguments]  ${Associate_Id}
    ${Quote_Associate_Id_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Associate_ID__c"]}
    log  ${Quote_Associate_Id_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Associate_Id_SF}  ${Associate_Id}  ignore_case=True  msg=The Quote Associate Id In SF Should Be ${Associate_Id} But The Actual Value Is ${Quote_Associate_Id_SF}

Verify Created By System Matches With The Value
    [Arguments]  ${Created_By_System}
    ${Quote_Created_By_System_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Created_By_System__c"]}
    log  ${Quote_Created_By_System_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Created_By_System_SF}  ${Created_By_System}  ignore_case=True  msg=The Quote Created By System In SF Should Be ${Created_By_System} But The Actual Value Is ${Quote_Created_By_System_SF}

Verify SubTotal Matches With The Value
    [Arguments]  ${SubTotal_Value}
    ${Quote_SubTotal_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Subtotal"]}
    log  ${Quote_SubTotal_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_SubTotal_SF}  ${SubTotal_Value}  msg=The Quote SubTotal Value In SF Should Be ${SubTotal_Value} But The Actual Value Is ${Quote_SubTotal_SF}

Verify Tax Matches With The Value
    [Arguments]  ${Tax}
    ${Quote_Tax_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Tax"]}
    log  ${Quote_Tax_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_Tax_SF}  ${Tax}   msg=The Quote Tax In SF Should Be ${Tax} But The Actual Value Is ${Quote_Tax_SF}

Verify Shipping Tax Matches With The Value
    [Arguments]  ${ShippingTax}
    ${Quote_Shiping_Tax_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["ShippingHandling"]}
    log  ${Quote_Shiping_Tax_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_Shiping_Tax_SF}  ${ShippingTax}   msg=The Quote Tax In SF Should Be ${ShippingTax} But The Actual Value Is ${Quote_Shiping_Tax_SF}

Verify Total Price Matches With The Value
    [Arguments]  ${Total_Price}
    ${Quote_TotalPrice_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["TotalPrice"]}
    log  ${Quote_TotalPrice_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_TotalPrice_SF}  ${Total_Price}   msg=The Total Price For Quote In SF Should Be ${Total_Price} But The Actual Value Is ${Quote_TotalPrice_SF}

Verify Grand Total Matches With The Value
    [Arguments]  ${Grand_Total}
    ${Quote_Grand_Total_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["GrandTotal"]}
    log  ${Quote_Grand_Total_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_Grand_Total_SF}  ${Grand_Total}   msg=The Grand Total For Quote In SF Should Be ${Grand_Total} But The Actual Value Is ${Quote_Grand_Total_SF}

Get Checkout URL From The Website
    ${Checkout_URL} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["MyOrder_Cart_URL__c"]}
    RETURN  ${Checkout_URL}

Verify SKU Number Matches With The Value  
    [Arguments]  ${SKUNumber}
    ${Quote_LineItem_Sku_Number_SF} =  set variable  ${GET_SF_Quote_LineItem_Response.json()['records'][0]["SKU__c"]}
    log  ${Quote_LineItem_Sku_Number_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_LineItem_Sku_Number_SF}  ${SKUNumber}  ignore_case=True  msg=The Sku Number In SF Should Be ${SKUNumber} But The Actual Value Is ${Quote_LineItem_Sku_Number_SF}

Verify SKU Description Matches With The Value  
    [Arguments]  ${SKUDescription}
    ${Quote_LineItem_Sku_Desc_SF} =  set variable  ${GET_SF_Quote_LineItem_Response.json()['records'][0]["Product_Description__c"]}
    log  ${Quote_LineItem_Sku_Desc_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_LineItem_Sku_Desc_SF}  ${SKUDescription}  ignore_case=True  msg=The Sku Desc In SF Should Be ${SKUDescription} But The Actual Value Is ${Quote_LineItem_Sku_Desc_SF}

Verify SKU Quantity Matches With The Value
    [Arguments]  ${SKUQuantity}
    ${Quote_LineItem_Sku_Qty_SF} =  set variable  ${GET_SF_Quote_LineItem_Response.json()['records'][0]["Quantity"]}
    log  ${Quote_LineItem_Sku_Qty_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_LineItem_Sku_Qty_SF}  ${SKUQuantity}   msg=The Sku Qty In SF Should Be ${SKUQuantity} But The Actual Value Is ${Quote_LineItem_Sku_Qty_SF}

Verify SKU Total Price Matches With The Value
    [Arguments]  ${SKUTotalPrice}
    ${Quote_LineItem_Sku_TotalPrice_SF} =  set variable  ${GET_SF_Quote_LineItem_Response.json()['records'][0]["TotalPrice"]}
    log  ${Quote_LineItem_Sku_TotalPrice_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_LineItem_Sku_TotalPrice_SF}  ${SKUTotalPrice}   msg=The Sku Total Price In SF Should Be ${SKUTotalPrice} But The Actual Value Is ${Quote_LineItem_Sku_TotalPrice_SF}

Verify Sale Line SKU Number Matches With The Value
    [Arguments]  ${SKU_Number}
    ${Sale_LineItem_Sku_SF} =  set variable  ${GET_SF_Sales_Line_Response.json()['records'][-1]["SKU__c"]}
    log  ${Sale_LineItem_Sku_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Sale_LineItem_Sku_SF}  ${SKU_Number}  ignore_case=True  msg=The Sale Line Sku In SF Should Be ${SKU_Number} But The Actual Value Is ${Sale_LineItem_Sku_SF}


Verify Sale Line SKU Quantity Matches With The Value
    [Arguments]  ${SKU_Quantity}
    ${Sale_LineItem_Sku_QTY_SF} =  set variable  ${GET_SF_Sales_Line_Response.json()['records'][-1]["Quantity__c"]}
    log  ${Sale_LineItem_Sku_QTY_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Sale_LineItem_Sku_QTY_SF}  ${SKU_Quantity}   msg=The Sale Line Sku Qty In SF Should Be ${SKU_Quantity} But The Actual Value Is ${Sale_LineItem_Sku_QTY_SF}

Verify Sale Line SKU Total Price Matches With The Value
    [Arguments]  ${SKU_Total_Price}
    ${Sale_LineItem_Sku_TotalPrice_SF} =  set variable  ${GET_SF_Sales_Line_Response.json()['records'][-1]["Total__c"]}
    log  ${Sale_LineItem_Sku_TotalPrice_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Sale_LineItem_Sku_TotalPrice_SF}  ${SKU_Total_Price}  msg=The Sale Line Sku Total Price In SF Should Be ${SKU_Total_Price} But The Actual Value Is ${Sale_LineItem_Sku_TotalPrice_SF}

Verify Sale Line SKU Each Price Matches With The Value
    [Arguments]  ${SKU_Each_Price}
    ${Sale_LineItem_Sku_EachPrice_SF} =  set variable  ${GET_SF_Sales_Line_Response.json()['records'][-1]["Unit_Price__c"]}
    log  ${Sale_LineItem_Sku_EachPrice_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Sale_LineItem_Sku_EachPrice_SF}  ${SKU_Each_Price}   msg=The Sale Line Sku Each Price In SF Should Be ${SKU_Each_Price} But The Actual Value Is ${Sale_LineItem_Sku_EachPrice_SF}

Verify Sale Is Attached To The Quote
    [Arguments]  ${Quote_ID}
    ${Sale_LineItem_Quote_SF} =  set variable  ${GET_SF_Sales_Line_Response.json()['records'][-1]["Sale__r"]["MyOrder_Quote__r"]["myOrderId__c"]}
    log  ${Sale_LineItem_Quote_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Sale_LineItem_Quote_SF}  ${Quote_ID}  ignore_case=True  msg=The Sale Line Quote In SF Should Be ${Quote_ID} But The Actual Value Is ${Sale_LineItem_Quote_SF}

Verify Store Number For The Quote Fulfillment Matches With The Value
    [Arguments]  ${QuoteFullfillmentStore}
    ${Quote_Fulfillment_StoreNumber_SF} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["Store_Number__c"]}
    log  ${Quote_Fulfillment_StoreNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Fulfillment_StoreNumber_SF}  ${QuoteFullfillmentStore}  ignore_case=True  msg=The Fullfillment Store Num For Quote In SF Should Be ${QuoteFullfillmentStore} But The Actual Value Is ${Quote_Fulfillment_StoreNumber_SF}

Verify Delivery Type For The Quote Fulfillment Matches With The Value
    [Arguments]  ${FulfillmentDeliveryType}
    ${Quote_Fulfillment_DeliveryType_SF} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["Delivery_Type__c"]}
    log  ${Quote_Fulfillment_DeliveryType_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Fulfillment_DeliveryType_SF}  ${FulfillmentDeliveryType}  ignore_case=True  msg=The Fullfillment Delivery Type For Quote In SF Should Be ${FulfillmentDeliveryType} But The Actual Value Is ${Quote_Fulfillment_DeliveryType_SF}


Verify Shipping Address1 For The Quote Fulfillment Matches With The Value
    [Arguments]  ${ShippingAddress1}
    ${Quote_Shipping_Address1_SF} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["Address_Line_1__c"]}
    log  ${Quote_Shipping_Address1_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Shipping_Address1_SF}  ${ShippingAddress1}  ignore_case=True  msg=The Shipping Address1 For Quote In SF Should Be ${ShippingAddress1} But The Actual Value Is ${Quote_Shipping_Address1_SF}


Verify Shipping Zipcode For The Quote Fulfillment Matches With The Value
    [Arguments]  ${ShippingZipcode}
    ${Quote_Shipping_Zipcode_SF} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["Zip_Code__c"]}
    log  ${Quote_Shipping_Zipcode_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Shipping_Zipcode_SF}  ${ShippingZipcode}  ignore_case=True  msg=The Shipping Zipcode For Quote In SF Should Be ${ShippingZipcode} But The Actual Value Is ${Quote_Shipping_Zipcode_SF}

Verify Shipping Carrier For The Quote Fulfillment Matches With The Value
    [Arguments]  ${ShippingCarrier}
    ${Quote_Shipping_Carrier_SF} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["ShippingType__c"]}
    log  ${Quote_Shipping_Carrier_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Shipping_Carrier_SF}  ${ShippingCarrier}  ignore_case=True  msg=The Shipping Carrier For Quote In SF Should Be ${ShippingCarrier} But The Actual Value Is ${Quote_Shipping_Carrier_SF}

Verify New Price On The Quote Line Item Matches With The Value
    [Arguments]  ${SF_Quote_PriceOverride_Response}  ${SKUEachPriceNew}
    ${Quote_LineItemOverride_SkuNewPrice_SF} =  set variable  ${SF_Quote_PriceOverride_Response.json()['records'][0]["New_Price__c"]}
    log  ${Quote_LineItemOverride_SkuNewPrice_SF}
    ${SKUEachPriceNew_Value} =  Convert To Number     ${SKUEachPriceNew}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_LineItemOverride_SkuNewPrice_SF}  ${SKUEachPriceNew_Value}   msg=The Sku New Price In SF Should Be ${SKUEachPriceNew} But The Actual Value Is ${Quote_LineItemOverride_SkuNewPrice_SF}

Verify Overridden Price On The Quote Line Item Matches With The Value
    [Arguments]  ${SF_Quote_PriceOverride_Response}  ${SKUEachPrice}
    ${Quote_LineItemOverride_SkuOverriddenPrice_SF} =  set variable  ${SF_Quote_PriceOverride_Response.json()['records'][0]["Overriden_Price__c"]}
    log  ${Quote_LineItemOverride_SkuOverriddenPrice_SF}
    ${SKUEachPriceOriginal_Value} =  Convert To Number     ${SKUEachPrice}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${Quote_LineItemOverride_SkuOverriddenPrice_SF}  ${SKUEachPriceOriginal_Value}   msg=The Sku New Price In SF Should Be ${SKUEachPrice} But The Actual Value Is ${Quote_LineItemOverride_SkuOverriddenPrice_SF}
