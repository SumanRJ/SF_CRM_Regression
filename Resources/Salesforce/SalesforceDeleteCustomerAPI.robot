*** Settings ***
Resource    SalesforceContactAPI.robot

*** Variables ***
${SF_QueryAPI_URL}            https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/


*** Keywords ***

Delete The Customer From Salesforce Through API
    [Documentation]  Deletes The Customer Record From Salesforce By Customer Number
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Delete The Customer Preference Record For The Contact    ${Customer_Number}
    Delete Customer Record From Salesforce    ${Customer_Number}

Delete The Customer From Salesforce Through API Internal DS
    [Documentation]  Deletes The Customer Record From Salesforce By Customer Number
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Delete The Customer Preference Record For The Contact    ${Customer_Number}
    Delete Customer Record From Salesforce    ${Customer_Number}
    
Delete The Customer Preference Record For The Contact
    [Documentation]  Deletes The Customer Preference Record From Salesforce
    [Arguments]    ${Customer_Number}
    ${SF_PreferenceID_Query} =  Catenate	  SEPARATOR=+	q=SELECT  Id  FROM  Communication_Preference__c  WHERE  Contact__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_PrefernceID_Response} =  Get  url=${SF_QueryAPI_URL}  params=${SF_PreferenceID_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_PrefernceID_Response}
    ${Customer_PreferenceId_SF} =  set variable  ${GET_SF_PrefernceID_Response.json()['records'][0]["Id"]}
    log  ${Customer_PreferenceId_SF}
    ${Delete_CustomerPreference_URL} =  Set Variable   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v54.0/sobjects/Communication_Preference__c/${Customer_PreferenceId_SF}
    ${Delete_CustomerPreference_Response} =  DELETE    url=${Delete_CustomerPreference_URL}    headers=${SF_Authorization_Header}   expected_status=any
    Status Should Be    204    ${Delete_CustomerPreference_Response}

Delete Customer Record From Salesforce
    [Documentation]  Deletes The Customer Record From Salesforce By Customer Number
    [Arguments]    ${Customer_Number}
    ${SF_ContactID_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Id  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_ContactID_Response} =  Get  url=${SF_QueryAPI_URL}  params=${SF_ContactID_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_ContactID_Response}
    ${Customer_ContactID_SF} =  set variable  ${GET_SF_ContactID_Response.json()['records'][0]["Id"]}
    log  ${Customer_ContactID_SF}
    ${Delete_CustomerContactID_URL} =  Set Variable   https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v54.0/sobjects/Contact/${Customer_ContactID_SF}
    ${Delete_Customer_Response} =  DELETE    url=${Delete_CustomerContactID_URL}    headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    204    ${Delete_Customer_Response}
    