*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource    SalesforceContactAPI.robot

*** Variables ***

#Declare test data for Sale and opportunity validation test
#${expected_written_amount}     None
${expected_store}       789
${expected_skunumber1}  100112689
${expected_skunumber2}  100584390
${expected_sampleflag1}  ${false}
${expected_sampleflag2}  ${false}
${expected_customer_withoutquote}      104075499
${expected_customer_withquote}         910002267
${expected_procustomer_withquote}      104075532
${expected_moQuoteId__c}          MQ104HJKAUEFX3K
${expected_qty1}        ${10.0}
${expected_qty2}        ${5.0}
${expected_unitprice1}  ${0.85}
${expected_unitprice2}  ${5.0}
${expected_contractor}  0032900000ZwDXPAA3
${expected_stage}       Purchasing
${expected_convertedflag}   ${false}
${response3}            None
${expected_event_points}  ${33.5}


##${params_opportunity_withoutquote}=   q=SELECT+StageName,+TotalSales__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000DjiMF%27
##${params_opportunity_withquote} =   q=SELECT+StageName,+TotalSales__c,+Percent_Converted__c,+Total_Project_Room_Count__c,+Remaining_Project_Room_Count__c,+Estimated_Remaining_Value__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000DjkVs%27
${params_pointevents}=                         q=SELECT+Points__c+from+Point_Event__c+where+Sale_Customer_Number__c+=+%27104075532%27
*** Keywords ***

Initialize Sale Data
    [arguments]  ${expected_customer}  ${expected_amount}
    ${expected_customer} =  Set Variable  ${expected_customer}
    Set Test Variable  ${expected_customer}
    ${expected_written_amount} =  Set Variable    ${expected_amount}
    Set Test Variable    ${expected_written_amount}
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}
    ${expected_transaction_id} =  Convert To Integer  ${Timestamp}
    Set Test Variable    ${expected_transaction_id}
    &{body}=  Create Dictionary

        ...    customerNumber__c              ${expected_customer}
        ...    pickupCustomerNumber__c        null
        ...    transactionNumber__c           ${expected_transaction_id}
        ...    created__c                     2021-08-17
        ...    deliveredTotal__c              100.00
        ...    writtenTotal__c                ${expected_written_amount}
        ...    storeNum__c                    ${expected_store}
        ...    associateId__c                 102
        ...    associateName__c               System Administrator
        ...    transactionLines__c            [{"skuNumber" : "100112689","quantity" : 10,"eachPrice" : 0.85,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false},{"skuNumber" : "100584390","quantity" : 5,"eachPrice" : 5.0,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false}]
        ...    sample__c                      ${expected_sampleflag1}
        ...    contractor_number__c           0101010802
    set suite variable  ${body}

Initialize Sale Data With Quote
    [arguments]  ${expected_customer}  ${expected_amount}  ${expected_moQuoteId__c}
    ${expected_customer} =  Set Variable  ${expected_customer}
    Set Test Variable  ${expected_customer}
    ${expected_written_amount} =  Set Variable    ${expected_amount}
    Set Test Variable    ${expected_written_amount}
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}
    ${expected_transaction_id} =  Convert To Integer  ${Timestamp}
    Set Test Variable    ${expected_transaction_id}

    ${expected_moQuoteId__c} =  Set Variable  ${expected_moQuoteId__c}
    Set Test Variable  ${expected_moQuoteId__c}

    &{body}=  Create Dictionary
    ...    customerNumber__c              ${expected_customer}
    ...    pickupCustomerNumber__c        null
    ...    transactionNumber__c           ${expected_transaction_id}
    ...    created__c                     2021-08-31
    ...    deliveredTotal__c              100.00
    ...    writtenTotal__c                ${expected_written_amount}
    ...    storeNum__c                    ${expected_store}
    ...    associateId__c                 102
    ...    associateName__c               System Administrator
    ...    transactionLines__c            [{"skuNumber" : "100112689","quantity" : 10,"eachPrice" : 0.85,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false},{"skuNumber" : "100584390","quantity" : 5,"eachPrice" : 5.0,"originalTransactionNumber" : "8888901591705673","originalTransactionTimestamp" : "","orderNumber" : "RB078901591706894","sample" : false}]
    ...    sample__c                      ${expected_sampleflag1}
    ...    contractor_number__c           0101010802
    ...    moQuoteId__c                   ${expected_moQuoteId__c}
    set suite variable  ${body}

Initialize Sale Data To Be Posted Through Sale API
    [arguments]  ${POS_Sale_Data_Dict}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}
    ${transaction_id} =  Set Variable  ${Timestamp}

    &{POS_Sale_Body}=  Create Dictionary
        ...    customerNumber__c              ${POS_Sale_Data_Dict['Customer ID']}
        ...    pickupCustomerNumber__c        null
        ...    transactionNumber__c           ${transaction_id}
        ...    created__c                     2025-04-28
        ...    deliveredTotal__c              0.00
        ...    writtenTotal__c                -2600.00
        ...    storeNum__c                    ${POS_Sale_Data_Dict['${SPACE}Store Number${SPACE}']}
        ...    associateId__c                 102
        ...    associateName__c               System Administrator
        ...    transactionLines__c            [{"skuNumber" : "100569193","quantity" : -400,"eachPrice" : 6.5,"originalTransactionNumber" : ${POS_Sale_Data_Dict['Transaction #${SPACE}${SPACE}']},"originalTransactionTimestamp" : "","orderNumber" : "","sample" : false}]
        ...    sample__c                      false

    RETURN  ${POS_Sale_Body}

Update Total Sale Value To Zero On Opportunity Object
    [arguments]  ${quote_id}
    &{opportunity_body} =  Create Dictionary    TotalSales__c   0.00    StageName   Purchasing
    ${opportunity_response} =  PATCH    url=https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v54.0/sobjects/Opportunity/${quote_id}    headers=${SF_Authorization_Header}    json=${opportunity_body}
    Status Should Be    204      ${opportunity_response}

Post The Sale Data Through API

    log   ${body}
    ${response2}=   POST   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v41.0/sobjects/newsale__e  json=${body}   headers=${SF_Authorization_Header}  expected_status=201
    log   ${response2}
    ${actual_response_status}  Set variable   ${response2.json()['success']}
    Should be True   ${actual_response_status}
    Sleep  1m

Post The Sale Through API
    [Arguments]  ${POS_Sale_Body}  ${SF_Authorization_Header}
    ${Post_Sale_Response}=   POST   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v41.0/sobjects/newsale__e  json=${POS_Sale_Body}   headers=${SF_Authorization_Header}  expected_status=201
    log   ${Post_Sale_Response}
    ${actual_response_status}  Set variable   ${Post_Sale_Response.json()['success']}
    Should be True   ${actual_response_status}
    Sleep  1m

Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
     ${response3}   GET   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v52.0/query/  headers=${SF_Authorization_Header}   params=q=SELECT+Id,+Sale__r.Sample__c,+Sale__r.CSTAMT__c,+Sale__r.Contractor_Number__c,+Sale__r.CSCUST__c,+Sale__r.Project__c,Sale__r.CSSTOR__c,+Sale__r.POSTRANSACTION__c,+Total__c,+SKU__c,+Unit_Price__c,+Quantity__c+FROM+JDA_Line__c+WHERE+Sale__r.POSTRANSACTION__c+=+%27${expected_transaction_id}%27   expected_status=200
    log   ${response3}
    Status Should Be    200
    Set Suite Variable    ${response3}

Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    ${actual_transaction_id}  Set variable   ${response3.json()['records'][0]['Sale__r']['POSTRANSACTION__c']}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${actual_transaction_id}  ${expected_transaction_id}
    ${actual_written_amount}  Set variable   ${response3.json()['records'][0]['Sale__r']['CSTAMT__c']}
    Run Keyword And Continue On Failure  Should be equal As Numbers  ${expected_written_amount}  ${actual_written_amount}
    ${actual_store}  Set variable   ${response3.json()['records'][0]['Sale__r']['CSSTOR__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_store}  ${actual_store}
    ${actual_sku1}  Set variable   ${response3.json()['records'][0]['SKU__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_skunumber1}  ${actual_sku1}
    ${actual_sku2}  Set variable   ${response3.json()['records'][1]['SKU__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_skunumber2}  ${actual_sku2}
    ${actual_sampleflag1}  Set variable   ${response3.json()['records'][0]['Sale__r']['Sample__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_sampleflag1}  ${actual_sampleflag1}
    ${actual_sampleflag2}  Set variable   ${response3.json()['records'][1]['Sale__r']['Sample__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_sampleflag2}  ${actual_sampleflag2}
    ${actual_customer}  Set variable   ${response3.json()['records'][0]['Sale__r']['CSCUST__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_customer}  ${actual_customer}
    ${actual_qty1}  Set variable   ${response3.json()['records'][0]['Quantity__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_qty1}  ${actual_qty1}
    ${actual_qty2}  Set variable   ${response3.json()['records'][1]['Quantity__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_qty2}  ${actual_qty2}
    ${actual_contractor}  Set variable   ${response3.json()['records'][0]['Sale__r']['Contractor_Number__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_contractor}  ${actual_contractor}
    ${actual_project id}  Set variable   ${response3.json()['records'][0]['Sale__r']['Project__c']}
    Run Keyword And Continue On Failure  Should not be empty  ${actual_project id}
   ${actual_unitprice1}  Set variable   ${response3.json()['records'][0]['Unit_Price__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_unitprice1}  ${actual_unitprice1}
    ${actual_unitprice2}  Set variable   ${response3.json()['records'][1]['Unit_Price__c']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_unitprice2}  ${actual_unitprice2}

Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Purchasing And Converted Is False
    [arguments]  ${param_opportunity}
    ${response5}   GET   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/  params=${param_opportunity}  headers=${SF_Authorization_Header}   expected_status=200
    log   ${response5}
    ${actual_stage}  Set variable   ${response5.json()['records'][0]['StageName']}
    Run Keyword And Continue On Failure  Should be equal  Purchasing  ${actual_stage}
    ${actual_convertedflag}  Set variable   ${response5.json()['records'][0]['IsConverted__c']}
    Run Keyword And Continue On Failure  Should be equal As Strings  False  ${actual_convertedflag}
    ${actual_saleamount}  Set variable   ${response5.json()['records'][0]['TotalSales__c']}
    Run Keyword And Continue On Failure  Should be equal As Numbers  ${expected_written amount}  ${actual_saleamount}

Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Installation And Converted Is True
    [arguments]  ${param_opportunity}
    ${response5}   GET   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/  params=${param_opportunity}  headers=${SF_Authorization_Header}   expected_status=200
    log   ${response5}
    ${actual_stage}  Set variable   ${response5.json()['records'][0]['StageName']}
    Run Keyword And Continue On Failure  Should be equal  Installation  ${actual_stage}
    ${actual_convertedflag}  Set variable   ${response5.json()['records'][0]['IsConverted__c']}
    Run Keyword And Continue On Failure  Should be equal As Strings  True  ${actual_convertedflag}
    ${actual_saleamount}  Set variable   ${response5.json()['records'][0]['TotalSales__c']}
    Run Keyword And Continue On Failure  Should be equal As Numbers  ${expected_written amount}  ${actual_saleamount}

Make A Get Request To Validate Quote Status Is Tendered for Homeowner
    ${response6}   GET   https://flooranddecor--devint.sandbox.my.salesforce.com/services/apexrest/v1/quote/0Q029000000KzLj?  headers=${SF_Authorization_Header}   expected_status=200
    log   ${response6}
    ${quote_status}  Set variable   ${response6.json()['quote']['Status__c']}
    Should be equal  Tendered  ${quote_status}

Make A Get Request To Validate Quote Status Is Tendered for Pro
    ${response6}   GET   https://flooranddecor--devint.sandbox.my.salesforce.com/services/apexrest/v1/quote/0Q029000000KzOE?  headers=${SF_Authorization_Header}   expected_status=200
    log   ${response6}
    ${quote_status}  Set variable   ${response6.json()['quote']['Status__c']}
    Should be equal  Tendered  ${quote_status}

Make A Get Request To Validate Point Events for Pro
    ${response7}   GET   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v53.0/query/  params=${params_pointevents}   headers=${SF_Authorization_Header}  expected_status=200
    log   ${response7}
    ${actual_eventpoints}  Set variable  ${response7.json()['records'][0]['Points__c']}
    Should be equal  ${expected_event_points}  ${actual_eventpoints}

Validate The Sale Line Item In Salesforce For The Customer
    [Arguments]  ${Customer_Number}  ${Expected_SKU_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${Sales_Id} =  Get The Sales_Id For The Order Made By The Customer  ${SF_Authorization_Header}  ${Customer_Number}
    Get The Sale Line Item Details For The Order  ${SF_Authorization_Header}  ${Sales_Id}  ${Expected_SKU_Number}
    Verify SKU Number From The Sale Line Item Matches With The Value  	${Expected_SKU_Number}
    Verify Sample Flag From The Sale Line Item Matches With The Value  True

Get The Sales_Id For The Order Made By The Customer
    [Arguments]  ${SF_Authorization_Header}  ${Customer_Number}
    ${SF_Sales_ID_Query} =  CATENATE  SEPARATOR=+  q=SELECT  POSTRANSACTION__c  FROM  JDA_Sale__c  WHERE  CSCUST__c='${Customer_Number}'
    ${GET_SF_Sale_Response} =  Get  url=${SF_Query_URL}  params=${SF_Sales_ID_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Sale_Response}
    Set Test Variable    ${GET_SF_Sale_Response}
    ${SaleId_SF} =  set variable  ${GET_SF_Sale_Response.json()['records'][0]["POSTRANSACTION__c"]}
    log  ${SaleId_SF}
    RETURN  ${SaleId_SF}


Get The Sale Line Item Details For The Order
    [Arguments]  ${SF_Authorization_Header}  ${Sales_Id}  ${Expected_SKU_Number}
    ${SF_Sales_LineItem_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Sample__c  FROM  JDA_Line__c  WHERE  Original_Transaction_Number__c='${Sales_Id}'  AND  SKU__c='${Expected_SKU_Number}'
    ${GET_SF_SaleLineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_Sales_LineItem_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_SaleLineItem_Response}
    Set Test Variable    ${GET_SF_SaleLineItem_Response}

Verify SKU Number From The Sale Line Item Matches With The Value
    [Arguments]  ${Expected_SKU_Number}
    ${SaleLineItem_SKU_Number_SF} =  set variable  ${GET_SF_SaleLineItem_Response.json()['records'][0]["SKU__c"]}
    log  ${SaleLineItem_SKU_Number_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleLineItem_SKU_Number_SF}  ${Expected_SKU_Number}  ignore_case=True

Verify Sample Flag From The Sale Line Item Matches With The Value
    [Arguments]  ${Expected_Sample_Flag}
    ${SaleLineItem_SampleFlag_SF} =  set variable  ${GET_SF_SaleLineItem_Response.json()['records'][0]["Sample__c"]}
    log  ${SaleLineItem_SampleFlag_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleLineItem_SampleFlag_SF}  ${Expected_Sample_Flag}  ignore_case=True


