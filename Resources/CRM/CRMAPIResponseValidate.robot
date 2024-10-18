*** Settings ***
Documentation    All The Keywords Related To The CRM API Response Validations Are Located Here
Library          String
Library          RequestsLibrary

*** Variables ***
${ES_CRM_API}                  https://crm-elasticsearch-services.api-dev.floordecor.com/crm/es/
${New_ES_CRM_API_In_Use}       False
${New_ES_CRM_API}              https://api-dev.flooranddecor.com/crm-elasticsearch-services/v1/es

*** Keywords ***
Verify CustomerNumber Value From The Response Matches With The Value
    [Documentation]    Checks If The Customer Number Created In The Origin System Matches With The Customer Number In CRM
    [Arguments]    ${Customer_Number}
    ${Customer_Number_CRM} =  set variable  ${Customer_Response.json()[0]['customerNumber']}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_Number_CRM} == ${Customer_Number}  msg=The Customer Number Should Be ${Customer_Number} But The Value From CRM Is ${Customer_Number_CRM}
    Set Suite Variable    ${Customer_Number_CRM}    
    
Verify FirstName LastName From The Response Matches With The Values
    [Documentation]    Checks If The Customer FirstName and LastName Created In The Origin System Matches With The Customer In CRM
    [Arguments]    ${Customer_FirstName}  ${Customer_LastName}
    
    ${Customer_FirstName_CRM} =  set variable  ${Customer_Response.json()[0]['firstName']}
    ${Customer_LastName_CRM} =  set variable  ${Customer_Response.json()[0]['lastName']}
    ${Customer_Name_CRM} =  Catenate	    SEPARATOR=${SPACE}  ${Customer_FirstName_CRM}  ${Customer_LastName_CRM}
    set suite variable  ${Customer_Name_CRM}

    RUN KEYWORD AND CONTINUE ON FAILURE  Should Be Equal As Strings  ${Customer_FirstName_CRM}  ${Customer_FirstName}  msg=The Customer First Name Should Be ${Customer_FirstName} But The Value From CRM Is ${Customer_FirstName_CRM}  ignore_case=True
    RUN KEYWORD AND CONTINUE ON FAILURE  Should Be Equal As Strings  ${Customer_LastName_CRM}  ${Customer_LastName}  msg=The Customer Last Name Should Be ${Customer_LastName} But The Value From CRM Is ${Customer_LastName_CRM}   ignore_case=True
    
Verify Email From The Response Matches With The Value
    [Documentation]    Checks If The Customer Email Created In The Origin System Matches With The Customer Email In CRM
    [Arguments]    ${Customer_Email}
    ${Customer_Email_CRM} =  set variable  ${Customer_Response.json()[0]['emailAddress']}
    set suite variable  ${Customer_Email_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  Should Be Equal As Strings  ${Customer_Email_CRM}  ${Customer_Email}  msg=The Customer Email Should Be ${Customer_Email} But The Value From CRM Is ${Customer_Email_CRM}  ignore_case=True

    
Verify CustomerType From The Response Matches With The Value
    [Documentation]    Checks If The Customer Type Created In The Origin System Matches With The Customer Type In CRM
    [Arguments]    ${Customer_Type}
    
    ${Customer_CustType_CRM} =  set variable  ${Customer_Response.json()[0]['customerType']}
    set suite variable  ${Customer_CustType_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_CustType_CRM}  ${Customer_Type}  ignore_case=True  msg=The Customer Type Should Be ${Customer_Type} But The Value From CRM Is ${Customer_CustType_CRM}
    
Verify IsPro Value From The Response Matches With The Value
    [Documentation]    Checks If The Customer IsPro Value From The Origin System Matches With The Customer IsPro In CRM
    [Arguments]    ${Customer_IsPro}
    
    ${Customer_IsPro_CRM} =  set variable  ${Customer_Response.json()[0]['isPro']}
    set suite variable  ${Customer_IsPro_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_IsPro_CRM} == ${Customer_IsPro}  msg=The Customer IsPro Flag Should Be ${Customer_IsPro} But The Value From CRM Is ${Customer_IsPro_CRM}

Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value
    [Documentation]    Checks If The Customer EmailMarketOptIn Value From The Origin System Matches With The Customer EmailMarketOptIn In CRM
    [Arguments]    ${Customer_EmailMarketOptIn}
    
    ${Customer_MarketOptIn_CRM} =  set variable  ${Customer_Response.json()[0]['preferences']['generalMarketingOptIn']}
    set suite variable  ${Customer_MarketOptIn_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_MarketOptIn_CRM} == ${Customer_EmailMarketOptIn}  msg=The Email OptIn Value IN ES CRM Should Be ${Customer_EmailMarketOptIn} But The Actual Value Is ${Customer_MarketOptIn_CRM}

Verify Customer MediaMarketingOptIn Value From The Response Matches With The Value
    [Documentation]    Checks If The Customer MediaMarketOptIn Value From The Origin System Matches With The Customer MediaMarketOptIn In CRM
    [Arguments]    ${Customer_MediaMarketOptIn}

    ${Customer_MediaMarketOptIn_CRM} =  set variable  ${Customer_Response.json()[0]['preferences']['mediaMarketingOptIn']}
    set suite variable  ${Customer_MediaMarketOptIn_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_MediaMarketOptIn_CRM} == ${Customer_MediaMarketOptIn}  msg=The Email OptIn Value IN ES CRM Should Be ${Customer_MediaMarketOptIn} But The Actual Value Is ${Customer_MediaMarketOptIn_CRM}


Verify Customer OriginSystem Value From The Response Matches With The value
    [Documentation]    Checks If The Customer OriginSystem Value Matches With The Customer OriginSystem Value In CRM
    [Arguments]    ${Customer_OriginSystem}
    
    ${Customer_OriginSystem_CRM} =  set variable  ${Customer_Response.json()[0]['originSystem']}
    set suite variable  ${Customer_OriginSystem_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  Should Be Equal As Strings  ${Customer_OriginSystem_CRM}  ${Customer_OriginSystem}  msg=The Origin System In ES CRM For The Contact Should Be ${Customer_OriginSystem} But The Actual Value Is ${Customer_OriginSystem_CRM}  ignore_case=True

Verify Customer LastUpdatedSystem Value From The Response Matches With The value
    [Documentation]    Checks If The Customer LastUpdatedSystem Value Matches With The Customer LastUpdatedSystem Value In CRM
    [Arguments]    ${Customer_LastUpdatedSystem}
    ${Customer_lastUpdatedSystem_CRM} =  set variable  ${Customer_Response.json()[0]['lastUpdatedSystem']}
    set suite variable  ${Customer_lastUpdatedSystem_CRM}
    #RUN KEYWORD AND CONTINUE ON FAILURE  Should Be Equal As Strings  ${Customer_lastUpdatedSystem_CRM}  ${Customer_LastUpdatedSystem}  msg=The Last System Updated For The Contact In ES CRM Should be ${Customer_LastUpdatedSystem} But The Value Is ${Customer_lastUpdatedSystem_CRM}  ignore_case=True

Verify Customer LastUpdatedSystem Value From The Response Matches With The Values Website - Billing Or POS Central
    [Documentation]    Checks If The Customer LastUpdatedSystem Value Matches With The Customer LastUpdatedSystem Value In CRM
    ${Customer_lastUpdatedSystem_CRM} =  set variable  ${Customer_Response.json()[0]['lastUpdatedSystem']}
    set suite variable  ${Customer_lastUpdatedSystem_CRM}
    #RUN KEYWORD AND CONTINUE ON FAILURE  Should Contain Any    ${Customer_lastUpdatedSystem_CRM}  Website - Billing Page  POS Central

Verify Customer ProSubType Value From The Response Is Null
    [Documentation]    Verify Pro SubType Is Null When No ProSubType Is Given In OriginSystem
    ${Customer_ProSubType_CRM} =  set variable  ${Customer_Response.json()[0]['proSubtype']}
    set suite variable  ${Customer_ProSubType_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_ProSubType_CRM}  None  ignore_case=True
    
Verify Customer ProSubType Value From The Response Matches With The Value
    [Documentation]    Verify Pro SubType Matches With The Expected Value From Ecomm.For HO The ProSubtype Is Null
    [Arguments]    ${Cust_Pro_SubType}
    
    #${Cust_Pro_SubType} =  Run Keyword And Return If    '${Cust_Pro_SubType}' == 'None'    Set Customer ProSubType To Empty And Validate Pro SubType
    ${Customer_ProSubType_CRM} =  set variable  ${Customer_Response.json()[0]['proSubtype']}
    set suite variable  ${Customer_ProSubType_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_ProSubType_CRM}  ${Cust_Pro_SubType}  ignore_case=True   msg=The Customer ProSubType Should Be ${Cust_Pro_SubType} But The Value From CRM Is ${Customer_ProSubType_CRM}
    
Get EcommID Of The Customer In CRM 
    [Documentation]    Returns The Ecomm Id Value In CRM Response   
    ${Customer_EcommId_CRM} =  set variable  ${Customer_Response.json()[0]['ecommId']}
    set suite variable  ${Customer_EcommId_CRM}
    RETURN    ${Customer_EcommId_CRM}
    
Verify Customer PrimaryStore Value From The Response Matches With The value
    [Documentation]    Verifies Customer Primary Store From Ecomm Matches With Value In CRM
    [Arguments]    ${Primary_Store_Origin}
    ${Customer_PrimaryStore_CRM} =  set variable  ${Customer_Response.json()[0]['primaryStore']}
    set suite variable  ${Customer_PrimaryStore_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_PrimaryStore_CRM}  ${Primary_Store_Origin}    ignore_case=True  msg=The Customer Primary Store Should Be ${Primary_Store_Origin} But The Value From CRM Is ${Customer_PrimaryStore_CRM}

Verify Customer AssignedStore Value From The Response Matches With The value
    [Documentation]    Verifies Customer Assigned Store From Ecomm Matches With Value In CRM
    [Arguments]    ${Assigned_Store_Origin}
    ${Customer_AssignedStore_CRM} =  set variable  ${Customer_Response.json()[0]['assignedStore']}
    set suite variable  ${Customer_AssignedStore_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_AssignedStore_CRM}  ${Assigned_Store_Origin}    ignore_case=True  msg=The Customer Assigned Store Should Be ${Assigned_Store_Origin} But The Value From CRM Is ${Customer_AssignedStore_CRM}

Verify Customer CompanyName From Response Matches With The Value
    [Documentation]    Verifies The Customer CompanyName From SF Contact Details Matches With Customer LastName Household
    [Arguments]    ${Customer_Company_Name}
    ${Customer_CompanyName_CRM} =  set variable  ${Customer_Response.json()[0]['companyName']}
    log  ${Customer_CompanyName_CRM}
    Set Suite Variable    ${Customer_CompanyName_CRM}    
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_CompanyName_CRM}  ${Customer_Company_Name}  ignore_case=True  msg=The Contact Company Name In ES CRM Should Be ${Customer_Company_Name} But The Actual Value Is ${Customer_CompanyName_CRM}
    #run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Cust_CustType_Ecomm}    ignore_case=True

Get The Customer Number Of The Customer From The Response
    [Documentation]  Returns The Customer Number From The CRM Response
    ${Customer_Number_CRM} =  set variable  ${Customer_Response.json()[0]['customerNumber']}
    Set Suite Variable    ${Customer_Number_CRM}    
    RETURN    ${Customer_Number_CRM}
    
Set Customer ProSubType To Empty
    ${Cust_Pro_SubType} =  Set Variable    ${EMPTY}
    RETURN    ${Cust_Pro_SubType}
    
Get The Assigned Store Number From The Response
    [Documentation]  Returns The Assigned Store Number For The Customer From The Response
    ${Customer_AssignedStore_CRM} =  set variable  ${Customer_Response.json()[0]['assignedStore']}
    set suite variable  ${Customer_AssignedStore_CRM}
    RETURN    ${Customer_AssignedStore_CRM}

Verify Customer PhoneNumber From CRM Response Matches With The Value
    [Documentation]    Verifies The Customer PhoneNumber Created In The OriginSystem Matches With The Value In The Argument
    [Arguments]    ${Customer_PhoneNumber}
    ${Customer_PhoneNumber_CRM} =  set variable  ${Customer_Response.json()[0]['phoneNumbers'][0]['phoneNumber']}
    log  ${Customer_PhoneNumber_CRM}
    Set Suite Variable    ${Customer_PhoneNumber_CRM}

    ${PhoneNumber_LastFour_CRM} =	Get Substring	${Customer_PhoneNumber_CRM}	 -4
    ${PhoneNumber_LastFour_Expected} =	Get Substring	${Customer_PhoneNumber}	 -4

    run keyword and continue on failure  Should Be Equal As Strings  ${PhoneNumber_LastFour_CRM}  ${PhoneNumber_LastFour_Expected}  msg=The Customer PhoneNumber Should Be ${Customer_PhoneNumber} But The Value From CRM Is ${Customer_PhoneNumber_CRM}

Verify Customer Address1 Value From The CRM Response Matches With The Value
    [Arguments]  ${Address1}
    ${Customer_Address1_CRM} =  set variable  ${Customer_Response.json()[0]['addresses'][0]['addressLine1']}
    log  ${Customer_Address1_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Address1_CRM}  ${Address1}  ignore_case=True  msg=The Customer Addressline1 Should Be ${Address1} But The Value From CRM Is ${Customer_Address1_CRM}

Validate The Invite To Pay Flag In CRM Matches With The Value
    [Arguments]  ${Invite_To_Pay_Flag}
    ${Invite_To_Pay_Flag_CRM} =  set variable  ${Customer_Response.json()[0]['invite2PayEligible']}
    log  ${Invite_To_Pay_Flag_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Invite_To_Pay_Flag_CRM}  ${Invite_To_Pay_Flag}  ignore_case=True  msg=The Customer Invite2PayFlag Should Be ${Invite_To_Pay_Flag} But The Value From CRM Is ${Invite_To_Pay_Flag_CRM}

Validate The Confirm2Pay Eligible Flag In CRM Matches With The Value
    [Arguments]  ${Confirm_To_Pay_Flag}
    ${Confirm_To_Pay_Flag_CRM} =  set variable  ${Customer_Response.json()[0]['confirm2PayEligible']}
    log  ${Confirm_To_Pay_Flag_CRM}
    run keyword and continue on failure  Should Be Equal As Strings  ${Confirm_To_Pay_Flag_CRM}  ${Confirm_To_Pay_Flag}  ignore_case=True  msg=The Customer confirm2PayFlag Should Be ${Confirm_To_Pay_Flag} But The Value From CRM Is ${Confirm_To_Pay_Flag_CRM}

Verify Customer PPRMarketingOptIn Value From The Response Matches With The Value
    [Arguments]  ${PPR_OptIn_Flag}
    ${Customer_PPROptIn_CRM} =  set variable  ${Customer_Response.json()[0]['preferences']['pprEmailOptIn']}
    set suite variable  ${Customer_PPROptIn_CRM}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_PPROptIn_CRM} == ${PPR_OptIn_Flag}  msg=The Customer ProPPRMarketing Optin Should Be ${PPR_OptIn_Flag} But The Value From CRM Is ${Customer_PPROptIn_CRM}

Verify Customer Phone Number For The Contact Matches To A Single Record
    [Arguments]  ${Phone_Number}  ${Customer_Number_Expected}
    ${Customer_Response_Phone} =  Make A Get Request To The ES CRM API To Get The Customer Contact Details By PhoneNumber  ${Phone_Number}
    ${Number_Of_Records} =  Evaluate   len(${Customer_Response_Phone.json()})
    Run Keyword And Continue On Failure    Should Be True    ${Number_Of_Records}==1
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Customer_Number}    ${Customer_Number_Expected}  ignore_case=True



Make A Get Request To The ES CRM API To Get The Customer Contact Details By PhoneNumber
    [Documentation]  Sends A Get Request To The ES CRM Search CustomerNumber API And Returns The Response Object.
    [Arguments]     ${Phone_Number}

    ${Customer_Param} =  convert to string  number=${Phone_Number}
    ${Authorization_Header_ESCRM}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
    ${Customer_Response} =  GET   ${New_ES_CRM_API}/search-phone-customernumber  params=${Customer_Param}  headers=${Authorization_Header_ESCRM}
    should be true  ${Customer_Response.status_code} == 200
    set suite variable  ${Customer_Response}
