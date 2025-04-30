*** Settings ***

Documentation    All The Keywords Related To The SF COntact API Response Validations Are Located Here
Library          String
Library          RequestsLibrary

*** Variables ***

*** Keywords ***

Verify Customer Name From Response Matches With The Name
    [Documentation]    Verifies The Customer Name From SF Contact Details Matches With Customer Origin System And CRM
    [Arguments]    ${Customer_Name_Origin}
    ${Customer_Name_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Name"]}
    log  ${Customer_Name_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Name_SF}  ${Customer_Name_Origin}  msg=The Expected Customer Name From SF Should Be ${Customer_Name_Origin} But The Value Is ${Customer_Name_SF}  ignore_case=True

Verify Invite To Pay Flag From Response Matches With The Value
    [Arguments]  ${Invite_To_Pay_Flag}
    ${Customer_InviteToPay_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Invite2Pay_Eligible__c"]}
    log  ${Customer_InviteToPay_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_InviteToPay_SF}  ${Invite_To_Pay_Flag}  msg=The Expected Invite2Pay Flag From SF Should Be ${Invite_To_Pay_Flag} But The Actual Value Is ${Customer_InviteToPay_SF}  ignore_case=True

Verify Confirm To Pay Flag From Response Matches With The Value
    [Arguments]  ${Confirm_To_Pay_Flag}
    ${Customer_ConfirmToPay_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Confirm2Pay_Eligible__c"]}
    log  ${Customer_ConfirmToPay_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_ConfirmToPay_SF}  ${Confirm_To_Pay_Flag}  msg=The Expected Invite2Pay Flag From SF Should Be ${Confirm_To_Pay_Flag} But The Actual Value Is ${Customer_ConfirmToPay_SF}  ignore_case=True

Verify Customer Store Name From Response Matches With The Name
    [Documentation]    Verifies The Customer Store Name From SF Contact Details Matches With Customer Store
    [Arguments]    ${Cust_Store_Name_InternalDS}
    ${Customer_StoreName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Store_Name__r"]["Name"]}
    log  ${Customer_StoreName_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_StoreName_SF}' == '${Cust_Store_Name_InternalDS}'

Verify Has Design Appointment From Response Matches With The Value
    [Documentation]    Verifies Has Design Appointment From SF Opportunity Details Matches With the expected value
    [Arguments]    ${Cust_Has_DesignAppointment_InternalDS}
    ${Customer_HasDesignAppointment_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Has_Design_Apppointment__c"]}
    log  ${Customer_HasDesignAppointment_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_HasDesignAppointment_SF} == ${Cust_Has_DesignAppointment_InternalDS}

Verify Appointment Type From Response Matches With The Value
    [Documentation]    Verifies Has Design Appointment From SF Opportunity Details Matches With the expected value
    [Arguments]    ${Cust_AppointmentType_InHome_InternalDS}
    ${Customer_DesignAppointmentType_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Appointment_Type__c"]}
    log  ${Customer_DesignAppointmentType_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_DesignAppointmentType_SF}' == '${Cust_AppointmentType_InHome_InternalDS}'

Verify Customer Email From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer Email From SF Contact Details Matches With Customer Origin System And CRM
    [Arguments]    ${Customer_Email_Origin}
    ${Customer_Email_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Email"]}
    log  ${Customer_Email_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Email_SF}  ${Customer_Email_Origin}  msg=The Expected Customer Email From SF Should Be ${Customer_Email_Origin} But The Value Is ${Customer_Email_SF}  ignore_case=True
    #run keyword and continue on failure  SHOULD BE TRUE  '${Customer_Email_SF}' == '${Customer_Email_CRM}'

Verify Customer Type From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer Type From SF Contact Details Matches With Customer Origin System And CRM
    [Arguments]    ${Customer_Type_Origin}

    ${Customer_Type_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Customer_Type__c"]}
    log  ${Customer_Type_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Customer_Type_Origin}  ignore_case=True  msg=The Expected Customer Type From SF Should Be ${Customer_Type_Origin} But The Value Is ${Customer_Type_SF}
    #run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Customer_Type_CRM}    ignore_case=True

Verify Customer CompanyName From Response Is LastName Household When The Company Name Is Not Set
    [Documentation]    Verifies The Customer CompanyName From SF Contact Details Matches With Customer LastName Household
    [Arguments]    ${Customer_Company_Name}
    ${Customer_CompanyName_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Company_Name_Migration__c"]}
    log  ${Customer_CompanyName_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_CompanyName_SF}  ${Customer_Company_Name}  ignore_case=True
    #run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Cust_CustType_Ecomm}    ignore_case=True


Verify Customer EcommID From Response And Verify Value Matches With CRM
    [Documentation]    Verifies The Customer EcommID From SF Contact Details Matches With EcommID From CRM
    [Arguments]    ${Customer_EcommID_CRM}
    ${Customer_EcommID_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["ecommID__c"]}
    log  ${Customer_EcommID_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_EcommID_SF}' == '${Customer_EcommID_CRM}'

Verify Customer IsPro From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer IsPro From SF Contact Details Matches With Customer IsPro From Origin And CRM
    [Arguments]    ${Customer_IsPro_Origin}
    
    ${Customer_IsPro_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["PRO__c"]}
    log  ${Customer_IsPro_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_IsPro_SF} == ${Customer_IsPro_Origin}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Customer_IsPro_SF} == ${Customer_IsPro_CRM}

Verify Customer Origin System From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer OriginSystem From SF Contact Details Matches With Customer OriginSystem and CRM
    [Arguments]    ${Customer_OriginSystem_Origin}
    ${Customer_OriginSystem_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Origin_System__c"]}
    log  ${Customer_OriginSystem_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_OriginSystem_SF}  ${Customer_OriginSystem_Origin}  msg=The Origin System In SF For The Contact Should Be ${Customer_OriginSystem_Origin} But The Actual Value Is ${Customer_OriginSystem_SF}  ignore_case=True
    #run keyword and continue on failure  SHOULD BE TRUE  '${Customer_OriginSystem_SF}' == '${Customer_OriginSystem_CRM}'

Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With
    [Documentation]    Verifies The Customer EmailOptIn From SF Contact Details Matches With Customer OriginSystem and CRM
    [Arguments]    ${Customer_Number}    ${Customer_EmailOptin_Origin}

    ${SF_Contact_MarketingOptIn_Query} =  Catenate	  SEPARATOR=+	q=SELECT  General_Marketing_Opt_In__c  FROM  Communication_Preference__c  WHERE  Contact__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_OptIn_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_MarketingOptIn_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_OptIn_Response}
    ${Customer_EmailMarketingOptIn_SF} =  set variable  ${GET_SF_Contact_OptIn_Response.json()['records'][0]["General_Marketing_Opt_In__c"]}
    log  ${Customer_EmailMarketingOptIn_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_EmailMarketingOptIn_SF} == ${Customer_EmailOptin_Origin}  msg=The Email OptIn Value IN SF Should Be ${Customer_EmailOptin_Origin} But The Actual Value Is ${Customer_EmailMarketingOptIn_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Customer_EmailMarketingOptIn_SF} == ${Customer_EmailOptin_CRM}

Verify Customer Media Marketing Opt In Value From Response And Verify The Value Matches With
    [Documentation]    Verifies The Customer EmailOptIn From SF Contact Details Matches With Customer OriginSystem and CRM
    [Arguments]    ${Customer_Number}    ${Customer_MediaOptin_Origin}

    ${SF_Contact_MediaMarketingOptIn_Query} =  Catenate	  SEPARATOR=+	q=SELECT  Media_Marketing_Opt_In__c  FROM  Communication_Preference__c  WHERE  Contact__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_OptIn_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_MediaMarketingOptIn_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_OptIn_Response}
    ${Customer_MediaMarketingOptIn_SF} =  set variable  ${GET_SF_Contact_OptIn_Response.json()['records'][0]["Media_Marketing_Opt_In__c"]}
    log  ${Customer_MediaMarketingOptIn_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_MediaMarketingOptIn_SF} == ${Customer_MediaOptin_Origin}  msg=The Email OptIn Value IN SF Should Be ${Customer_MediaOptin_Origin} But The Actual Value Is ${Customer_MediaMarketingOptIn_SF}

Verify Customer Last System Updated From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer LastUpdatedSystem From SF Contact Details Matches With LastUpdatedSystem In CRM
    [Arguments]    ${Customer_LastUpdatedSystem_Expected}

    ${Customer_LastUpdatedSystem_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Last_System_Updated__c"]}
    log  ${Customer_LastUpdatedSystem_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  '${Customer_LastUpdatedSystem_SF}' == '${Customer_LastUpdatedSystem_CRM}'
    #run keyword and continue on failure  SHOULD BE TRUE  '${Customer_LastUpdatedSystem_SF}' == '${Customer_LastUpdatedSystem_Expected}'  msg=The Last System Updated For The Contact In SF Should be ${Customer_LastUpdatedSystem_Expected} But The Value Is ${Customer_LastUpdatedSystem_SF}

Verify Customer Last System Updated From Response And Verify Value Matches With Website Billing Or POS Central
    [Documentation]    Verifies The Customer LastUpdatedSystem From SF Contact Details Matches With LastUpdatedSystem In CRM

    ${Customer_LastUpdatedSystem_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Last_System_Updated__c"]}
    log  ${Customer_LastUpdatedSystem_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  '${Customer_LastUpdatedSystem_SF}' == '${Customer_LastUpdatedSystem_CRM}'
    #run keyword and continue on failure  SHOULD Contain Any  ${Customer_LastUpdatedSystem_SF}  POS Central   Website - Billing Page

Verify Customer ProSubType From Response And Verify Value Is Null
    [Documentation]    Verifies The Customer ProSubType Is Unknown When Not Set

    ${Customer_ProSubType_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Type_of_Pro__c"]}
    log  ${Customer_ProSubType_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_ProSubType_SF}' == 'None'
    
Verify Customer ProSubType From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer ProSubType From The Response Matches With The Value From Origin System
    [Arguments]    ${Customer_ProSubType_Expected}
    
    ${Customer_ProSubType_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Type_of_Pro__c"]}
    log  ${Customer_ProSubType_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_ProSubType_Expected}  ${Customer_ProSubType_SF}    ignore_case=True  msg=The ProSubType For The Contact In SF Should be ${Customer_ProSubType_Expected} But The Value Is ${Customer_ProSubType_SF}
    
Verify Customer Primary Store Number Value From Response And Verify The Value Matches With
    [Documentation]    Verifies The Customer Primary Store In SF Matches With The Primary Store In Origin And CRM
    [Arguments]    ${Customer_PrimaryStore_Expected}
    
    ${Customer_PrimaryStore_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Primary_Store_Number__c"]}
    log  ${Customer_PrimaryStore_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Customer_PrimaryStore_SF}' == '${Customer_PrimaryStore_Expected}'  msg=The Primary Store For The Contact In SF Should be ${Customer_PrimaryStore_Expected} But The Value Is ${Customer_PrimaryStore_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  '${Customer_PrimaryStore_SF}' == '${Customer_PrimaryStore_CRM}'

Verify Customer Company Name From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer Primary Store In SF Matches With The Primary Store In Origin And CRM
    [Arguments]    ${Customer_CompanyName_Expected}
    ${Customer_CompanyName_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Company_Name__c"]}
    log  ${Customer_CompanyName_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_CompanyName_SF}  ${Customer_CompanyName_Expected}  ignore_case=True  msg=The Contact Company Name In SF Should Be ${Customer_CompanyName_Expected} But The Actual Value Is ${Customer_CompanyName_SF}

Verify Contractor Company Name From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer Primary Store In SF Matches With The Primary Store In Origin And CRM
    [Arguments]    ${Contractor_CompanyName_Expected}
    ${Contractor_CompanyName_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Company_Name__c"]}
    log  ${Contractor_CompanyName_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Contractor_CompanyName_SF}  ${Contractor_CompanyName_Expected}  ignore_case=True  msg=The Contact Contractor Company Name In SF Should Be ${Contractor_CompanyName_Expected} But The Actual Value Is ${Contractor_CompanyName_SF}

Verify Preferred Store Number From Response Matches With
    [Documentation]    Verifies The Customer Preferred Store In SF Matches With The Assigned Store In CRM
    [Arguments]    ${Customer_Preferred_Store_CRM}
    ${Customer_PreferredStoreNumber_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Preferred_Store_Number__c"]}
    log  ${Customer_PreferredStoreNumber_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_PreferredStoreNumber_SF}  ${Customer_Preferred_Store_CRM}  msg=The Contact Preferred Store In SF Should Be ${Customer_Preferred_Store_CRM} But The Actual Value Is ${Customer_PreferredStoreNumber_SF}

Verify Customer PhoneNumber From Response Matches With
    [Documentation]    Verifies The Customer PhoneNumber In SF Matches With The Ecomm Phone Number 
    [Arguments]    ${Customer_PhoneNumber_Expected}
    
    ${Customer_PhoneNumber_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Phone"]}
    log  ${Customer_PhoneNumber_SF}
    IF    '${Customer_PhoneNumber_SF}' == 'None'
        IF    '${Customer_PhoneNumber_Expected}' == '${EMPTY}'
            Log  The Customer Phone Number Is Blank As Expected
        ELSE
            Log  The Customer Phone Number Is Blank
            Run Keyword And Continue On Failure    Should Be True    ${Customer_PhoneNumber_SF} != None  msg=Customer PhoneNumber Is Blank
        END
            ELSE
        ${PhoneNumber_LastFour_Expected} =	Get Substring	${Customer_PhoneNumber_Expected}	 -4
        ${PhoneNumber_LastFour_SF} =	Get Substring	${Customer_PhoneNumber_SF}	 -4
        run keyword and continue on failure  Should Be Equal As Strings  ${PhoneNumber_LastFour_SF}  ${PhoneNumber_LastFour_Expected}  msg=The Contact PhoneNumber In SF Should Be ${Customer_PhoneNumber_Expected} But The Actual Value Is ${Customer_PhoneNumber_SF}
    END

Verify Customer Type From Response And Verify Value Is Homeowner
    [Arguments]     ${Customer_Type}
    ${Customer_Type_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Customer_Type__c"]}
    log  ${Customer_Type_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${Customer_Type_SF}  ${Customer_Type}  ignore_case=True


Verify Customer Marketing Email Opt In And PPR Marketing Opt In Value From Response And Verify The Value Matches With
    [Documentation]    Verifies The Customer EmailOptIn From SF Contact Details Matches With Customer OriginSystem and CRM
    [Arguments]    ${Customer_Number}    ${Customer_EmailOptin_Origin}    ${Customer_PPRMarketingOptin_Origin}

    ${SF_Contact_MarketingOptIn_Query} =  Catenate	  SEPARATOR=+	q=SELECT  General_Marketing_Opt_In__c,  PPR_Marketing_Opt_In__c  FROM  Communication_Preference__c  WHERE  Contact__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_OptIn_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_MarketingOptIn_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_OptIn_Response}
    ${Customer_EmailMarketingOptIn_SF} =  set variable  ${GET_SF_Contact_OptIn_Response.json()['records'][0]["General_Marketing_Opt_In__c"]}
    log  ${Customer_EmailMarketingOptIn_SF}
    ${Customer_PPRMarketingOptIn_SF} =  set variable  ${GET_SF_Contact_OptIn_Response.json()['records'][0]["PPR_Marketing_Opt_In__c"]}
    log  ${Customer_PPRMarketingOptIn_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_EmailMarketingOptIn_SF} == ${Customer_EmailOptin_Origin}  msg=The Contact EmailOptin In SF Should Be ${Customer_EmailOptin_Origin} But The Actual Value Is ${Customer_EmailMarketingOptIn_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Customer_PPRMarketingOptIn_SF} == ${Customer_PPRMarketingOptin_Origin}  msg=The Contact PPRMarketingOptIn In SF Should Be ${Customer_PPRMarketingOptin_Origin} But The Actual Value Is ${Customer_PPRMarketingOptIn_SF}

Verify Contact Lead Flag From The Response And Verify The Value Matches With
    [Documentation]  Verifying Contact Lead Flag For A Potential Customer
    [Arguments]  ${Lead_Flag}
    ${Contact_LeadFlag_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Lead__c"]}
    log  ${Contact_LeadFlag_SF}
    run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadFlag_SF} == ${Lead_Flag}  msg=The Lead Flag For The Contact In SF Should Be ${Lead_Flag} But The Lead Flag Is ${Contact_LeadFlag_SF}

Verify Contact Lead Source From The Response And Verify The Value Matches With
    [Arguments]  ${Lead_Source}
    ${Contact_LeadSource_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["LeadSource"]}
    log  ${Contact_LeadSource_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_LeadSource_SF}  ${Lead_Source}  ignore_case=True  msg=The Lead Source For The Contact In SF Should Be ${Lead_Source} But The Lead Source Is ${Contact_LeadSource_SF}

Verify Contact Lead Stage From The Response And Verify The Value Matches With
    [Arguments]  ${Lead_Stage}
    ${Contact_LeadStage_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Contact_Lead_Stage__c"]}
    log  ${Contact_LeadStage_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_LeadStage_SF}  ${Lead_Stage}  ignore_case=True  msg=The Lead Stage Value In SF Should Be ${Lead_Stage} But The Actual Value Is ${Contact_LeadStage_SF}

Verify Customer Address1 Value From Response Matches With The Value
    [Arguments]  ${Address1}
    ${Contact_Address1_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Mailing_Address_1__c"]}
    log  ${Contact_Address1_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Address1_SF}  ${Address1}  ignore_case=True  msg=The Address1 For The Contact In SF Should Be ${Address1} But The Value Is ${Contact_Address1_SF}


Validate Transaction Total Amount In SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_Response}  ${POS_Transaction_Total}
    ${SaleTransaction_Amount_SF} =  set variable  ${GET_SF_POS_Sale_Response.json()['records'][0]["CSTAMT__c"]}
    log  ${SaleTransaction_Amount_SF}
    ${POS_Transaction_Total_String} =  Replace String    ${POS_Transaction_Total}  $  ${EMPTY}
    ${POS_Transaction_Total_String} =  Replace String    ${POS_Transaction_Total_String}  ,  ${EMPTY}

    ${POS_Transaction_Total_Number} =  Convert To Number    ${POS_Transaction_Total_String}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${SaleTransaction_Amount_SF}  ${POS_Transaction_Total_Number}

Validate Transaction Customer Number In SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_Response}  ${POS_Customer_Number}
    ${SaleTransaction_Customer_Number_SF} =  set variable  ${GET_SF_POS_Sale_Response.json()['records'][0]["CSCUST__c"]}
    log  ${SaleTransaction_Customer_Number_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_Customer_Number_SF}  ${POS_Customer_Number}

Validate Sale Transaction Store Number In SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_Response}  ${POS_Store_Number}
    ${SaleTransaction_Store_Number_SF} =  set variable  ${GET_SF_POS_Sale_Response.json()['records'][0]["CSSTOR__c"]}
    log  ${SaleTransaction_Store_Number_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_Store_Number_SF}  ${POS_Store_Number}

Validate Line Item SKU From SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_LineItem_Response}   ${Product_Number}
    ${SaleTransaction_LineItem_SKUNumber_SF} =  set variable  ${GET_SF_POS_Sale_LineItem_Response.json()['records'][0]["SKU__c"]}
    log  ${SaleTransaction_LineItem_SKUNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_LineItem_SKUNumber_SF}  ${Product_Number}

Validate Line Item SKU Sample Flag From SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_LineItem_Response}   ${SampleFlag}
    ${SaleTransaction_LineItem_SKU_SampleFlag_SF} =  set variable  ${GET_SF_POS_Sale_LineItem_Response.json()['records'][0]["Sample__c"]}
    log  ${SaleTransaction_LineItem_SKU_SampleFlag_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_LineItem_SKU_SampleFlag_SF}  ${SampleFlag}   ignore_case=True

Validate Line Item Store Number From SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Store_Number}
    ${SaleTransaction_LineItem_StoreNumber_SF} =  set variable  ${GET_SF_POS_Sale_LineItem_Response.json()['records'][0]["Store_Number__c"]}
    log  ${SaleTransaction_LineItem_StoreNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_LineItem_StoreNumber_SF}  ${POS_Store_Number}   ignore_case=True

Validate Original Transaction Number For The Sale Line Item Matches With The Value
    [Arguments]  ${GET_SF_POS_Sale_LineItem_Response}  ${POS_Sale_Id}
    ${SaleTransaction_LineItem_OriginalTransactionNumber_SF} =  set variable  ${GET_SF_POS_Sale_LineItem_Response.json()['records'][0]["Original_Transaction_Number__c"]}
    log  ${SaleTransaction_LineItem_OriginalTransactionNumber_SF}
    ${SaleTransaction_LineItem_OriginalTransactionNumber_SF} =  Strip String    ${SaleTransaction_LineItem_OriginalTransactionNumber_SF}
    ${POS_Sale_Id} =  Strip String    ${POS_Sale_Id}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_LineItem_OriginalTransactionNumber_SF}  ${POS_Sale_Id}   ignore_case=True

Get The Point Event Details From Point Event Object In SF
    [Arguments]  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}  ${POS_Sale_Row_Dict}
    ${SaleTransaction_PointDetails_Points_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Points__c"]}
    log  ${SaleTransaction_PointDetails_Points_SF}

    ${SaleTransaction_PointDetails_SpendAmount_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Sale_Written_Total__c"]}
    log  ${SaleTransaction_PointDetails_SpendAmount_SF}

    ${SaleTransaction_PointDetails_SaleTransactionNumber_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["SaleLink__c"]}
    log  ${SaleTransaction_PointDetails_SaleTransactionNumber_SF}

    ${SaleTransaction_PointDetails_SaleCustomerNumber_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Original_Sale_Customer_Number__c"]}
    log  ${SaleTransaction_PointDetails_SaleCustomerNumber_SF}

    ${SaleTransaction_PointDetails_SaleStoreNumber_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Store_Name__c"]}
    log  ${SaleTransaction_PointDetails_SaleStoreNumber_SF}

    &{Point_Event_Details_Dict} =  Create Dictionary
                                   ...   Points                 ${SaleTransaction_PointDetails_Points_SF}
                                   ...   SaleWrittenTotal       ${SaleTransaction_PointDetails_SpendAmount_SF}
                                   ...   SaleTransactionNumber  ${SaleTransaction_PointDetails_SaleTransactionNumber_SF}
                                   ...   SaleCustomerNumber     ${SaleTransaction_PointDetails_SaleCustomerNumber_SF}
                                   ...   SaleStoreName          ${SaleTransaction_PointDetails_SaleStoreNumber_SF}

    RETURN  ${Point_Event_Details_Dict}

Validate Point Event Detail Points From SF Matches With The Value
    [Arguments]  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${Sale_Points}

    ${SaleTransaction_PointDetails_Points_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Points__c"]}
    log  ${SaleTransaction_PointDetails_Points_SF}

    ${POS_Transaction_LineItem_SubTotal_String} =  Replace String    ${Sale_Points}  $  ${EMPTY}
    ${POS_Transaction_LineItem_SubTotal_String} =  Replace String    ${POS_Transaction_LineItem_SubTotal_String}  ,  ${EMPTY}
    ${POS_Transaction_LineItem_SubTotal_Number} =  Convert To Number    ${POS_Transaction_LineItem_SubTotal_String}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${SaleTransaction_PointDetails_Points_SF}  ${POS_Transaction_LineItem_SubTotal_Number}

Validate Point Event Detail Spend Amount From SF Matches With The Value
    [Arguments]  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_Subtotal}
    ${SaleTransaction_PointDetails_SpendAmount_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Sale_Written_Total__c"]}
    log  ${SaleTransaction_PointDetails_SpendAmount_SF}

    ${POS_Transaction_LineItem_SubTotal_String} =  Replace String    ${POS_Sale_Subtotal}  $  ${EMPTY}
    ${POS_Transaction_LineItem_SubTotal_String} =  Replace String    ${POS_Transaction_LineItem_SubTotal_String}  ,  ${EMPTY}
    ${POS_Transaction_LineItem_SubTotal_Number} =  Convert To Number    ${POS_Transaction_LineItem_SubTotal_String}

    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${SaleTransaction_PointDetails_SpendAmount_SF}  ${POS_Transaction_LineItem_SubTotal_Number}


Validate Point Event Detail Sale Transaction Number From SF Matches With The Value
    [Arguments]  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_SaleId}
    ${POS_Sale_SaleId} =  Strip String    ${POS_Sale_SaleId}
    ${SaleTransaction_PointDetails_SaleTransactionNumber_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["SaleLink__c"]}
    log  ${SaleTransaction_PointDetails_SaleTransactionNumber_SF}
    Run Keyword And Continue On Failure  Should Contain  ${SaleTransaction_PointDetails_SaleTransactionNumber_SF}  ${POS_Sale_SaleId}

Validate Point Event Detail Customer Number From SF Matches With The Value
    [Arguments]  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_CustomerNumber}
    ${SaleTransaction_PointDetails_SaleCustomerNumber_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Original_Sale_Customer_Number__c"]}
    log  ${SaleTransaction_PointDetails_SaleCustomerNumber_SF}

    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_PointDetails_SaleCustomerNumber_SF}  ${POS_Sale_CustomerNumber}

Validate Point Event Detail Sale Transaction Type From SF Matches With The Value
    [Arguments]  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${Transaction_Type}
    ${SaleTransaction_PointDetails_SaleTransactionType_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Type__c"]}
    log  ${SaleTransaction_PointDetails_SaleTransactionType_SF}

    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${SaleTransaction_PointDetails_SaleTransactionType_SF}  ${Transaction_Type}

Validate Point Event Detail Store Name From SF Matches With The Value
    [Arguments]  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_StoreNumber}
    ${SaleTransaction_PointDetails_SaleStoreNumber_SF} =  set variable  ${GET_SF_POS_Sale_PointDetails_LineItem_Response.json()['records'][0]["Store_Name__c"]}
    log  ${SaleTransaction_PointDetails_SaleStoreNumber_SF}

    Run Keyword And Continue On Failure  Should Contain  ${SaleTransaction_PointDetails_SaleStoreNumber_SF}  ${POS_Sale_StoreNumber}

Validate Line Item Qty From SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_LineItem_Response}   ${Qty}
    ${SaleTransaction_LineItem_Qty_SF} =  set variable  ${GET_SF_POS_Sale_LineItem_Response.json()['records'][0]["Quantity__c"]}
    log  ${SaleTransaction_LineItem_Qty_SF}
    ${POS_QTY_Num} =  Convert To Number    ${Qty}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${SaleTransaction_LineItem_Qty_SF}  ${POS_QTY_Num}

Validate Line Item Unit Price From SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_LineItem_Response}   ${Price}
    ${SaleTransaction_LineItem_UnitPrice_SF} =  set variable  ${GET_SF_POS_Sale_LineItem_Response.json()['records'][0]["Unit_Price__c"]}
    log  ${SaleTransaction_LineItem_UnitPrice_SF}

    ${POS_Transaction_LineItem_UnitPrice_String} =  Replace String    ${Price}  $  ${EMPTY}
    ${POS_Transaction_LineItem_UnitPrice_String} =  Replace String    ${POS_Transaction_LineItem_UnitPrice_String}  ,  ${EMPTY}

    ${POS_Transaction_LineItem_UnitPrice_Number} =  Convert To Number    ${POS_Transaction_LineItem_UnitPrice_String}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${SaleTransaction_LineItem_UnitPrice_SF}  ${POS_Transaction_LineItem_UnitPrice_Number}


Validate Line Item SubTotal From SF Matches With The POS Value
    [Arguments]  ${GET_SF_POS_Sale_LineItem_Response}   ${Subtotal}
    ${SaleTransaction_LineItem_SubTotalPrice_SF} =  set variable  ${GET_SF_POS_Sale_LineItem_Response.json()['records'][0]["Total__c"]}
    log  ${SaleTransaction_LineItem_SubTotalPrice_SF}

    ${POS_Transaction_LineItem_SubTotal_String} =  Replace String    ${Subtotal}  $  ${EMPTY}
    ${POS_Transaction_LineItem_SubTotal_String} =  Replace String    ${POS_Transaction_LineItem_SubTotal_String}  ,  ${EMPTY}

    ${POS_Transaction_LineItem_SubTotal_Number} =  Convert To Number    ${POS_Transaction_LineItem_SubTotal_String}
    Run Keyword And Continue On Failure  Should Be Equal As Numbers  ${SaleTransaction_LineItem_SubTotalPrice_SF}  ${POS_Transaction_LineItem_SubTotal_Number}

Verify Cancelled Flag From Response
    [Documentation]    Verifies Has Design Appointment From SF Opportunity Details Matches With the expected value
    [Arguments]    ${Cancelled_Flag}
    ${CancelFlag_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Cancelled__c"]}
    log  ${CancelFlag_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${CancelFlag_SF}' == ${Cancelled_Flag}

Verify Rescheduled Flag From Response
    [Documentation]    Verifies Has Design Appointment From SF Opportunity Details Matches With the expected value
    [Arguments]    ${Reschedule_Flag}
    ${RescheduleFlag_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Rescheduled__c"]}
    log  ${RescheduleFlag_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${RescheduleFlag_SF}' == ${Reschedule_Flag}

Verify Contractor Name From Response Matches With The Name
    [Documentation]    Verifies The Customer Name From SF Contact Details Matches With Customer Origin System And CRM
    [Arguments]    ${Contractor_Name_Origin}
    ${Contractor_Name_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Contractor_Name__c"]}
    log  ${Contractor_Name_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Contractor_Name_SF}' == '${Contractor_Name_Origin}'  msg=The Expected Customer Name From SF Should Be ${Contractor_Name_Origin} But The Value Is ${Contractor_Name_SF}

Verify Contractor Email From Response And Verify Value Matches With
    [Documentation]    Verifies The Customer Email From SF Contact Details Matches With Customer Origin System And CRM
    [Arguments]    ${Contractor_Email_Origin}
    ${Contractor_Email_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Contractor_Email__c"]}
    log  ${Contractor_Email_SF}
    run keyword and continue on failure  SHOULD BE TRUE  '${Contractor_Email_SF}' == '${Contractor_Email_Origin}'  msg=The Expected Customer Email From SF Should Be ${Contractor_Email_Origin} But The Value Is ${Contractor_Email_SF}

Verify Contractor PhoneNumber From Response Matches With
    [Documentation]    Verifies The Customer PhoneNumber In SF Matches With The Ecomm Phone Number
    [Arguments]    ${Contractor_PhoneNumber_Expected}

    ${Contractor_PhoneNumber_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Contractor_Phone__c"]}
    log  ${Contractor_PhoneNumber_SF}
    IF    '${Contractor_PhoneNumber_SF}' == 'None'
        Log  The Customer Phone Number Is Blank
        Run Keyword And Continue On Failure    Should Be True    ${Contractor_PhoneNumber_SF} != None  msg=Customer PhoneNumber Is Blank
    ELSE
        ${PhoneNumber_LastFour_Expected} =	Get Substring	${Contractor_PhoneNumber_Expected}	 -4
        ${PhoneNumber_LastFour_SF} =	Get Substring	${Contractor_PhoneNumber_SF}	 -4
        run keyword and continue on failure  Should Be Equal As Strings  ${PhoneNumber_LastFour_SF}  ${PhoneNumber_LastFour_Expected}  msg=The Contact PhoneNumber In SF Should Be ${Contractor_PhoneNumber_Expected} But The Actual Value Is ${Contractor_PhoneNumber_SF}
    END

Validate Store PSM Matches With The Value
    [Arguments]  ${GET_SF_StoreAPI_PSM_Details_Response}  ${PSM_Name}
    ${Store_PSMDetails_PSM_SF} =  set variable  ${GET_SF_StoreAPI_PSM_Details_Response.json()['records'][0]["PSR1__r"]["Name"]}
    log  ${Store_PSMDetails_PSM_SF}

    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Store_PSMDetails_PSM_SF}  ${PSM_Name}  ignore_case=True

Validate Store PSM Name Matches With The Value
    [Arguments]  ${GET_SF_StoreAPI_PSM_Details_Response}  ${PSM_Name}
    ${Store_PSMDetails_PSMName_SF} =  set variable  ${GET_SF_StoreAPI_PSM_Details_Response.json()['records'][0]["PSM_Name__c"]}
    log  ${Store_PSMDetails_PSMName_SF}

    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Store_PSMDetails_PSMName_SF}  ${PSM_Name}  ignore_case=True

Validate Store PSM Email Matches With The Value
    [Arguments]  ${GET_SF_StoreAPI_PSM_Details_Response}  ${PSM_Email}
    ${Store_PSMDetails_PSMEmail_SF} =  set variable  ${GET_SF_StoreAPI_PSM_Details_Response.json()['records'][0]["PSM_Email__c"]}
    log  ${Store_PSMDetails_PSMEmail_SF}

    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Store_PSMDetails_PSMEmail_SF}  ${PSM_Email}  ignore_case=True
