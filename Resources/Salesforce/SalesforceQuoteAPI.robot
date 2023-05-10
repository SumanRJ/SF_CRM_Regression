*** Settings ***
Documentation    All The Keywords Related To The Salesforce Quote Objecct is Located Here

Resource    SalesforceContactAPI.robot

*** Variables ***


*** Keywords ***
Validate The Quote Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    Get The Quote Details For The Contact In SF  ${Quote_Details_Expected_Dict['OrderId']}
    Verify OrderId Matches With The Value  ${Quote_Details_Expected_Dict['OrderId']}
    Verify Associate Name Matches With The Value  ${Quote_Details_Expected_Dict['AssociateName']}
    Verify Created By System Matches With The Value  ${Quote_Details_Expected_Dict['CreatedBySystem']}
    Verify Associate Id Matches With The Value  ${Quote_Details_Expected_Dict['AssociateId']}
    Verify SubTotal Matches With The Value  ${Quote_Details_Expected_Dict['SubTotal']}
    Verify Tax Matches With The Value  ${Quote_Details_Expected_Dict['Tax']}
    Verify Total Price Matches With The Value  ${Quote_Details_Expected_Dict['TotalPrice']}
    Verify Grand Total Matches With The Value  ${Quote_Details_Expected_Dict['GrandTotal']}
    ${Website_Cart_URL} =  Get Checkout URL From The Website
    Set Test Variable    ${Website_Cart_URL}

Validate The Quote Line Item Details In SF
    [Arguments]  ${Quote_Details_Expected_Dict}
    ${Fulfillment_Id} =  Get The Fullfillment Id For The Quote Line Item  ${Quote_Details_Expected_Dict['OrderId']}
    Get The Quote Line Item Details For The Contact In SF  ${Fulfillment_Id}
    Verify SKU Number Matches With The Value  ${Quote_Details_Expected_Dict['SKUNumber']}
    Verify SKU Description Matches With The Value  ${Quote_Details_Expected_Dict['SKUDescription']}
    Verify SKU Quantity Matches With The Value  ${Quote_Details_Expected_Dict['SKUQuantity']}
    Verify SKU Total Price Matches With The Value  ${Quote_Details_Expected_Dict['SKUTotalPrice']}


Get The Quote Details For The Contact In SF
    [Arguments]  ${Order_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_Query} =  CATENATE  SEPARATOR=+  q=SELECT  myOrderId__c,  Created_By_System__c,  Associate_ID__c,  Associate_Name__c,  Subtotal,  Tax,  TotalPrice,  GrandTotal,  Store_No__c,  MyOrder_Cart_URL__c  FROM  Quote  WHERE  myOrderId__c='${Order_Id}'
    ${GET_SF_Quote_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_Response}
    Set Test Variable    ${GET_SF_Quote_Response}

Verify OrderId Matches With The Value
    [Arguments]  ${Order_Id}
    ${Quote_Order_Id_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["myOrderId__c"]}
    log  ${Quote_Order_Id_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Order_Id_SF}  ${Order_Id}  ignore_case=True  msg=The Quote OrderId In SF Should Be ${Order_Id} But The Actual Value Is ${Quote_Order_Id_SF}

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
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_SubTotal_SF}  ${SubTotal_Value}  ignore_case=True  msg=The Quote SubTotal Value In SF Should Be ${SubTotal_Value} But The Actual Value Is ${Quote_SubTotal_SF}

Verify Tax Matches With The Value
    [Arguments]  ${Tax}
    ${Quote_Tax_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["Tax"]}
    log  ${Quote_Tax_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Tax_SF}  ${Tax}  ignore_case=True  msg=The Quote Tax In SF Should Be ${Tax} But The Actual Value Is ${Quote_Tax_SF}

Verify Total Price Matches With The Value
    [Arguments]  ${Total_Price}
    ${Quote_TotalPrice_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["TotalPrice"]}
    log  ${Quote_TotalPrice_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_TotalPrice_SF}  ${Total_Price}  ignore_case=True  msg=The Total Price For Quote In SF Should Be ${Total_Price} But The Actual Value Is ${Quote_TotalPrice_SF}

Verify Grand Total Matches With The Value
    [Arguments]  ${Grand_Total}
    ${Quote_Grand_Total_SF} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["GrandTotal"]}
    log  ${Quote_Grand_Total_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_Grand_Total_SF}  ${Grand_Total}  ignore_case=True  msg=The Grand Total For Quote In SF Should Be ${Grand_Total} But The Actual Value Is ${Quote_Grand_Total_SF}

Get Checkout URL From The Website
    ${Checkout_URL} =  set variable  ${GET_SF_Quote_Response.json()['records'][0]["MyOrder_Cart_URL__c"]}
    [Return]  ${Checkout_URL}

Get The Fullfillment Id For The Quote Line Item
    [Arguments]  ${Order_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Fulfillment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  External_Id__c  FROM  Fulfillment__c  WHERE  Quote__r.myOrderId__c='${Order_Id}'  AND  Name='Storage Buy'
    ${GET_SF_Fulfillment_Response} =  Get  url=${SF_Query_URL}  params=${SF_Fulfillment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_Response}
    ${Fullfillment_Id} =  set variable  ${GET_SF_Fulfillment_Response.json()['records'][0]["External_Id__c"]}
    [Return]  ${Fullfillment_Id}

Get The Quote Line Item Details For The Contact In SF
    [Arguments]  ${Fulfillment_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Quote_LineItem_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Product_Description__c,  Quantity,  TotalPrice  FROM  QuoteLineItem  WHERE  Fulfillment_Id__c='${Fulfillment_Id}'
    ${GET_SF_Quote_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_Quote_LineItem_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Quote_LineItem_Response}
    Set Test Variable    ${GET_SF_Quote_LineItem_Response}
    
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
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_LineItem_Sku_Qty_SF}  ${SKUQuantity}  ignore_case=True  msg=The Sku Qty In SF Should Be ${SKUQuantity} But The Actual Value Is ${Quote_LineItem_Sku_Qty_SF}

Verify SKU Total Price Matches With The Value
    [Arguments]  ${SKUTotalPrice}
    ${Quote_LineItem_Sku_TotalPrice_SF} =  set variable  ${GET_SF_Quote_LineItem_Response.json()['records'][0]["TotalPrice"]}
    log  ${Quote_LineItem_Sku_TotalPrice_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Quote_LineItem_Sku_TotalPrice_SF}  ${SKUTotalPrice}  ignore_case=True  msg=The Sku Total Price In SF Should Be ${SKUTotalPrice} But The Actual Value Is ${Quote_LineItem_Sku_TotalPrice_SF}
