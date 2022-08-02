*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   MyprojectQuoteAPI.robot




*** Variables ***

*** Keywords ***

Initialize Data For Shipping Fulfillment
    [Arguments]  ${Quote_Id}  ${Shipping_Address}  ${Created_By}

    ${Fulfillments}=   Create Dictionary
                        ...   deliveryType           SHIPPING
                        ...   fulfillmentName        Shipping_1
                        ...   fulfillmentStore       104
                        ...   fulfillmentStoreName   Dallas
                        ...   shippingAddress        ${Shipping_Address}

    ${Fulfillments_List}=  Create List  ${Fulfillments}

    ${Fulfillment_Body}=  Create Dictionary
                          ...  createdBy        ${Created_By}
                          ...  fulfillments    ${Fulfillments_List}
                          ...  quoteId         ${Quote_Id}

   Set Test Variable    ${Fulfillment_Body}
   [Return]  ${Fulfillment_Body}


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

Create Fulfillments Request For The Project
    [Arguments]  ${Fulfillment_URL}  ${Fulfillment_Body}  ${Headers}

    ${Fulfillment_response}=  POST  https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-quote-fulfillments  json=${fulfillment_body}  headers=${headers}  expected_status=201
    log  ${Fulfillment_response}
    Set Test Variable   ${Fulfillment_response}
    [Return]  ${Fulfillment_response}

Fulfillment creation through API
    Intialize data for Fulfillment Id API
    log  ${fulfillment_body}

    ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
    log  ${headers}
    ${Fulfillment_response}=  POST  https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-quote-fulfillments  json=${fulfillment_body}  headers=${headers}  expected_status=201
    log  ${Fulfillment_response}
    Set Test Variable   ${Fulfillment_response}

Get Fulfillment Id From The Response
    [Arguments]  ${Fulfillment_Response}

    ${Fulfillment_Id} =   Set variable    ${Fulfillment_Response.json()['data'][0]['id']}
    log    ${Fulfillment_Id}
    Set Test Variable   ${Fulfillment_Id}
    [Return]  ${Fulfillment_Id}

Get fulfillment id From The Response of API
    ${Fulfillment_id_response}   Set variable    ${Fulfillment_response.json()['data'][0]['id']}
    log    ${Fulfillment_id_response}
    Set Test Variable   ${Fulfillment_id_response}