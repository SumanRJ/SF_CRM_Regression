*** Settings ***
Documentation    All The Keywords Related To The Saleforce Contact API Are In Here
Library               RequestsLibrary
Library               BuiltIn
Resource              SalesforceContactAPIResponseValidations.robot
Resource              ../../Resources/FD_Global_Environment_Variables.robot


*** Variables ***


*** Keywords ***

Validate The Customer Contact Details Created In Ecomm In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Name_Ecomm}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_Ecomm}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_Ecomm}
    Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_Ecomm}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_Ecomm}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_Ecomm}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_LastSystemUpdated_Ecomm}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_HO_SF_Expected}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_Pro_SF_Expected}
    
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_CompanyName}
    IF    '${Cust_CustType_Ecomm}' == 'Pro'
         Verify Contact Lead Flag From The Response And Verify The Value Matches With   False
         Verify Contact Lead Stage From The Response And Verify The Value Matches With   	Engaged
    END

Validate The Customer Contact Details Created In Ecomm Through Design Scheduler In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Cust_Data_Create_Dict}     ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['CustFullName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CustomerType']}
    #Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['IsPro']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['OriginSystem']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Create_Dict['EmailOptIn']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['LastUpdatedSystem']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Homeowner'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['HOSFExpectedProSubtype']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Pro'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['PROSFExpectedProSubtype']}

    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CompanyName']}
    IF    '${Cust_Data_Create_Dict['CustomerType']}' == 'Pro'
         Verify Contact Lead Flag From The Response And Verify The Value Matches With   False
         Verify Contact Lead Stage From The Response And Verify The Value Matches With   	Engaged
    END

    
Validate The Customer Contact Details Created Through Guest Checkout In Ecomm In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer Created Through Guest Checkout And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Name_Ecomm}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_Ecomm}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_Ecomm}
    Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_Ecomm}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_Ecomm}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_Ecomm}
    Verify Customer Last System Updated From Response And Verify Value Matches With Website Billing Or POS Central
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_HO_SF_Expected}
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_Pro_SF_Expected}
    
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_CompanyName}
    Verify Preferred Store Number From Response Matches With  ${Customer_AssignedStore_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_PhoneNumber_Ecomm}
    IF    '${Cust_CustType_Ecomm}' == 'Pro'
         Verify Contact Lead Flag From The Response And Verify The Value Matches With   True
         Verify Contact Lead Stage From The Response And Verify The Value Matches With   	Gathered
    END
    
Validate The Customer Contact Details Created In CtoConnect In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The CtoConnect Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Name_CtoConnect}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_CtoConnect}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_CtoConnect}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_CtoConnect}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_CtoConnect}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_CtoConnect}
    #Verify Customer Primary Store Number Value From Response And Verify The Value Matches With  ${Customer_PrimaryStore_Ecomm}
    IF    '${Cust_CustType_CtoConnect}' == 'Homeowner'
        Verify Customer ProSubType From Response And Verify Value Is Null
    ELSE
         Verify Customer ProSubType From Response And Verify Value Matches With    ${Cust_ProSubType_CtoConnect}
    END
  
    Verify Customer PhoneNumber From Response Matches With  ${Cust_PhoneNumber_CtoConnect}

Validate The Customer Contact Details Created Through Catalog Request In Ecomm In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In The Ecomm Through Catalog Request Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}  ${Customer_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer Created Through Ecomm Catalog Request And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Customer_Data_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With    ${Customer_Data_Dict['CustomerType']}
    Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Customer_Data_Dict['IsPro']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Customer_Data_Dict['OriginSystem']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Customer_Data_Dict['LastUpdatedSystem']}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Customer_Data_Dict['ProSubType']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Customer_Data_Dict['CompanyName']}
    #Verify Customer Primary Store Number Value From Response And Verify The Value Matches With    ${Customer_AssignedStore_CRM}
    Verify Customer PhoneNumber From Response Matches With  ${Customer_Data_Dict['PhoneNumber']}

Validate The Customer Contact Details Updated Through Catalog Request In Ecomm In Salesforce Through API's
    [Documentation]    The Customer Details Updated For The Customer In The Ecomm Through Catalog Request Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}  ${Customer_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Customer_Data_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With   ${Customer_Data_Dict['CustomerType']}
    Verify Customer Origin System From Response And Verify Value Matches With      ${Customer_Data_Dict['OriginSystem']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Customer_Data_Dict['LastUpdatedSystem']}
    Verify Customer PhoneNumber From Response Matches With  ${Customer_Data_Dict['PhoneNumber']}

Verify The Customer Contact Details Created In Marketing Model In SF
    [Arguments]  ${Customer_Number}  ${Customer_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Customer_Data_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With   ${Customer_Data_Dict['CustomerType']}
    Verify Customer Origin System From Response And Verify Value Matches With      ${Customer_Data_Dict['OriginSystem']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer Media Marketing Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Customer_Data_Dict['MediaOptIn']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Customer_Data_Dict['LastUpdatedSystem']}
    Verify Customer PhoneNumber From Response Matches With  ${Customer_Data_Dict['PhoneNumber']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Customer_Data_Dict['CompanyName']}

Verify The HO Customer Contact Details Created In Marketing Model In SF
    [Arguments]  ${Customer_Number}  ${Customer_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Email From Response And Verify Value Matches With    ${Customer_Data_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With   ${Customer_Data_Dict['CustomerType']}
    Verify Customer Origin System From Response And Verify Value Matches With      ${Customer_Data_Dict['OriginSystem']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Customer_Data_Dict['EmailOptIn']}
    Verify Customer Media Marketing Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Customer_Data_Dict['MediaOptIn']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Customer_Data_Dict['LastUpdatedSystem']}

Validate The Customer Created From Contact Form Data In SF
    [Arguments]  ${Customer_Number}  ${Customer_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Customer_Data_Dict['Email']}
    Verify Customer Origin System From Response And Verify Value Matches With      ${Customer_Data_Dict['OriginSystem']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Customer_Data_Dict['EmailOptIn']}
    #Verify Customer PhoneNumber From Response Matches With  ${Customer_Data_Dict['PhoneNumber']}

Validate The Invite To Pay Flag In SF Matches With The Value
    [Arguments]  ${Customer_Number}  ${Invite_To_Pay_Flag}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Invite To Pay Flag From Response Matches With The Value  ${Invite_To_Pay_Flag}

Validate The Confirm To Pay Flag In SF Matches With The Value
    [Arguments]  ${Customer_Number}  ${Confirm_To_Pay_Flag}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Confirm To Pay Flag From Response Matches With The Value  ${Confirm_To_Pay_Flag}

Validate The Customer Created From MyProject Stakeholder Data In SF
    [Arguments]  ${Customer_Number}  ${Customer_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Customer_Data_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With   ${Customer_Data_Dict['CustomerType']}
    Verify Customer Origin System From Response And Verify Value Matches With      ${Customer_Data_Dict['OriginSystem']}
    Verify Customer PhoneNumber From Response Matches With  ${Customer_Data_Dict['PhoneNumber']}

Validate The Customer Contact Details Created In MyProject In Salesforce Through API's
    [Documentation]    The Customer Details Created For The Customer In MyProject Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The MyProject Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Name_MyProject}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Email_Id_MyProject}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_CustType_MyProject}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Is_Pro_MyProject}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_OriginSystem_Expected}
    Verify Customer Last System Updated From Response And Verify Value Matches With     ${Cust_LastSystemUpdated_Expected}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In_MyProject}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With  ${Cust_Primary_Store_Expected}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Pro_SubType_MyProject_SF_Expected}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_PhoneNumber_MyProject}
    IF    '${Cust_CustType_MyProject}' == 'Pro'
         Verify Contact Lead Flag From The Response And Verify The Value Matches With   True
         Verify Contact Lead Stage From The Response And Verify The Value Matches With   	Gathered
    END

Validate The Customer Data In SF After The Customer Is Updated In MyProject
    [Arguments]     ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Dict['ProSubType']}
    END

Validate The Contact Created Through Third Party Pickup In SF
    [Arguments]  ${Customer_Number}     ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The TPP Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['firstName']} ${Cust_Data_Dict['lastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['phoneNumber']}
    Verify Customer Type From Response And Verify Value Is Homeowner    ${Cust_CustType}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Marketing_Opt_In}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Origin_System}
    Verify Contact Lead Flag From The Response And Verify The Value Matches With   False
    Verify Contact Lead Source From The Response And Verify The Value Matches With   None
    Verify Contact Lead Stage From The Response And Verify The Value Matches With   	N/A

Validate The Contact Updated Through Third Party Pickup In SF
    [Arguments]  ${Customer_Number}     ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The TPP Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_Data_Dict['LastUpdatedSystem']}

Validate The Existing Contact Updated In Newsletter Signup In SF
    [Arguments]  ${Customer_Number}     ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The TPP Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_Data_Dict['LastUpdatedSystem']}

Validate The Customer Contact Details In SF For The Customer Created In Ecomm And Enrolled In PPR
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The PPR Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_Data_Dict['LastUpdatedSystem']}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With  ${Cust_Data_Dict['PrimaryStore']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    Verify Customer Marketing Email Opt In And PPR Marketing Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}  ${Cust_Data_Dict['EmailOptIn']}  ${Cust_Data_Dict['PPRMarketingOptIn']}


Validate The Customer Data In SF After The Customer Is Updated In Ecomm Billing Checkout Page
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Address1 Value From Response Matches With The Value  ${Cust_Data_Dict['Address1']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}
    Verify Customer Last System Updated From Response And Verify Value Matches With Website Billing Or POS Central

Validate The Customer Data In SF After The Customer Is Updated In CtoConnect
    [Arguments]  ${Customer_Number}  ${Cust_Data_Expected_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Expected_Dict['FirstName']} ${Cust_Data_Expected_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Expected_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Expected_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Expected_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Expected_Dict['EmailOptIn']}

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Overview Page
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With    ${Cust_Data_Dict['PrimaryStore']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType From Response And Verify Value Matches With    ${Cust_Data_Dict['ProSubType']}
    END

Validate The Customer Data In SF
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType From Response And Verify Value Matches With    ${Cust_Data_Dict['ProSubType']}
    END

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Account Edit Page
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With    ${Cust_Data_Dict['PrimaryStore']}
    Verify Preferred Store Number From Response Matches With  ${Cust_Data_Dict['PreferredStore']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType From Response And Verify Value Matches With    ${Cust_Data_Dict['ProSubType']}
    END

Validate The Customer Data In SF After The Customer Is Updated In SF Edit Page
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    #Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType From Response And Verify Value Matches With    ${Cust_Data_Dict['ProSubType']}
    END
Validate The Customer Data In SF For The Contact With Duplicate EmailID
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer EcommID From Response And Verify Value Matches With CRM    ${Customer_EcommId_CRM}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_Data_Dict['LastUpdatedSystem']}

Validate The Customer Data And Customer Preferences In Salesforce For The Contact
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}

Validate The POS Sale Transaction Header Details In Saleforce
    [Arguments]  ${POS_Sale_Row_Dict}
    Get The Salesforce Authorization Token
    ${GET_SF_POS_Sale_Response} =  Make A Get Request To The Salesforce Sale Object API For The POS Transaction Sale Details    ${POS_Sale_Row_Dict['Transaction #${SPACE}${SPACE}']}
    Validate Transaction Total Amount In SF Matches With The POS Value   ${GET_SF_POS_Sale_Response}  ${POS_Sale_Row_Dict['${SPACE}Subtotal']}
    IF    '${POS_Sale_Row_Dict['Customer ID']}' != '${EMPTY}'
        Validate Transaction Customer Number In SF Matches With The POS Value  ${GET_SF_POS_Sale_Response}  ${POS_Sale_Row_Dict['Customer ID']}
    END
    Validate Sale Transaction Store Number In SF Matches With The POS Value   ${GET_SF_POS_Sale_Response}  ${POS_Sale_Row_Dict['${SPACE}Store Number${SPACE}']}


Validate The POS Sale Transaction Line Item Details In Saleforce
    [Arguments]  ${POS_Sale_Row_Dict}
    Get The Salesforce Authorization Token
    ${GET_SF_POS_Sale_LineItem_Response} =  Make A Get Request To The Salesforce Sale Line Item Object API For The POS Transaction Sale Line Item Details    ${POS_Sale_Row_Dict['Transaction #${SPACE}${SPACE}']}
    Validate Line Item SKU From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Product number']}
    Validate Line Item Qty From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Qty']}
    Validate Line Item Unit Price From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Price']}
    Validate Line Item SubTotal From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Subtotal']}
    Validate Line Item SKU Sample Flag From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Sample Item']}
    Validate Line Item Store Number From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Store Number${SPACE}']}

Validate The Sale Line Item For POS Return Transaction
    [Arguments]  ${POS_Sale_Return_Body}  ${POS_Sale_Id}
    ${GET_SF_POS_Return_Sale_LineItem_Response} =  Make A Get Request To The Salesforce Sale Line Item Object API For The POS Return Transaction Sale Line Item Details    ${POS_Sale_Return_Body['transactionNumber__c']}
    Validate Original Transaction Number For The Sale Line Item Matches With The Value  ${GET_SF_POS_Return_Sale_LineItem_Response}  ${POS_Sale_Id}


Validate The POS Sale Transaction Sample Line Item Details In Saleforce
    [Arguments]  ${POS_Sale_Row_Dict}
    Get The Salesforce Authorization Token
    ${GET_SF_POS_Sale_LineItem_Response} =  Make A Get Request To The Salesforce Sample Sale Line Item Object API For The POS Transaction Sale Line Item Details    ${POS_Sale_Row_Dict['Transaction #${SPACE}${SPACE}']}
    Validate Line Item SKU From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Product number']}
    Validate Line Item Qty From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Qty']}
    Validate Line Item Unit Price From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Price']}
    #Validate Line Item SubTotal From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Subtotal']}
    Validate Line Item SKU Sample Flag From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Sample Item']}
    Validate Line Item Store Number From SF Matches With The POS Value  ${GET_SF_POS_Sale_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Store Number${SPACE}']}

Validate Point Event Details IN SF For The POS SALE PPR Contact
    [Arguments]  ${POS_Sale_Row_Dict}
    Get The Salesforce Authorization Token
    ${GET_SF_POS_Sale_PointDetails_LineItem_Response} =  Make A Get Request To The Salesforce Point Event Detail Object To Get The Sale Points Details    ${POS_Sale_Row_Dict['Transaction #${SPACE}${SPACE}']}
    Validate Point Event Detail Points From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Subtotal']}
    Validate Point Event Detail Spend Amount From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Subtotal']}
    Validate Point Event Detail Sale Transaction Number From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_Row_Dict['Transaction #${SPACE}${SPACE}']}
    Validate Point Event Detail Customer Number From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_Row_Dict['Customer ID']}
    Validate Point Event Detail Store Name From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_Row_Dict['${SPACE}Store Number${SPACE}']}

Get The Point Event Details In SF For The POS SALE PPR Contact
    [Arguments]  ${POS_Sale_Row_Dict}
    Get The Salesforce Authorization Token
    ${GET_SF_POS_Sale_PointDetails_LineItem_Response} =  Make A Get Request To The Salesforce Point Event Detail Object To Get The Sale Points Details    ${POS_Sale_Row_Dict['Transaction #${SPACE}${SPACE}']}
    ${Point_Event_Details_Dict} =  Get The Point Event Details From Point Event Object In SF  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}  ${POS_Sale_Row_Dict}
    RETURN  ${Point_Event_Details_Dict}

Validate Point Event Details IN SF For The POS Return SALE
    [Arguments]  ${POS_Sale_Body}   ${Point_Event_Details_Dict}
    Get The Salesforce Authorization Token
    ${GET_SF_POS_Sale_PointDetails_LineItem_Response} =  Make A Get Request To The Salesforce Point Event Detail Object To Get The Sale Points Details    ${POS_Sale_Body['transactionNumber__c']}
    Validate Point Event Detail Points From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   -${Point_Event_Details_Dict['Points']}
    Validate Point Event Detail Spend Amount From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   -${Point_Event_Details_Dict['SaleWrittenTotal']}
    Validate Point Event Detail Sale Transaction Number From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${POS_Sale_Body['transactionNumber__c']}
    Validate Point Event Detail Customer Number From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${Point_Event_Details_Dict['SaleCustomerNumber']}
    Validate Point Event Detail Store Name From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   ${Point_Event_Details_Dict['SaleStoreName']}
    Validate Point Event Detail Sale Transaction Type From SF Matches With The Value  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}   Return Transaction

Validate PSM Details For The Store After The ATC Update
    [Arguments]  ${User_Profile_Dict_Update}
    Get The Salesforce Authorization Token
    ${GET_SF_StoreAPI_PSM_Details_Response} =  Make A Get Request To The Salesforce Store Object Endpoint To Get The PSM Details    ${User_Profile_Dict_Update}
    Validate Store PSM Matches With The Value  ${GET_SF_StoreAPI_PSM_Details_Response}  ${User_Profile_Dict_Update['FIRST_NAME']} ${User_Profile_Dict_Update['LAST_NAME']}
    Validate Store PSM Name Matches With The Value  ${GET_SF_StoreAPI_PSM_Details_Response}  ${User_Profile_Dict_Update['FIRST_NAME']} ${User_Profile_Dict_Update['LAST_NAME']}
    Validate Store PSM Email Matches With The Value  ${GET_SF_StoreAPI_PSM_Details_Response}  ${User_Profile_Dict_Update['EMAIL']}

Get The Salesforce Authorization Token
    [Documentation]    Creates a SalesForce Authorization Token And Sets The SF_Authorization_Header As A Global Variable
    
    ${Query_Params_Auth} =                     CATENATE  SEPARATOR=&
                                        ...    grant_type=password
                                        ...    username=${SF_Auth_Token_UserName}
                                        ...    password=${SF_Auth_Token_Password}
                                        ...    client_id=${SF_Auth_Token_ClientId}
                                        ...    client_secret=${SF_Auth_Token_ClientSecret}

    ${Auth_Token_URL} =  set variable          https://${SF_Common_Url}/services/oauth2/token

    ${Post_Response} =  Post  ${Auth_Token_URL}  params=${Query_Params_Auth}  expected_status=any
    Status Should Be    200    ${Post_Response}
    ${SF_Access_Token} =  set variable  ${Post_Response.json()['access_token']}
    ${SF_Access_Token_Type} =  set variable  ${Post_Response.json()['token_type']}
    set global variable  ${SF_Access_Token}
    set global variable  ${SF_Access_Token_Type}
    ${SF_Authorization_Header} =  Create Dictionary    Authorization=${SF_Access_Token_Type} ${SF_Access_Token}
    set global variable  ${SF_Authorization_Header}
    RETURN    ${SF_Authorization_Header}

Make A Get Request To The Salesforce Store Object Endpoint To Get The PSM Details
    [Arguments]  ${User_Profile_Dict_Update}
    ${Store_Number} =  Strip String    ${User_Profile_Dict_Update['STORE']}
    ${SF_StoreObject_PSM_Details_Query} =  CATENATE  SEPARATOR=+  q=SELECT  PSR1__r.Name,  PSM_Email__c,  PSM_Name__c  FROM  Store__c   WHERE  Store_Number__c='${Store_Number}'
    ${GET_SF_StoreAPI_PSM_Details_Response} =  Get  url=${SF_Query_URL}  params=${SF_StoreObject_PSM_Details_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_StoreAPI_PSM_Details_Response}
    RETURN  ${GET_SF_StoreAPI_PSM_Details_Response}

Make A Get Request To The Salesforce Sale Object API For The POS Transaction Sale Details
    [Arguments]  ${Transaction_Number_POS}

    ${Transaction_Number_POS_Value} =  Strip String    ${Transaction_Number_POS}
    ${SF_POS_Sale_Query} =  CATENATE  SEPARATOR=+  q=SELECT  CSCUST__c,  CSTAMT__c,  CSSTOR__c  FROM  JDA_Sale__c  WHERE  POSTRANSACTION__c='${Transaction_Number_POS_Value}'
    ${GET_SF_POS_Sale_Response} =  Get  url=${SF_Query_URL}  params=${SF_POS_Sale_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_POS_Sale_Response}
    RETURN  ${GET_SF_POS_Sale_Response}

Make A Get Request To The Salesforce Sale Line Item Object API For The POS Transaction Sale Line Item Details
    [Arguments]  ${Transaction_Number_POS}
    ${Transaction_Number_POS_Value} =  Strip String    ${Transaction_Number_POS}
    ${SF_POS_Sale_Line_Item_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Quantity__c,  Unit_Price__c,  Total__c,  Sample__c,  Store_Number__c  FROM  JDA_Line__c  WHERE  Original_Transaction_Number__c='${Transaction_Number_POS_Value}'
    ${GET_SF_POS_Sale_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_POS_Sale_Line_Item_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_POS_Sale_LineItem_Response}
    RETURN  ${GET_SF_POS_Sale_LineItem_Response}

Make A Get Request To The Salesforce Sale Line Item Object API For The POS Return Transaction Sale Line Item Details
    [Arguments]  ${TransactionNumber}
    ${SF_POS_Sale_Line_Item_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Quantity__c,  Original_Transaction_Number__c,  Unit_Price__c,  Total__c,  Sample__c,  Store_Number__c  FROM  JDA_Line__c  WHERE  Sale__r.POSTRANSACTION__c='${TransactionNumber}'
    ${GET_SF_POS_Sale_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_POS_Sale_Line_Item_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_POS_Sale_LineItem_Response}
    RETURN  ${GET_SF_POS_Sale_LineItem_Response}

Make A Get Request To The Salesforce Sample Sale Line Item Object API For The POS Transaction Sale Line Item Details
    [Arguments]  ${Transaction_Number_POS}
    ${Transaction_Number_POS_Value} =  Strip String    ${Transaction_Number_POS}
    ${SF_POS_Sale_Line_Item_Query} =  CATENATE  SEPARATOR=+  q=SELECT  SKU__c,  Quantity__c,  Unit_Price__c,  Total__c,  Sample__c,  Store_Number__c  FROM  JDA_Line__c  WHERE  Original_Transaction_Number__c='${Transaction_Number_POS_Value}' AND Sample__c=True
    ${GET_SF_POS_Sale_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_POS_Sale_Line_Item_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_POS_Sale_LineItem_Response}
    RETURN  ${GET_SF_POS_Sale_LineItem_Response}

Make A Get Request To The Salesforce Point Event Detail Object To Get The Sale Points Details
    [Arguments]  ${Transaction_Number_POS}
    ${Transaction_Number_POS_Value} =  Strip String    ${Transaction_Number_POS}
    ${SF_POS_PointsDetail_Line_Item_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Points__c,  Type__c,  Sale_Written_Total__c,  SaleLink__c,  Original_Sale_Customer_Number__c,  Store_Name__c,  User_Store_Name__c  FROM  Point_Event__c  WHERE  Sale__r.POSTRANSACTION__c='${Transaction_Number_POS_Value}'
    ${GET_SF_POS_Sale_PointDetails_LineItem_Response} =  Get  url=${SF_Query_URL}  params=${SF_POS_PointsDetail_Line_Item_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_POS_Sale_PointDetails_LineItem_Response}
    RETURN  ${GET_SF_POS_Sale_PointDetails_LineItem_Response}

Make A Get Request To The Salesforce Contact API For The Ecomm Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  Primary_Store_Number__c,  Preferred_Store_Number__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Type_of_Pro__c,  Lead__c,  Contact_Lead_Stage__c,  LeadSource,  Mailing_Address_1__c,  Lowercase_State__c,  Invite2Pay_Eligible__c,  Confirm2Pay_Eligible__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}
    
Make A Get Request To The Salesforce Contact API For The CtoConnect Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Primary_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The Ecomm Customer Created Through Guest Checkout And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Preferred_Store_Number__c,  Type_of_Pro__c,  Lead__c,  Contact_Lead_Stage__c,  LeadSource  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The Ecomm Customer Created Through Ecomm Catalog Request And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Primary_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The MyProject Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Primary_Store_Number__c,  Type_of_Pro__c,  Lead__c,  Contact_Lead_Stage__c,  LeadSource  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The IME Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For IME Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Primary_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For IME Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  Type_of_Pro__c,  Origin_System__c,  Last_System_Updated__c,  Primary_Store_Number__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API To Validate The Contractor Created In Ecomm Design Appointment
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For IME Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name__c,  Origin_System__c,  Primary_Store_Number__c,  Lead__c,  LeadSource,  Contact_Lead_Stage__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Send A Post Request For Third Party Pickup
    [Arguments]     ${URL}  ${Headers}  ${Body}
    ${Post_Response_TPP} =  POST    url=${URL}  headers=${Headers}  json=${Body}
    Run Keyword And Continue On Failure    Status Should Be  201     ${Post_Response_TPP}
    #Log  ${Post_Response_TPP.json()['Email']}
    RETURN    ${Post_Response_TPP}

Make A Get Request To The Salesforce Contact API For The TPP Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For TPP Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Origin_System__c,  Company_Name__c,  Lead__c,  Last_System_Updated__c,  LeadSource,  Contact_Lead_Stage__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Make A Get Request To The Salesforce Contact API For The PPR Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query For PPR Customer And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Origin_System__c,  Company_Name_Migration__c,  Company_Name__c,  Last_System_Updated__c,  Primary_Store_Number__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}

Update The Customer Contact Details In SF
    [Arguments]  ${Customer_Number}  ${Customer_Data_Dict}

    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Id FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    ${Customer_Id_SF} =  set variable  ${GET_SF_Contact_Response.json()['records'][0]["Id"]}
    log  ${Customer_Id_SF}
    ${Customer_Update_Response} =  PATCH    url=https://${SF_Common_Url}/services/data/v54.0/sobjects/Contact/${Customer_Id_SF}    headers=${SF_Authorization_Header}    json=${Customer_Data_Dict}
    Status Should Be    204      ${Customer_Update_Response}

Create A Contact In Salesforce
    [Documentation]  Creates A Contact Taking In A Customer Contact Dictionary As An Argument
    [Arguments]  ${Customer_Data_Dict}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${Customer_Create_SF_Response} =  POST    url=https://${SF_Common_Url}/services/data/v54.0/sobjects/Contact/    headers=${SF_Authorization_Header}    json=${Customer_Data_Dict}
    Status Should Be    201      ${Customer_Create_SF_Response}
    ${Salesforce_Contact_Id} =  Set Variable  ${Customer_Create_SF_Response.json()["id"]}
    RETURN  ${Salesforce_Contact_Id}

Update The Email OptIn For The Contact In SF
    [Arguments]  ${Customer_Number}  ${Customer_Preferences_Dict}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Contact_Preferences_Query} =  Catenate	  SEPARATOR=+	q=SELECT  Id,  General_Marketing_Opt_In__c  FROM  Communication_Preference__c  WHERE  Contact__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Preference_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Preferences_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Preference_Response}
    ${Customer_Preference_Id_SF} =  set variable  ${GET_SF_Contact_Preference_Response.json()['records'][0]["Id"]}
    log  ${Customer_Preference_Id_SF}
    ${Customer_Update_EmailOptin_Response} =  PATCH    url=https://${SF_Common_Url}/services/data/v54.0/sobjects/Communication_Preference__c/${Customer_Preference_Id_SF}    headers=${SF_Authorization_Header}    json=${Customer_Preferences_Dict}
    Status Should Be    204      ${Customer_Update_EmailOptin_Response}

Make A Get Request To The Salesforce Contact API For The Ecomm Customer Updated Through Guest Checkout And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    #${SF_Query_URL} =  set variable            https://flooranddecor--devint.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Phone,  Customer_Type__c,  Company_Name_Migration__c,  Company_Name__c,  PRO__c,  ecommID__c,  Last_System_Updated__c,  Origin_System__c,  Preferred_Store_Number__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    #set global variable  ${SF_Query_URL}