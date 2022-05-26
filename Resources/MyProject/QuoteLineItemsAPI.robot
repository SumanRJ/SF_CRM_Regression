*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   MyprojectQuoteAPI.robot
Resource   ProjectFulfillmentAPI.robot

*** Variables ***


*** Keywords ***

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
