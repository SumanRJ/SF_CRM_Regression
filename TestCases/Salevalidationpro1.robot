*** Settings ***
Library               RequestsLibrary

#Scenario - Validate Sale,opportunity and point events for a PPR enrolled Pro when Sale is created with Quote id and more than $100

*** Variables ***
#Declare test data for Sale and opportunity validation

${expected_written amount}   ${110.0}
${expected_transaction_id}  6015917065
${expected_moQuoteId__c}  MQ104CKBTCGNDLT
${expected_store}       789
${expected_skunumber1}  100112689
${expected_skunumber2}  100584390
${expected_sampleflag1}  ${false}
${expected_sampleflag2}  ${false}
${expected_customer}      104075532
${expected_qty1}        ${10.0}
${expected_qty2}        ${5.0}
${expected_unitprice1}  ${0.85}
${expected_unitprice2}  ${5.0}
${expected_contractor}  0032900000ZwDXPAA3
${expected_stage}       Installation
${expected_convertedflag}   ${true}
${expected_quotestatus}  Tendered
${expected_event_points}  ${33.5}


${param} =  SEPARATOR=
    ...    grant_type=password&username=***REMOVED_SERVICE_ACCOUNT***&
    ...    password=***REMOVED_SF_AUTH_PASSWORD***&
    ...    client_id=***REMOVED_SF_CLIENT_ID***&
    ...    client_secret=***REMOVED_SF_CLIENT_SECRET***

${params2}=   q=SELECT+StageName,+TotalSales__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000DjUJ6%27

${params3}=   q=SELECT+Points__c+from+Point_Event__c+where+Sale_Customer_Number__c+=+%27104075532%27
*** Test Cases ***

    
Sale Validation
    #get access token and post Sale transaction
    ${response}=    POST  https://flooranddecor--devint.my.salesforce.com/services/oauth2/token  params=${param}   expected_status=200
    ${access_token}  Set variable   ${response.json()['access_token']}
    log    ${access_token}
    ${body}=  Create Dictionary 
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
 
    #Get sale token
    ${headers}=    Create Dictionary    Authorization    Bearer ${access_token}
    ${response2}   POST   https://flooranddecor--devint.my.salesforce.com/services/data/v41.0/sobjects/newsale__e  json=${body}   headers=${headers}  expected_status=201
    log   ${response2}
    ${actual_response_status}  Set variable   ${response2.json()['success']}
    Should be True   ${actual_response_status}
    Sleep  30sec
    ${response3}   GET   https://flooranddecor--devint.my.salesforce.com/services/data/v52.0/query/  headers=${headers}   params=q=SELECT+Id,+Sale__r.Sample__c,+Sale__r.CSTAMT__c,+Sale__r.Contractor_Number__c,+Sale__r.CSCUST__c,+Sale__r.Project__c,Sale__r.CSSTOR__c,+Sale__r.POSTRANSACTION__c,+Total__c,+SKU__c,+Unit_Price__c,+Quantity__c+FROM+JDA_Line__c+WHERE+Sale__r.POSTRANSACTION__c+=+%27${expected_transaction_id}%27   expected_status=200
    log   ${response3}
    #Validate Sale in SF with expected values
    ${actual_transaction_id}  Set variable   ${response3.json()['records'][0]['Sale__r']['POSTRANSACTION__c']}
    Should be equal  ${expected_transaction_id}  ${actual_transaction_id}
    ${actual_written_amount}  Set variable   ${response3.json()['records'][0]['Sale__r']['CSTAMT__c']}
    Should be equal  $${expected_written_amount}  $${actual_written_amount}
    ${actual_store}  Set variable   ${response3.json()['records'][0]['Sale__r']['CSSTOR__c']}
    Should be equal  ${expected_store}  ${actual_store}
    ${actual_sku1}  Set variable   ${response3.json()['records'][0]['SKU__c']}
    Should be equal  ${expected_skunumber1}  ${actual_sku1}
    ${actual_sku2}  Set variable   ${response3.json()['records'][1]['SKU__c']}
    Should be equal  ${expected_skunumber2}  ${actual_sku2}
    ${actual_sampleflag1}  Set variable   ${response3.json()['records'][0]['Sale__r']['Sample__c']}
    Should be equal  ${expected_sampleflag1}  ${actual_sampleflag1}
    ${actual_sampleflag2}  Set variable   ${response3.json()['records'][1]['Sale__r']['Sample__c']}
    Should be equal  ${expected_sampleflag2}  ${actual_sampleflag2}
    ${actual_customer}  Set variable   ${response3.json()['records'][0]['Sale__r']['CSCUST__c']}
    Should be equal  ${expected_customer}  ${actual_customer}
    ${actual_qty1}  Set variable   ${response3.json()['records'][0]['Quantity__c']}
    Should be equal  ${expected_qty1}  ${actual_qty1}
    ${actual_qty2}  Set variable   ${response3.json()['records'][1]['Quantity__c']}
    Should be equal  ${expected_qty2}  ${actual_qty2}
    ${actual_contractor}  Set variable   ${response3.json()['records'][0]['Sale__r']['Contractor_Number__c']}
    Should be equal  ${expected_contractor}  ${actual_contractor}
  
   ${actual_unitprice1}  Set variable   ${response3.json()['records'][0]['Unit_Price__c']}
    Should be equal  ${expected_unitprice1}  ${actual_unitprice1}
    ${actual_unitprice2}  Set variable   ${response3.json()['records'][1]['Unit_Price__c']}
    Should be equal  ${expected_unitprice2}  ${actual_unitprice2}
    #Get Token for opportunity
   ${response4}=    POST  https://flooranddecor--devint.my.salesforce.com/services/oauth2/token?  params=grant_type=password&username=svc_moquote@flooranddecor.com.devint&password=4ABKH29mqS8M7NtZFSFb3vn3CAfMO8gS2NqJg4rTU2nExCQjG&client_id=***REMOVED_SF_CLIENT_ID***&client_secret=***REMOVED_SF_CLIENT_SECRET***  expected_status=200
    ${access_token2}  Set variable   ${response4.json()['access_token']}
    log    ${access_token2}
    ${headers2}=    Create Dictionary    Authorization    Bearer ${access_token2} 
     #Validating opportunity from SF to expected values
    ${response5}   GET   https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/  params=${params2}  headers=${headers2}   expected_status=200
    log   ${response5}
    ${actual_stage}  Set variable   ${response5.json()['records'][0]['StageName']}
    Should be equal  ${expected_stage}  ${actual_stage}
    ${actual_convertedflag}  Set variable   ${response5.json()['records'][0]['IsConverted__c']}
    Should be equal  ${expected_convertedflag}  ${actual_convertedflag}
    ${actual_saleamount}  Set variable   ${response5.json()['records'][0]['TotalSales__c']}
    Should be equal  ${expected_written amount}  ${actual_saleamount}
    
    #Validate Quote data in SF
    ${response6}   GET   https://flooranddecor--devint.my.salesforce.com/services/apexrest/v1/quote/0Q029000000CWJs?  headers=${headers2}   expected_status=200
    log   ${response6}
    ${quote_status}  Set variable   ${response6.json()['quote']['Status__c']}
    Should be equal  ${expected_quotestatus}  ${quote_status}
    
    #Validate points on Point events  in SF
    ${response7}   GET   https://flooranddecor--devint.my.salesforce.com/services/data/v53.0/query/  params=${params3}   headers=${headers}  expected_status=200
    log   ${response7}
    ${actual_eventpoints}  Set variable  ${response7.json()['records'][0]['Points__c']}
    Should be equal  ${expected_event_points}  ${actual_eventpoints}
    
   