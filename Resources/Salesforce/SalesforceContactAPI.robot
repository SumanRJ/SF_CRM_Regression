*** Settings ***
Documentation    All The Keywords Related To The Saleforce Contact API Are In Here
Library               RequestsLibrary
Library               BuiltIn

*** Variables ***



*** Keywords ***

Validate The Customer Contact Details In Salesforce Through API's
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API And Verify The Response
    Verify Customer Name From Response Matches With The Name From Ecomm And CRM
    Verify Customer Email From Response And Verify Value Matches With The Ecomm And CRM
    Verify Customer Type From Response And Verify Value Matches With The Ecomm And CRM
    Verify Customer EcommID From Response And Verify Value Matches With CRM
    Verify Customer IsPro From Response And Verify Value Matches With CRM
    Verify Customer Origin System From Response And Verify Value Matches With CRM
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With Ecomm And CRM
    Verify Customer Last System Updated From Response And Verify Value Matches With CRM
    Verify Customer ProSubType From Response And Verify Value Is Null

Get The Salesforce Authorization Token
    ${Query_Params_Auth} =                     CATENATE  SEPARATOR=&
                                        ...    grant_type=password
                                        ...    username=***REMOVED_SERVICE_ACCOUNT***
                                        ...    password=***REMOVED_SF_AUTH_PASSWORD***
                                        ...    client_id=***REMOVED_SF_CLIENT_ID***
                                        ...    client_secret=***REMOVED_SF_CLIENT_SECRET***

    ${Auth_Token_URL} =  set variable          https://flooranddecor--devint.my.salesforce.com/services/oauth2/token

    ${Post_Response} =  Post  ${Auth_Token_URL}  params=${Query_Params_Auth}  expected_status=any
    Status Should Be    200    ${Post_Response}
    ${SF_Access_Token} =  set variable  ${Post_Response.json()['access_token']}
    ${SF_Access_Token_Type} =  set variable  ${Post_Response.json()['token_type']}
    set global variable  ${SF_Access_Token}
    set global variable  ${SF_Access_Token_Type}
    ${SF_Authorization_Header} =  Create Dictionary    Authorization=${SF_Access_Token_Type} ${SF_Access_Token}
    set global variable  ${SF_Authorization_Header}

Make A Get Request To The Salesforce Contact API And Verify The Response
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number_Ecomm}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}


Verify Customer Name From Response Matches With The Name From Ecomm And CRM
    ${Customer_Name_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Name"]}
    log  ${Customer_Name_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_Name_SF}' == '${Cust_Name_Ecomm}'
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_Name_SF}' == '${Customer_Name_CRM}'


Verify Customer Email From Response And Verify Value Matches With The Ecomm And CRM
    ${Customer_Email_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Email"]}
    log  ${Customer_Email_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_Email_SF}' == '${Cust_Email_Id_Ecomm}'
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_Email_SF}' == '${Customer_Email_CRM}'

Verify Customer Type From Response And Verify Value Matches With The Ecomm And CRM
    ${Customer_Type_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Customer_Type__c"]}
    log  ${Customer_Type_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Customer_CustType_CRM}  ignore_case=True
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Cust_CustType_Ecomm}    ignore_case=True

Verify Customer CompanyName From Response Is LastName Household When The Company Name Is Not Set
    ${Customer_CompanyName_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Company_Name_Migration__c"]}
    log  ${Customer_CompanyName_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_CompanyName_SF}  ${Cust_CompanyName}  ignore_case=True
    #run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Cust_CustType_Ecomm}    ignore_case=True


Verify Customer EcommID From Response And Verify Value Matches With CRM
    ${Customer_EcommID_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["ecommID__c"]}
    log  ${Customer_EcommID_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_EcommID_SF}' == '${Customer_EcommId_CRM}'

Verify Customer IsPro From Response And Verify Value Matches With CRM
    ${Customer_IsPro_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["PRO__c"]}
    log  ${Customer_IsPro_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_IsPro_SF} == ${Customer_IsPro_CRM}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_IsPro_SF} == ${Cust_Is_Pro_Ecomm}

Verify Customer Origin System From Response And Verify Value Matches With CRM
    ${Customer_OriginSystem_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Origin_System__c"]}
    log  ${Customer_OriginSystem_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_OriginSystem_SF}' == '${Customer_OriginSysten_CRM}'

Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With Ecomm And CRM
    ${SF_Contact_MarketingOptIn_Query} =  Catenate	  SEPARATOR=+	q=SELECT  General_Marketing_Opt_In__c  FROM  Communication_Preference__c  WHERE  Contact__r.CUSTOMERNUMBER__c='${Customer_Number_Ecomm}'
    ${GET_SF_Contact_OptIn_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_MarketingOptIn_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_OptIn_Response}
    ${Customer_EmailMarketingOptIn_SF} =  set variable  ${GET_SF_Contact_OptIn_Response.json()['records'][0]["General_Marketing_Opt_In__c"]}
    log  ${Customer_EmailMarketingOptIn_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_EmailMarketingOptIn_SF} == ${Customer_MarketOptIn_CRM}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_EmailMarketingOptIn_SF} == ${Cust_Marketing_Opt_In_Ecomm}

Verify Customer Last System Updated From Response And Verify Value Matches With CRM
    ${Customer_LastUpdatedSystem_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Last_System_Updated__c"]}
    log  ${Customer_LastUpdatedSystem_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_LastUpdatedSystem_SF}' == '${Customer_lastUpdatedSystem_CRM}'

Verify Customer ProSubType From Response And Verify Value Is Null
    ${Customer_ProSubType_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Type_of_Pro__c"]}
    log  ${Customer_ProSubType_SF}

    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_ProSubType_SF}' == 'Unknown'


