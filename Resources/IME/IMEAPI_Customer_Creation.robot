*** Settings ***
Library     String
Library     RequestsLibrary
Resource    ../CRM/CRMAPIResponseValidate.robot
Resource    ../Salesforce/SalesforceContactAPI.robot

*** Variables ***
${IME_URL}              https://fdazapidev.azure-api.net/ime-customer-feed-service/v1.0.0/customer/update

*** Keywords ***

Initialize Post Data For Customer Creation To Send The Post Request For The IME API

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_ID_IME} =  Generate Random String    length=9  chars=[NUMBERS]
    ${Cust_First_Name_IME} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_IME} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_IME} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
    ${Cust_CustType_IME} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Name_IME} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_IME}  ${Cust_Last_Name_IME}
    ${Cust_CompanyName_IME} =  Catenate	    SEPARATOR=          Floor and Decor Retail
    ${Cust_Marketing_Opt_In_IME} =  convert to boolean  True
    ${Cust_OriginSystem_IME} =  Catenate	 SEPARATOR=   IME
    ${Cust_PhoneNumber_IME} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Address1_IME} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
    ${Cust_City_IME} =  Set Variable    Dallas
    ${Cust_Zipcode_IME} =  Set Variable    75234
    ${Cust_State_IME} =  Set Variable    TX

    &{Post_Body_IME_API} =  Create Dictionary
                            ...     customerId=${Cust_ID_IME}
                            ...     firstName=${Cust_First_Name_IME}
                            ...     lastName=${Cust_Last_Name_IME}
                            ...     company=${Cust_CompanyName_IME}
                            ...     phone=${Cust_PhoneNumber_IME}
                            ...     email=${Cust_Email_Id_IME}
                            ...     billingAddress1=${Cust_Address1_IME}
                            ...     billingCity=${Cust_City_IME}
                            ...     billingState=${Cust_State_IME}
                            ...     billingZip=${Cust_Zipcode_IME}
                            ...     shippingAddress1=${Cust_Address1_IME}
                            ...     shippingCity=${Cust_City_IME}
                            ...     shippingState=${Cust_State_IME}
                            ...     shippingZip=${Cust_Zipcode_IME}

    Set Test Variable    ${Post_Body_IME_API}
    Set Test Variable    ${Cust_Marketing_Opt_In_IME}
    Set Test Variable    ${Cust_OriginSystem_IME}
    Set Test Variable    ${Cust_CompanyName_IME}
    Set Test Variable    ${Cust_Name_IME}
    Set Test Variable    ${Cust_CustType_IME}

    Log  ${Post_Body_IME_API['firstName']}

Make The Post Request To The IME API Endpoint For Customer Creation
    [Arguments]  ${URL}     ${Json_Post_Body}

    ${Authorization_Header_IME}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
    ${Post_Response_IME} =  POST    url=${URL}  json=${Json_Post_Body}  headers=${Authorization_Header_IME}
    Status Should Be    201     ${Post_Response_IME}
    Set Test Variable    ${Post_Response_IME}

Make The Post Request To The IME API Endpoint For Customer Update
    [Arguments]  ${URL}     ${Json_Post_Body}
    ${Authorization_Header_IME}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
    ${Post_Response_IME} =  POST    url=${URL}  json=${Json_Post_Body}  headers=${Authorization_Header_IME}
    Status Should Be  ok     ${Post_Response_IME}
    Set Test Variable    ${Post_Response_IME}

Get The Customer Number From The IME Post Response
    RETURN    ${Post_Response_IME.json()['data']['customerNumber']}
    Sleep    15 seconds

Verify The Customer Contact Details In CRM Matches With Values Created Through IME API
    [Documentation]  The Customer Details Created In IME Are Verified In CRM For The Customer Number Passed

    Verify FirstName LastName From The Response Matches With The Values    ${Post_Body_IME_API['firstName']}    ${Post_Body_IME_API['lastName']}
    Verify Email From The Response Matches With The Value    ${Post_Body_IME_API['email']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In_IME}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_OriginSystem_IME}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_CompanyName_IME}

Validate The Customer Contact Details Created Through IME API In Salesforce Through API's
   [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The IME Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Name_IME}
    Verify Customer Email From Response And Verify Value Matches With    ${Post_Body_IME_API['email']}
    Verify Customer Type From Response And Verify Value Is Homeowner   ${Cust_CustType_IME}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_IME}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_IME}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_CompanyName_IME}
    Verify Customer PhoneNumber From Response Matches With    ${Post_Body_IME_API['phone']}

Verify The Customer Contact Details In CRM Matches With Values Updated Through IME API
    [Documentation]  The Customer Details Created In IME Are Verified In CRM For The Customer Number Passed
    [Arguments]  ${Cust_Created_Data_Dict}

    Verify FirstName LastName From The Response Matches With The Values    ${Cust_Created_Data_Dict['FirstName']}    ${Cust_Created_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Created_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Created_Data_Dict['PhoneNumber']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Created_Data_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Created_Data_Dict['CompanyName']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value  IME


Validate The Customer Contact Details Updated Through IME API In Salesforce Through API's
   [Arguments]    ${Customer_Number}  ${Cust_Created_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The IME Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Created_Data_Dict['FirstName']} ${Cust_Created_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Created_Data_Dict['Email']}
    Verify Customer Type From Response And Verify Value Is Homeowner   ${Cust_Created_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Created_Data_Dict['EmailOptIn']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Created_Data_Dict['CompanyName']}
    Verify Customer PhoneNumber From Response Matches With    ${Cust_Created_Data_Dict['PhoneNumber']}

