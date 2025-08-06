*** Settings ***
Documentation    All The Keywords Related To The CRM API Are Located Here
Library          String
Library          RequestsLibrary
Resource         CRMAPIResponseValidate.robot
Resource         ../../Resources/FD_Global_Environment_Variables.robot

*** Variables ***

*** Keywords ***
Make A Get Request To The ES CRM API To Get The Customer Contact Details Created In Ecomm

     ${Customer_Param} =  convert to string  customerNumber=${Customer_Number_Ecomm}
     ${Authorization_Header_ESCRM}=  Create Dictionary  Ocp-Apim-Subscription-Key  ${Ocp_Apim_Subscription_Key}
     ${Customer_Response} =  GET   ${New_ES_CRM_API}/search-customernumber  params=${Customer_Param}  headers=${Authorization_Header_ESCRM}
     should be true  ${Customer_Response.status_code} == 200
     set suite variable  ${Customer_Response}
    #END

    
Make A Get Request To ES CRM API TO Get Contact Details By Email
    [Documentation]  Sends A Get Request To The ES CRM Search Email API And Verifies Response Returned Is Successfull.
    [Arguments]     ${Customer_Email}

    ${Customer_Email_Parsed} =	Replace String	${Customer_Email}	@	%40
    ${Customer_Param} =  convert to string  email=${Customer_Email_Parsed}
    ${Authorization_Header_ESCRM}=  Create Dictionary  Ocp-Apim-Subscription-Key  ${Ocp_Apim_Subscription_Key}
    ${Customer_Response} =  GET   ${New_ES_CRM_API}/search-email  params=${Customer_Param}  headers=${Authorization_Header_ESCRM}
    should be true  ${Customer_Response.status_code} == 200
    set suite variable  ${Customer_Response}

Make A Get Request To The ES CRM API To Get The Customer Contact Details
    [Documentation]  Sends A Get Request To The ES CRM Search CustomerNumber API And Returns The Response Object.
    [Arguments]     ${Customer_Number}
    
    ${Customer_Param} =  convert to string  customerNumber=${Customer_Number}
    ${Authorization_Header_ESCRM}=  Create Dictionary  Ocp-Apim-Subscription-Key  ${Ocp_Apim_Subscription_Key}
    ${Customer_Response} =  GET   ${New_ES_CRM_API}/search-customernumber  params=${Customer_Param}  headers=${Authorization_Header_ESCRM}
    should be true  ${Customer_Response.status_code} == 200
    set suite variable  ${Customer_Response}

Verify The Customer Contact Details In CRM Matches With Values Created In Cto Connect
    [Documentation]  The Customer Details Created In Cto Connect Are Verified In CRM For The Customer Number Passed
    [Arguments]    ${Customer_Number}  
    Verify CustomerNumber Value From The Response Matches With The Value  ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_First_Name_CtoConnect}  ${Cust_Last_Name_CtoConnect}
    Verify Email From The Response Matches With The Value    ${Cust_Email_Id_CtoConnect}
    Verify CustomerType From The Response Matches With The Value    ${Cust_CustType_CtoConnect}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Is_Pro_CtoConnect}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In_CtoConnect}
    Verify Customer OriginSystem Value From The Response Matches With The value   ${Cust_OriginSystem_CtoConnect}
    Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_ProSubType_CtoConnect}
    #Verify Customer AssignedStore Value From The Response Matches With The value    ${Customer_PrimaryStore_Ecomm}
    
Verify The Customer Contact Details From CRM Matches With Values Created In Ecomm
    [Documentation]  The Customer Details Created In ECOMM Are Verified In CRM For The Customer Number Passed
   
    #Verify CustomerNumber Value From The Response Matches With The Value    ${Customer_Number_Ecomm}
    Verify FirstName LastName From The Response Matches With The Values    ${Cust_First_Name_Ecomm}    ${Cust_Last_Name_Ecomm}
    Verify Email From The Response Matches With The Value    ${Cust_Email_Id_Ecomm}
    Verify CustomerType From The Response Matches With The Value    ${Cust_CustType_Ecomm}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Is_Pro_Ecomm}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In_Ecomm}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_OriginSystem_Ecomm}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Cust_OriginSystem_Ecomm}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_CompanyName}
    Get EcommID Of The Customer In CRM
    
Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Design Services
    [Documentation]  The Customer Details Created In ECOMM Through Design ServicesAre Verified In CRM For The Customer Email Passed
    [Arguments]     ${Cust_Data_Create_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Cust_Data_Create_Dict['FirstName']}    ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Create_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Create_Dict['CustomerType']}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['IsPro']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['EmailOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_Data_Create_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Cust_Data_Create_Dict['LastUpdatedSystem']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Homeowner'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['HOCRMExpectedProSubtype']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Pro'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['ProSubType']}

    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Create_Dict['CompanyName']}
    Get EcommID Of The Customer In CRM
    Get The Customer Number Of The Customer From The Response

Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Guest Checkout
    [Documentation]  The Customer Details Created In ECOMM Through Guest Chekout Are Verified In CRM For The Customer Email Passed
    
    Verify FirstName LastName From The Response Matches With The Values    ${Cust_First_Name_Ecomm}    ${Cust_Last_Name_Ecomm}
    Verify Email From The Response Matches With The Value    ${Cust_Email_Id_Ecomm}
    Verify CustomerType From The Response Matches With The Value    ${Cust_CustType_Ecomm}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Is_Pro_Ecomm}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In_Ecomm}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_OriginSystem_Ecomm}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The Values Website - Billing Or POS Central
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType_HO_CRM_Expected}  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType_Pro_CRM_Expected}
    
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_CompanyName}
    Get EcommID Of The Customer In CRM
    Get The Customer Number Of The Customer From The Response
    Get The Assigned Store Number From The Response
    
Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Newsletter Signup
    [Documentation]  The Customer Details Created In ECOMM Through Newsletter Signup Are Verified In CRM For The Customer Email Passed

    Verify FirstName LastName From The Response Matches With The Values    ${Cust_First_Name_Ecomm}    ${Cust_Last_Name_Ecomm}
    Verify Email From The Response Matches With The Value    ${Cust_Email_Id_Ecomm}
    Verify CustomerType From The Response Matches With The Value    ${Cust_CustType_Ecomm}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Is_Pro_Ecomm}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In_Ecomm}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_OriginSystem_Ecomm}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Cust_LastSystemUpdated_Ecomm}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType_HO_CRM_Expected}  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType_Pro_CRM_Expected}
    
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_CompanyName}
    Get EcommID Of The Customer In CRM
    Get The Customer Number Of The Customer From The Response
    Get The Assigned Store Number From The Response

Verify The Customer Contact Details In CRM Matches With Values Created In Ecomm Through Catalog Request
    [Documentation]  The Customer Details Created In ECOMM Through Catalog Request Are Verified In CRM For The Customer Email Passed
    [Arguments]  ${Cust_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Cust_Data_Dict['FirstName']}    ${Cust_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Dict['CustomerType']}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Data_Dict['IsPro']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_Data_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Cust_Data_Dict['LastUpdatedSystem']}
    Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Dict['ProSubType']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Dict['CompanyName']}
    Get EcommID Of The Customer In CRM
    Get The Customer Number Of The Customer From The Response
    Get The Assigned Store Number From The Response

Verify The Customer Contact Details In CRM Matches With The Contact Details From SF UI
    [Arguments]  ${Cust_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Cust_Data_Dict['FirstName']}    ${Cust_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Dict['CustomerType']}
    Verify Customer OriginSystem Value From The Response Matches With The Value  ${Cust_Data_Dict['OriginSystem']}
    Verify Customer PrimaryStore Value From The Response Matches With The Value    ${Cust_Data_Dict['PrimaryStore']}
    Verify Customer AssignedStore Value From The Response Matches With The Value    ${Cust_Data_Dict['PreferredStore']}
    Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Dict['ProSubType']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Dict['CompanyName']}

Verify The Customer Contact Details In CRM Matches With Values Updated In Ecomm Through Catalog Request
    [Documentation]  The Customer Details Created In ECOMM Through Catalog Request Are Verified In CRM For The Customer Email Passed
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Customer_Data_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}

Verify The Customer Contact Details Created In Marketing Model In CRM
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer CompanyName From Response Matches With The Value    ${Customer_Data_Dict['CompanyName']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer MediaMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['MediaOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Customer_Data_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}

Verify The HO Customer Contact Details Created In Marketing Model In CRM
    [Arguments]  ${Customer_Data_Dict}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer MediaMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['MediaOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Customer_Data_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}

Validate The Customer Created From Contact Form Data In CRM
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Customer_Data_Dict['OriginSystem']}

Validate The Customer Creation Data In ES CRM
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}


Validate The Customer Created From MyProject Stakeholder In CRM
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}

    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Customer_Data_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}

Verify The Customer Contact Details In CRM Matches With Values Created In MyProject Through Customer Creation
    [Documentation]  The Customer Details Created In MyProject Are Verified In ES CRM For The Customer

    Verify FirstName LastName From The Response Matches With The Values    ${Cust_First_Name_MyProject}    ${Cust_Last_Name_MyProject}
    Verify Email From The Response Matches With The Value    ${Cust_Email_Id_MyProject}
    Verify CustomerType From The Response Matches With The Value    ${Cust_CustType_MyProject}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Is_Pro_MyProject}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In_MyProject}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_OriginSystem_Expected}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Cust_LastSystemUpdated_Expected}
    #Run Keyword If  '${Cust_CustType_MyProject}' == 'Homeowner'
    #                ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType_MyProject_CRM_Expected}

    Run Keyword If  '${Cust_CustType_MyProject}' == 'Pro'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType_MyProject_CRM_Expected}

    Verify Customer CompanyName From Response Matches With The Value    ${Cust_CompanyName_MyProject}
    Get EcommID Of The Customer In CRM
    Get The Assigned Store Number From The Response

Validate The Contact Created Through Third Party Pickup In CRM
    [Documentation]     Verify The Contact Details Created Through Third Party Pickup Is Validated In CRM
    [Arguments]     ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['firstName']}    ${Customer_Data_Dict['lastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['phoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_CustType}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In}
    Verify Customer OriginSystem Value From The Response Matches With The value    ${Cust_Origin_System}
    Get The Customer Number Of The Customer From The Response

Validate The Contact Updated Through Third Party Pickup In CRM
    [Documentation]     Verify The Contact Details Created Through Third Party Pickup Is Validated In CRM
    [Arguments]     ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify Customer OriginSystem Value From The Response Matches With The value    ${Customer_Data_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}

Validate The Existing Contact Updated In Newsletter Signup In ES CRM
   [Arguments]  ${Customer_Data_Dict}
   Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
   Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
   Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
   Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
   Verify Customer OriginSystem Value From The Response Matches With The value    ${Customer_Data_Dict['OriginSystem']}
   Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}


Validate The Customer Contact Details In CRM For The Customer Created In Ecomm And Enrolled In PPR
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value    ${Customer_Data_Dict['OriginSystem']}
    Verify Customer CompanyName From Response Matches With The Value    ${Customer_Data_Dict['CompanyName']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}
    Verify Customer PPRMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['PPRMarketingOptIn']}
    Verify Customer PrimaryStore Value From The Response Matches With The value    ${Customer_Data_Dict['PrimaryStore']}

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Billing Checkout Page
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer Address1 Value From The CRM Response Matches With The Value    ${Customer_Data_Dict['Address1']}
    Verify Customer OriginSystem Value From The Response Matches With The value    ${Customer_Data_Dict['OriginSystem']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The Values Website - Billing Or POS Central

Validate The Customer Data In CRM After The Customer Is Updated In CtoConnect
    [Arguments]  ${Customer_Data_Expected_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Expected_Dict['FirstName']}    ${Customer_Data_Expected_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Expected_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Expected_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Expected_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Expected_Dict['EmailOptIn']}

Validate The Customer Data In ES CRM For The Contact With Duplicate EmailID
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value   ${Customer_Data_Dict['LastUpdatedSystem']}
    Get EcommID Of The Customer In CRM

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Overview Page
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Customer_Data_Dict['CompanyName']}
    Verify Customer Assigned Store Value From The Response Matches With The value    ${Customer_Data_Dict['HomeStore']}
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType Value From The Response Matches With The Value   ${Customer_Data_Dict['ProSubType']}
    END

Validate The Customer Data In CRM
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Customer_Data_Dict['CompanyName']}
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType Value From The Response Matches With The Value   ${Customer_Data_Dict['ProSubType']}
    END

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Account Edit Page
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Customer_Data_Dict['CompanyName']}
    Verify Customer PrimaryStore Value From The Response Matches With The value    ${Customer_Data_Dict['PrimaryStore']}
    Verify Customer AssignedStore Value From The Response Matches With The value  ${Customer_Data_Dict['PreferredStore']}
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType Value From The Response Matches With The Value   ${Customer_Data_Dict['ProSubType']}
    END

Validate The Customer Data In CRM After The Customer Is Updated In SF Edit Page
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Customer_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    #Verify Customer CompanyName From Response Matches With The Value    ${Customer_Data_Dict['CompanyName']}
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType Value From The Response Matches With The Value   ${Customer_Data_Dict['ProSubType']}
    END

Validate The Customer Data And Preferences In CRM
    [Arguments]  ${Customer_Data_Dict}
    Verify FirstName LastName From The Response Matches With The Values    ${Customer_Data_Dict['FirstName']}    ${Customer_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Customer_Data_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Customer_Data_Dict['CompanyName']}

Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    [Documentation]  The Customer Details Created Through Internal Design ServicesAre Verified In CRM For The Customer Email Passed
    [Arguments]     ${Cust_Data_Create_Dict}

    Verify FirstName LastName From The Response Matches With The Values    ${Cust_Data_Create_Dict['FirstName']}    ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Create_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Create_Dict['CustomerType']}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['IsPro']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['EmailOptIn']}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_Data_Create_Dict['OriginSystem']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Homeowner'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['HOCRMExpectedProSubtype']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Pro'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['ProSubType']}
    #    Get EcommID Of The Customer In CRM
    Get The Customer Number Of The Customer From The Response

Delete The Customer From CRM Through Through API
    [Documentation]    Deletes The Customer Number From CRM
    [Arguments]    ${Customer_Number}
    
    ${customer_param} =  convert to string  customerNumber=${Customer_Number}
    ${Authorization_Header_ESCRM}=  Create Dictionary  Ocp-Apim-Subscription-Key  ${Ocp_Apim_Subscription_Key}
    ${Customer_Response} =  DELETE   ${New_ES_CRM_API}/delete-customer  params=${Customer_Param}  headers=${Authorization_Header_ESCRM}
    should be true  ${Customer_Response.status_code} == 200