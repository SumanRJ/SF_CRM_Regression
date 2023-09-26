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

Initialize Data For Remote Buy Fulfillment
   [Arguments]  ${Quote_Id}  ${Created_By}

   ${Fulfillments}=   Create Dictionary
                        ...   deliveryType           PICKUP_LATER
                        ...   fulfillmentName        RemoteBuy_9
                        ...   fulfillmentStore       106
                        ...   fulfillmentStoreName   Kennesaw


   ${Fulfillments_List}=  Create List  ${Fulfillments}

   ${Fulfillment_Body}=  Create Dictionary
                          ...  createdBy        ${Created_By}
                          ...  fulfillments    ${Fulfillments_List}
                          ...  quoteId         ${Quote_Id}

   Set Test Variable    ${Fulfillment_Body}
   [Return]  ${Fulfillment_Body}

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

Get The Quote Fulfillments Details From SF By Passing The Post Query
    [Arguments]  ${Project_Query_URL}  ${Quote_Id}  ${Headers}
    ${Quote_Query_Body} =  Create dictionary   query  {quote(id: "${Quote_Id}") {id name fulfillments {id fulfillmentStore fulfillmentStoreName shippingAddress {firstName lastName email phoneNumber addressLine1 addressLine2 city state zipCode} deliveryType fulfillmentName lineItemId shippingType} lineItems {id skuNumber price} projectDetails {name jobName}}}
    ${Quote_Validation_Response}=  POST  ${Project_Query_URL}  json=${Quote_Query_Body}  headers=${Headers}  expected_status=200
    Log  ${Quote_Validation_Response}
    Set Test Variable  ${Quote_Validation_Response}
    [Return]  ${Quote_Validation_Response}


Validate The Quote Fulfillment Details In SF
    [Arguments]  ${Fulfillments_Data_Dict}  ${Fulfillment_Id}  ${Line_Items_Data_Dict}
    Validate Quote ID From SF Matches With The Value  ${Fulfillments_Data_Dict['quoteId']}
    Validate Quote Fulfillment Id From SF Matches With The Value  ${Fulfillment_Id}
    Validate Quote Fulfillment Type From SF Matches With The Value  ${Fulfillments_Data_Dict['fulfillments'][0]['deliveryType']}
    Validate Quote Fulfillment Name From SF Matches With The Value  ${Fulfillments_Data_Dict['fulfillments'][0]['fulfillmentName']}
    Validate Quote Fulfillment Store From SF Matches With The Value  ${Fulfillments_Data_Dict['fulfillments'][0]['fulfillmentStore']}
    Validate Quote Fulfillment Shipping Address From SF  ${Fulfillments_Data_Dict['fulfillments'][0]['shippingAddress']}
    Validate The SKU Number In The Quote From SF Matches With The Value  ${Line_Items_Data_Dict[0]['skuNumber']}

Validate The RB Quote Fulfillment Details In SF
    [Arguments]  ${Fulfillments_Data_Dict}  ${Fulfillment_Id}  ${Line_Items_Data_Dict}
    Validate Quote ID From SF Matches With The Value  ${Fulfillments_Data_Dict['quoteId']}
    Validate Quote Fulfillment Id From SF Matches With The Value  ${Fulfillment_Id}
    Validate Quote Fulfillment Type From SF Matches With The Value  ${Fulfillments_Data_Dict['fulfillments'][0]['deliveryType']}
    Validate Quote Fulfillment Name From SF Matches With The Value  ${Fulfillments_Data_Dict['fulfillments'][0]['fulfillmentName']}
    Validate Quote Fulfillment Store From SF Matches With The Value  ${Fulfillments_Data_Dict['fulfillments'][0]['fulfillmentStore']}
    Validate The SKU Number In The Quote From SF Matches With The Value  ${Line_Items_Data_Dict[0]['skuNumber']}

Validate The SKU Number In The Quote From SF Matches With The Value
    [Arguments]  ${Expected_SKU_Number}
    ${Actual_SKU_Number}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['lineItems'][0]['skuNumber']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_SKU_Number}  ${Expected_SKU_Number}


Validate Quote ID From SF Matches With The Value
    [Arguments]  ${Expected_Quote_Id}
    ${Actual_QuoteId}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['id']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_QuoteId}  ${Expected_Quote_Id}

Validate Quote Fulfillment Id From SF Matches With The Value
    [Arguments]  ${Expected_Fulfillment_Id}
    ${Actual_Fulfillment_Id}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['fulfillments'][0]['id']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Fulfillment_Id}  ${Expected_Fulfillment_Id}

Validate Quote Fulfillment Type From SF Matches With The Value
    [Arguments]  ${Expected_Delivery_Type}
    ${Actual_Delivery_Type}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['fulfillments'][0]['deliveryType']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Delivery_Type}  ${Expected_Delivery_Type}  ignore_case=True

Validate Quote Fulfillment Name From SF Matches With The Value
    [Arguments]  ${Expected_Fulfillment_Name}
    ${Actual_Fulfillment_Name}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['fulfillments'][0]['fulfillmentName']}
    Run Keyword And Continue On Failure  Should be equal as strings   ${Actual_Fulfillment_Name}  ${Expected_Fulfillment_Name}  ignore_case=True

Validate Quote Fulfillment Store From SF Matches With The Value
    [Arguments]  ${Expected_Fulfillment_Store}
    ${Actual_Fulfillment_Store}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['fulfillments'][0]['fulfillmentStore']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Fulfillment_Store}  ${Expected_Fulfillment_Store}

Validate Quote Fulfillment Shipping Address From SF
    [Arguments]  ${Shipping_Address_Dict}
    Validate Address Line 1 From SF Matches With The Value  ${Shipping_Address_Dict['addressLine1']}
    Validate Shipping Phone Number From SF Matches With The Value  ${Shipping_Address_Dict['phoneNumber']}
    Validate Shipping Email From SF Matches With The Value  ${Shipping_Address_Dict['email']}

Validate Address Line 1 From SF Matches With The Value
    [Arguments]  ${Expected_Address_Line1}
    ${Actual_Address_Line1}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['fulfillments'][0]['shippingAddress']['addressLine1']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Address_Line1}  ${Expected_Address_Line1}  ignore_case=True


Validate Shipping Phone Number From SF Matches With The Value
    [Arguments]  ${Expected_Shipping_PhoneNumber}
    ${Actual_Shipping_PhoneNumber}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['fulfillments'][0]['shippingAddress']['phoneNumber']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Shipping_PhoneNumber}  ${Expected_Shipping_PhoneNumber}

Validate Shipping Email From SF Matches With The Value
    [Arguments]  ${Expected_Shipping_Email}
    ${Actual_Shipping_Email}  Set variable   ${Quote_Validation_Response.json()['data']['quote']['fulfillments'][0]['shippingAddress']['email']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Shipping_Email}  ${Expected_Shipping_Email}  ignore_case=True


