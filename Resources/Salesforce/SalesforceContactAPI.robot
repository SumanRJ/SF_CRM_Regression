*** Settings ***
Documentation    All The Keywords Related To The Saleforce Contact API Are In Here
Library               RequestsLibrary
Library               BuiltIn
Resource              SalesforceContactAPIResponseValidations.robot


*** Variables ***



*** Keywords ***

Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Name_Ecomm}  ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_Ecomm}    ${Customer_Email_CRM}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_Ecomm}    ${Customer_CustType_CRM}    
    Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_Ecomm}    ${Customer_IsPro_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_Ecomm}    ${Customer_OriginSystem_CRM}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_Ecomm}    ${Customer_MarketOptIn_CRM}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_LastSystemUpdated_Ecomm}    ${Customer_lastUpdatedSystem_CRM}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_HO_SF_Expected}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_Pro_SF_Expected}
    
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_CompanyName}   ${Customer_CompanyName_CRM}
    
    
Validate The Customer Contact Details Created Through Guest Checkout In Ecomm In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer Created Through Guest Checkout And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Name_Ecomm}  ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_Ecomm}    ${Customer_Email_CRM}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_Ecomm}    ${Customer_CustType_CRM}    
    Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_Ecomm}    ${Customer_IsPro_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_Ecomm}    ${Customer_OriginSystem_CRM}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_Ecomm}    ${Customer_MarketOptIn_CRM}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_LastSystemUpdated_Ecomm}    ${Customer_lastUpdatedSystem_CRM}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_HO_SF_Expected}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_Pro_SF_Expected}
    
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_CompanyName}   ${Customer_CompanyName_CRM}
    Verify Preferred Store Number From Response Matches With  ${Customer_AssignedStore_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_PhoneNumber_Ecomm}
    
Validate The Customer Contact Details Created In CtoConnect In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The CtoConnect Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Name_CtoConnect}  ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_CtoConnect}    ${Customer_Email_CRM}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_CtoConnect}    ${Customer_CustType_CRM}    
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_CtoConnect}    ${Customer_IsPro_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_CtoConnect}    ${Customer_OriginSystem_CRM}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_CtoConnect}    ${Customer_MarketOptIn_CRM}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With  ${Customer_PrimaryStore_Ecomm}    ${Customer_PrimaryStore_CRM}
    
    Verify Customer ProSubType From Response And Verify Value Is Null
    Verify Customer PhoneNumber From Response Matches With  ${Cust_PhoneNumber_CtoConnect}

Validate The Customer Contact Details Created Through Catalog Request In Ecomm In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Through Catalog Request Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer Created Through Guest Checkout And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Name_Ecomm}  ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_Ecomm}    ${Customer_Email_CRM}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_Ecomm}    ${Customer_CustType_CRM}
    Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_Ecomm}    ${Customer_IsPro_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_Ecomm}    ${Customer_OriginSystem_CRM}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_Ecomm}    ${Customer_MarketOptIn_CRM}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_LastSystemUpdated_Ecomm}    ${Customer_lastUpdatedSystem_CRM}

    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_HO_SF_Expected}

    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_Pro_SF_Expected}

    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_CompanyName}   ${Customer_CompanyName_CRM}
    Verify Preferred Store Number From Response Matches With  ${Customer_AssignedStore_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_PhoneNumber_Ecomm}

Validate The Customer Contact Details Created In MyProject In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In MyProject Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The MyProject Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Name_MyProject}  ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_MyProject}    ${Customer_Email_CRM}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_MyProject}    ${Customer_CustType_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_MyProject}    ${Customer_IsPro_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_Expected}    ${Customer_OriginSystem_CRM}
    Verify Customer Last System Updated From Response And Verify Value Matches With     ${Cust_LastSystemUpdated_Expected}    ${Customer_lastUpdatedSystem_CRM}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_MyProject}    ${Customer_MarketOptIn_CRM}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With  ${Cust_Primary_Store_Expected}  ${Customer_AssignedStore_CRM}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_MyProject_SF_Expected}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_PhoneNumber_MyProject}


Validate The Customer Data In SF After The Customer Is Updated In MyProject
    [Arguments]     ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}   ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}    ${Customer_Email_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}    ${Customer_CustType_CRM}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Update_Dict['EmailOptIn']}    ${Customer_MarketOptIn_CRM}

Get The Salesforce Authorization Token
    [Documentation]    Creates a SalesForce Authorization Token And Sets The SF_Authorization_Header As A Global Variable
    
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
    [Return]    ${SF_Authorization_Header}
    

Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}
    
Make A Get Request To The Salesforce Contact API For The CtoConnect Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Primary_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The Ecomm Customer Created Through Guest Checkout And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Preferred_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The MyProject Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Primary_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The IME Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For IME Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Primary_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For IME Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Origin_System__c,  Primary_Store_Number__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API To Validate The Contractor Created In Ecomm Design Appointment
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For IME Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Origin_System__c,  Primary_Store_Number__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Send A Post Request For Third Party Pickup
    [Arguments]     ${URL}  ${Headers}  ${Body}
    ${Post_Response_TPP} =  POST    url=${URL}  headers=${Headers}  json=${Body}
    Status Should Be  201     ${Post_Response_TPP}
    Log  ${Post_Response_TPP.json()['Email']}
    [Return]    ${Post_Response_TPP}

Make A Get Request To The Salesforce Contact API For The TPP Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For TPP Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Origin_System__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The PPR Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For PPR Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Origin_System__c,  Company_Name_Migration__c,  Last_System_Updated__c,  Primary_Store_Number__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Validate The Contact Created Through Third Party Pickup In SF
    [Arguments]  ${Customer_Number}     ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The TPP Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Data_Dict['firstName']} ${Cust_Data_Dict['lastName']}   ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['email']}    ${Customer_Email_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['phoneNumber']}
    Verify Customer Type From Response And Verify Value Is Homeowner    ${Cust_CustType}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In}    ${Customer_MarketOptIn_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Origin_System}   ${Customer_OriginSystem_CRM}

Validate The Customer Contact Details In SF For The Customer Created In Ecomm And Enrolled In PPR
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The PPR Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}   ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}    ${Customer_Email_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}    ${Customer_CustType_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}   ${Customer_OriginSystem_CRM}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_Data_Dict['LastUpdatedSystem']}    ${Customer_lastUpdatedSystem_CRM}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With  ${Cust_Data_Dict['PrimaryStore']}  ${Customer_PrimaryStore_CRM}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}    ${Customer_CompanyName_CRM}
    Verify Customer Marketing Email Opt In And PPR Marketing Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}  ${Cust_Data_Dict['EmailOptIn']}  ${Cust_Data_Dict['PPRMarketingOptIn']}


Update The Customer Contact Details In SF
    [Arguments]  ${Customer_Number}  ${Customer_Data_Dict}

    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Id FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    ${Customer_Id_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Id"]}
    log  ${Customer_Id_SF}
    ${Customer_Update_Response} =  PATCH    url=https://flooranddecor--devint.my.salesforce.com/services/data/v54.0/sobjects/Contact/${Customer_Id_SF}    headers=${SF_Authorization_Header}    json=${Customer_Data_Dict}
    Status Should Be    204      ${Customer_Update_Response}

Make A Get Request To The Salesforce Contact API For The Ecomm Customer Updated Through Guest Checkout And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Preferred_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The PPR Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name From  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}   ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}    ${Customer_Email_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}    ${Customer_CustType_CRM}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_Updated}    ${Customer_MarketOptIn_CRM}
