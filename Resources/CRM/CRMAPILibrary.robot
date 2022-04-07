*** Settings ***
Documentation    All The Keywords Related To The CRM API Are Located Here
Library          String
Library          RequestsLibrary

*** Variables ***

*** Keywords ***
Make A Get Request To The ES CRM API To Get The Customer Contact Details Created In Ecomm

    ${Customer_Param} =  convert to string  customerNumber=${Customer_Number_Ecomm}
    ${Customer_Response} =  GET   http://fd-dcwebcon1-dev.floordecor.com:8090/es/search-customernumber  params=${Customer_Param}
    should be true  ${Customer_Response.status_code} == 200
    set suite variable  ${Customer_Response}
    
Verify The Customer Contact Details From CRM Matches With Values Created In Ecomm
    Verify CustomerNumber Value From The Response Matches With The Value From Ecomm
    Verify FirstName LastName From The Response Matches With The Values From Ecomm
    Verify Email From The Response Matches With The Value From Ecomm
    Verify CustomerType From The Response Matches With The Value From Ecomm
    Verify IsPro Value From The Response Matches With The Value From Ecomm
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value From Ecomm
    Verify Customer OriginSystem Value From The Response Matches With The value 'Website - Account Creation'
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value 'Website - Account Creation'
    Verify Customer ProSubType Value From The Response Is Null
    Get EcommID Of The Customer In CRM    


Verify CustomerNumber Value From The Response Matches With The Value From Ecomm
    ${Customer_Number_CRM} =  set variable  ${Customer_Response.json()[0]['customerNumber']}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_Number_CRM} == ${Customer_Number_Ecomm}
    
Verify FirstName LastName From The Response Matches With The Values From Ecomm
    ${Customer_FirstName_CRM} =  set variable  ${Customer_Response.json()[0]['firstName']}
    ${Customer_LastName_CRM} =  set variable  ${Customer_Response.json()[0]['lastName']}
    ${Customer_Name_CRM} =  Catenate	    SEPARATOR=${SPACE}  ${Customer_FirstName_CRM}  ${Customer_LastName_CRM}
    set suite variable  ${Customer_Name_CRM}

    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_FirstName_CRM}' == '${Cust_First_Name_Ecomm}'
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_LastName_CRM}' == '${Cust_Last_Name_Ecomm}'
    
Verify Email From The Response Matches With The Value From Ecomm
    ${Customer_Email_CRM} =  set variable  ${Customer_Response.json()[0]['emailAddress']}
    set suite variable  ${Customer_Email_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_Email_CRM}' == '${Cust_Email_Id_Ecomm}'

    
Verify CustomerType From The Response Matches With The Value From Ecomm
    ${Customer_CustType_CRM} =  set variable  ${Customer_Response.json()[0]['customerType']}
    set suite variable  ${Customer_CustType_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_CustType_CRM}  ${Cust_CustType_Ecomm}  ignore_case=True
    
Verify IsPro Value From The Response Matches With The Value From Ecomm
    ${Customer_IsPro_CRM} =  set variable  ${Customer_Response.json()[0]['isPro']}
    set suite variable  ${Customer_IsPro_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_IsPro_CRM} == ${Cust_Is_Pro_Ecomm}

Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value From Ecomm
    ${Customer_MarketOptIn_CRM} =  set variable  ${Customer_Response.json()[0]['preferences']['generalMarketingOptIn']}
    set suite variable  ${Customer_MarketOptIn_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_MarketOptIn_CRM} == ${Cust_Marketing_Opt_In_Ecomm}

Verify Customer OriginSystem Value From The Response Matches With The value 'Website - Account Creation'
    ${Customer_OriginSysten_CRM} =  set variable  ${Customer_Response.json()[0]['originSystem']}
    set suite variable  ${Customer_OriginSysten_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_OriginSysten_CRM}' == 'Website - Account Creation'

Verify Customer LastUpdatedSystem Value From The Response Matches With The value 'Website - Account Creation'
    ${Customer_lastUpdatedSystem_CRM} =  set variable  ${Customer_Response.json()[0]['lastUpdatedSystem']}
    set suite variable  ${Customer_lastUpdatedSystem_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_lastUpdatedSystem_CRM}' == 'Website - Account Creation'


Verify Customer ProSubType Value From The Response Is Null
    ${Customer_ProSubType_CRM} =  set variable  ${Customer_Response.json()[0]['proSubtype']}
    set suite variable  ${Customer_ProSubType_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_ProSubType_CRM}  None  ignore_case=True
    

Get EcommID Of The Customer In CRM    
    ${Customer_EcommId_CRM} =  set variable  ${Customer_Response.json()[0]['ecommId']}
    set suite variable  ${Customer_EcommId_CRM}

Delete The Customer From CRM Through Through API
    
    ${customer_param} =  convert to string  customerNumber=${Customer_Number_Ecomm}
    ${Delete_customer_response} =  DELETE   http://fd-dcwebcon1-dev.floordecor.com:8090/es/delete-customer  params=${customer_param}
    should be true  ${Delete_customer_response.status_code} == 200

