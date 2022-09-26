*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   MyprojectQuoteAPI.robot
Resource   ProjectFulfillmentAPI.robot

*** Variables ***


*** Keywords ***

Initialize Post Data For Quote Line Items
    [Arguments]  ${Area_Id}  ${Quote_Id}  ${Fulfillment_Id}  ${Created_By}

    ${SKU1}=    Create Dictionary
                ...   skuNumber      ${expected_SKU1}
                ...   quantity       10
                ...   areaId         ${Area_Id}
                ...   fulfillment    true
                ...   fulfillmentId  ${Fulfillment_Id}

    ${LineItems}  Create List  ${SKU1}

    ${Post_Body_LineItems}=  Create Dictionary
                             ...    quoteId          ${Quote_Id}
                             ...    lineItems        ${LineItems}
                             ...    createdBy        ${Created_By}

    Set Test Variable    ${Post_Body_LineItems}
    [Return]  ${Post_Body_LineItems}

Create Quote Line Items Request For The Project
    [Arguments]  ${Quote_LineItems_URL}  ${Quote_LineItems_Body}  ${Headers}

    ${Quote_LineItems_Response}=  POST  ${Quote_LineItems_URL}  json=${Quote_LineItems_Body}  headers=${Headers}  expected_status=201
    log  ${Quote_LineItems_Response}
    Set Test Variable   ${Quote_LineItems_Response}
    [Return]  ${Quote_LineItems_Response}

Creating Quote line items for a quote through API

   ${createdBy}=   Create Dictionary
                ...   name        Automation
                ...   id          102
                ...   type        ASSOCIATE
                ...   system      MY_PROJECT

   ${SKU1}=      Create Dictionary
                ...   skuNumber   ${expected_SKU1}
                ...   quantity      10
                ...   areaId        ${project_areaid}
                ...   fulfillment   true
                ...   fulfillmentId  ${Fulfillment_id_response}

   ${lineItems}  Create List  ${SKU1}

   ${body5}=  Create Dictionary
              ...    quoteId          ${quote_id}
              ...    lineItems        ${lineItems}
              ...    createdBy        ${createdBy}


   log  ${body5}
   ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
   log  ${headers}
   ${quote_lineitems_response}=  POST  https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-quote-line-items  json=${body5}  headers=${headers}  expected_status=201
   log  ${quote_lineitems_response}
   Set Test Variable   ${quote_lineitems_response}


Get Quote line id From The Response of API
    ${Quote_lineid}   Set variable    ${quote_lineitems_response.json()['data'][0]['id']}
    log    ${Quote_lineid}
    Set Test Variable   ${Quote_lineid}

Get Quote line Items Id From The Response
    [Arguments]  ${Quote_LineItems_Response}
    ${Quote_lineItemsId}   Set variable    ${Quote_LineItems_Response.json()['data'][0]['id']}
    log    ${Quote_lineItemsId}
    Set Test Variable   ${Quote_lineItemsId}
    [Return]  ${Quote_lineItemsId}