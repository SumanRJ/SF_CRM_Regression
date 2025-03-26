*** Settings ***
Library               RequestsLibrary
Library               String

#Declare test data for IME Quote creation
*** Variables ***
${expected_customerid}=   910004648
${room}=   kitchen
${expected_store}=  104
${expected_status}=  Quoted
${expected_emailid}=  ime@automate1.com
${expected_affiliateid}=  798789
${expected_price_specific}=   ${19.9}
${expected_price_generic}=   ${0.0}
${expected_unitprice_specific}=  ${1.99}
${expected_unitprice_generic}=  ${0.0}
${expected_boxqty_specific}=  ${10}
${expected_boxqty_generic}=  ${0}
${expected_totalprice_specific}=  ${19.9}
${expected_totalprice_generic}=  ${0.0}
${expected_sku}=  911103865
${expected_genericflag}=  ${False}
${expected_genericsku}=  B7PG
${expected_genericflaggenericsku}=  ${True}
${expected_qty}=  ${10}

*** Keywords ***

Create IME Quote With Specific SKU
    [Arguments]  ${customernumber}
    ${expected_QuoteId}=    Generate Random String    length=6  chars=[NUMBERS]
    ${expected_quote_result}=  Convert To String  IME${expected_QuoteId}
    ${rooms}=  Create List  ${room}
    ${areas}=  Create List  floor
    ${sku1}=   Create Dictionary
                ...   sku   911103865
                ...   description   Mix Aran Stone Anti-Slip Porce
                ...   qty   10
                ...   uom   sq.ft
                ...   boxQty   10
                ...   isGeneric   0
    ${products}  Create List   ${sku1}
    &{IME_Quote_Json_body}=     Create Dictionary
                                ...  storeNumber   ${expected_store}
                                ...  customerId   ${customernumber}
                                ...  createDate   2023-07-29 19:01:25.107
                                ...  affiliateId   798789
                                ...  woId       189375211119
                                ...  quoteId    ${expected_QuoteId}
                                ...  rooms      ${rooms}
                                ...  areas      ${areas}
                                ...  products   ${products}


    @{IME_Quote_Json}  Create List   ${IME_Quote_Json_body}
    ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  e312ce7ee7f5444ebbab599ae3de150e
    log  ${headers}
    ${IME_Quote_response}=  POST   https://api-dev.flooranddecor.com/ime-quote-proxy-service/v1.0.0/ime/create-quote  json=@{IME_Quote_Json}  headers=${headers}  expected_status=200
    log  ${IME_Quote_response}
    Set Test Variable    ${IME_Quote_response}
    RETURN  IME${expected_QuoteId}

Create IME Quote with generic and specific SKU's using API
   [Arguments]  ${customernumber}
   ${expected_QuoteId}=    Generate Random String    length=6  chars=[NUMBERS]
   ${int_quantity} =  Convert To Integer    10
   ${expected_quote_result}=  Convert To String  IME${expected_QuoteId}
   log  ${expected_QuoteId}
   log  ${expected_quote_result}
   Set Test Variable    ${expected_quote_result}
    ${rooms}=  Create List  ${room}
    ${sku1}=   Create Dictionary
    ...   sku   ${expected_sku}
    ...   description   Mix Aran Stone Anti-Slip Porce
    ...   qty   ${int_quantity}
    ...   boxQty   ${int_quantity}
    ...   uom   sq.ft
    ...   isGeneric   0
    ${sku2}=   Create Dictionary
    ...   sku   ${expected_genericsku}
    ...   description   4 Paint Grade Baseboard
    ...   qty   ${int_quantity}
    ...   uom   sticks
    ...   isGeneric   1
    ${products}  Create List   ${sku1}   ${sku2}
    &{IME_Quote_Json_body}=     Create Dictionary
    ...  storeNumber   ${expected_store}
    ...  customerId   ${customernumber}
    ...  createDate   2022-01-04 19:01:25.107
    ...  affiliateId   ${expected_affiliateid}
    ...  woId   189375211119
    ...  quoteId    ${expected_QuoteId}
    ...  rooms      ${rooms}
    ...  products   ${products}

    log  ${IME_Quote_Json_body.items()}
    @{IME_Quote_Json}  Create List   ${IME_Quote_Json_body}
    log  ${IME_Quote_Json_body}
    ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  e312ce7ee7f5444ebbab599ae3de150e
    log  ${headers}

    ${IME_Quote_response}=  POST   https://api-dev.flooranddecor.com/ime-quote-proxy-service/v1.0.0/ime/create-quote  json=@{IME_Quote_Json}  headers=${headers}  expected_status=200
    log  ${IME_Quote_response}
    Set Test Variable    ${IME_Quote_response}
    RETURN  IME${expected_QuoteId}

Create IME Quote with generic SKU's using API
   ${expected_QuoteId}=    Generate Random String    length=6  chars=[NUMBERS]
   ${expected_quote_result}=  Convert To String  IME${expected_QuoteId}
   log  ${expected_QuoteId}
   log  ${expected_quote_result}
   Set Test Variable    ${expected_quote_result}
   ${rooms}=  Create List  ${room}
   ${sku2}=   Create Dictionary
    ...   sku   ${expected_genericsku}
    ...   description   4 Paint Grade Baseboard
    ...   qty   10
    ...   uom   sticks
    ...   isGeneric   1
    ${products}  Create List  ${sku2}
    ${IME_Quote_Json_body}=     Create Dictionary
    ...  storeNumber   ${expected_store}
    ...  customerId   ${expected_customerid}
    ...  createDate   2022-01-04 19:01:25.107
    ...  affiliateId   ${expected_affiliateid}
    ...  woId   189375211119
    ...  quoteId    ${expected_QuoteId}
    ...  rooms      ${rooms}
    ...  products   ${products}

    log  ${IME_Quote_Json_body.items()}
    ${IME_Quote_Json}  Create List   ${IME_Quote_Json_body}

    ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  e312ce7ee7f5444ebbab599ae3de150e
    log  ${headers}
    ${IME_Quote_response}=  POST   https://api-dev.flooranddecor.com/ime-quote-proxy-service/v1.0.0/ime/create-quote  json=${IME_Quote_Json}  headers=${headers}  expected_status=200
    log  ${IME_Quote_response}
    Set Test Variable    ${IME_Quote_response}

Validate Quote response from SF with expected values
    Validate Quote id is matching with expected quote id
    Validate Store information on IME quote in SF is matching with expected value
    Validate Quote status in SF is matching with expected value
    Validate customer id on IME quote is matching with expected customer id
    Validate customer email id on IME quote is matching with expected customer email id
    Validate affiliate id on IME quote in SF is matching with expected affiliate id
    Validate specific sku Price on IME quote in SF is matching with expected price
    Validate Unit Price on IME quote in SF is matching with expected Unit price
    Validate box quantity on IME quote in SF is matching with expected box quantity
    Validate total Price on IME quote in SF is matching with expected total price
    Validate Specific sku on IME quote in SF is matching with expected Specific sku
    Validate Generic flag on Specific sku in IME quote is matching with expected generic flag on Specific sku
    Validate Generic sku on IME quote in SF is matching with expected generic sku
    Validate Generic flag on Generic sku in IME quote is matching with expected generic flag on Generic sku
    Validate quantity on IME quote in SF is matching with expected quantity

Validate IME Generic Quote response from SF with expected values
    Validate Quote id is matching with expected quote id
    Validate Store information on IME quote in SF is matching with expected value
    Validate Quote status in SF is matching with expected value
    Validate customer id on IME quote is matching with expected customer id
    Validate customer email id on IME quote is matching with expected customer email id
    Validate affiliate id on IME quote in SF is matching with expected affiliate id
    Validate generic sku Price on IME quote in SF is matching with expected price
    Validate Unit Price on generic IME quote in SF is matching with expected Unit price
    Validate box quantity for generic IME quote in SF is matching with expected box quantity
    Validate total Price on IME generic quote in SF is matching with expected total price
    Validate Generic sku on IME quote in SF is matching with expected generic sku
    Validate Generic flag on Generic sku in IME quote is matching with expected generic flag on Generic sku
    Validate quantity on IME quote in SF is matching with expected quantity



Validate Quote id is matching with expected quote id
    ${actual_quote_result}  Set variable   ${IME_Quote_response.json()['data']['id']}
    Should be equal  ${expected_quote_result}  ${actual_quote_result}
Validate Store information on IME quote in SF is matching with expected value
    ${actual_store}  Set variable   ${IME_Quote_response.json()['data']['store']}
    Should be equal  ${expected_store}  ${actual_store}
Validate Quote status in SF is matching with expected value
    ${actual_status}  Set variable   ${IME_Quote_response.json()['data']['status']}
    Should be equal  ${expected_status}  ${actual_status}
Validate customer id on IME quote is matching with expected customer id
    ${actual_customerid}  Set variable   ${IME_Quote_response.json()['data']['customerInfo']['customerNumber']}
    Should be equal  ${expected_customerid}  ${actual_customerid}
Validate customer email id on IME quote is matching with expected customer email id
    ${actual_emailid}  Set variable   ${IME_Quote_response.json()['data']['customerInfo']['email']}
    Should be equal  ${expected_emailid}  ${actual_emailid}
Validate affiliate id on IME quote in SF is matching with expected affiliate id
    ${actual_affiliateid}  Set variable   ${IME_Quote_response.json()['data']['associateInfo']['userId']}
    Should be equal  ${expected_affiliateid}  ${actual_affiliateid}
Validate specific sku Price on IME quote in SF is matching with expected price
    ${actual_price}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['price']}
    Should be equal  ${expected_price_specific}  ${actual_price}
Validate generic sku Price on IME quote in SF is matching with expected price
    ${actual_price}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['price']}
    Should be equal  ${expected_price_generic}  ${actual_price}
Validate Unit Price on IME quote in SF is matching with expected Unit price
    ${actual_unitprice}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems']    [1]['unitPrice']}
    Should be equal  ${expected_unitprice_specific}  ${actual_unitprice}
Validate Unit Price on generic IME quote in SF is matching with expected Unit price
    ${actual_unitprice}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][0]['unitPrice']}
    Should be equal  ${expected_unitprice_generic}  ${actual_unitprice}
Validate box quantity on IME quote in SF is matching with expected box quantity
    ${actual_boxqty}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][1]['boxQty']}
    Should be equal  ${expected_boxqty_specific}  ${actual_boxqty}
Validate box quantity for generic IME quote in SF is matching with expected box quantity
    ${actual_boxqty}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][0]['boxQty']}
    Should be equal  ${expected_boxqty_generic}  ${actual_boxqty}
Validate total Price on IME quote in SF is matching with expected total price
    ${actual_totalprice}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][1]['totalPrice']}
    Should be equal  ${expected_totalprice_specific}  ${actual_totalprice}
Validate total Price on IME generic quote in SF is matching with expected total price
    ${actual_totalprice}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][0]['totalPrice']}
    Should be equal  ${expected_totalprice_generic}  ${actual_totalprice}
Validate Specific sku on IME quote in SF is matching with expected Specific sku
    ${actual_sku}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][1]['product']['sku']}
    Should be equal  ${expected_sku}  ${actual_sku}
Validate Generic flag on Specific sku in IME quote is matching with expected generic flag on Specific sku
    ${actual_genericflag}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][1]['product']['generic']}
    Should be equal  ${expected_genericflag}  ${actual_genericflag}
Validate Generic sku on IME quote in SF is matching with expected generic sku
    ${actual_genericsku}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][0]['product']['sku']}
    Should be equal  ${expected_genericsku}  ${actual_genericsku}
Validate Generic flag on Generic sku in IME quote is matching with expected generic flag on Generic sku
    ${actual_genericflaggenericsku}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][0]['product']['generic']}
    Should be equal  ${expected_genericflaggenericsku}  ${actual_genericflaggenericsku}
Validate quantity on IME quote in SF is matching with expected quantity
     ${actual_qty}  Set variable   ${IME_Quote_response.json()['data']['areas'][0]['lineItems'][0]['quantity']}
    Should be equal  ${expected_qty}  ${actual_qty}

