*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   MyprojectQuoteAPI.robot




*** Variables ***

*** Keywords ***

Intialize data for Fulfillment Id API
   ${createdBy}=   Create Dictionary
                    ...   name        System Administrator
                    ...   id          104
                    ...   timestamp   102020-11-16T14:09:34.064
                    ...   type        SYSTEM
                    ...   system      MY_PROJECT

   ${fulfillments}=   Create Dictionary
                    ...   deliveryType       PICKUP_LATER
                    ...   fulfillmentName     Name
                    ...   fulfillmentStore    104
                    ...   fulfillmentStoreName   Dallas
   ${fulfillments_list}=  Create List  ${fulfillments}


   ${fulfillment_body}=  Create Dictionary

                    ...  createdBy        ${createdBy}
                    ...  fulfillments    ${fulfillments_list}
                    ...  quoteId         ${quote_id}
   Set Test Variable    ${fulfillment_body}

Fulfillment creation through API
    Intialize data for Fulfillment Id API
    log  ${fulfillment_body}

    ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
    log  ${headers}
    ${Fulfillment_response}=  POST  https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-quote-fulfillments  json=${fulfillment_body}  headers=${headers}  expected_status=201
    log  ${Fulfillment_response}
    Set Test Variable   ${Fulfillment_response}
Get fulfillment id From The Response of API
     ${Fulfillment_id_response}   Set variable    ${Fulfillment_response.json()['data'][0]['id']}
    log    ${Fulfillment_id_response}
    Set Test Variable   ${Fulfillment_id_response}