*** Settings ***
Documentation    All The SF Keywords Related To The Customer Ecomm Design Appointment Are Located Here
Library          String
Library          RequestsLibrary
Resource    SalesforceContactAPI.robot
Resource    SalesforceOpportunityAPI.robot

*** Variables ***
${SF_Query_URL}             https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/

*** Keywords ***
Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 1
    [Arguments]     ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['Name']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['ProSubType']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CompanyName']}

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 2
    [Arguments]     ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['Name']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Update_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Update_Dict['ProSubType']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Update_Dict['CompanyName']}

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 3
    [Arguments]     ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['Name']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Update_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Create_Dict['EmailOptIn']}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Update_Dict['ProSubType']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Update_Dict['CompanyName']}

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 4
    [Arguments]     ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['Name']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Update_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Create_Dict['EmailOptIn']}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['ProSubType']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CompanyName']}

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 5
    [Arguments]     ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['Name']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Update_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Update_Dict['ProSubType']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Update_Dict['CompanyName']}

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment-Scenario 6
    [Arguments]     ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['Name']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['ProSubType']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CompanyName']}

Validate The Contractor Data In SF After The Contractor Is Created Through Customer Ecomm Design Appointment
    [Arguments]     ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Contractor Created In Ecomm Design Appointment    ${Customer_Number}
    #Verify Customer Name From Response Matches With The Name From  ${Cust_Data_Dict['Name']}  ${Customer_Name_CRM}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Contractor Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With    ${Cust_Data_Dict['PrimaryStore']}
    Verify Contact Lead Flag From The Response And Verify The Value Matches With   ${Cust_Data_Dict['LeadFlag']}
    Verify Contact Lead Source From The Response And Verify The Value Matches With   ${Cust_Data_Dict['LeadSource']}

    Verify Contact Lead Stage From The Response And Verify The Value Matches With   ${Cust_Data_Dict['LeadStage']}

Validate The Contractor Data In SF After The Contractor Is Created Through Customer New Ecomm Design Appointment
    [Arguments]     ${Customer_Number}      ${Contractor_Email}     ${Contractor_PhoneNumber}       ${Contractor_FirstName}      ${Contractor_LastName}     ${Contractor_CompanyName}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Design Appointment API For The Design Appointment Customer And Verify The Contractor Info In The Response    ${Customer_Number}
    Verify Contractor Name From Response Matches With The Name  ${Contractor_CompanyName}
    Verify Contractor Email From Response And Verify Value Matches With    ${Contractor_Email}
    Verify Contractor PhoneNumber From Response Matches With  ${Contractor_PhoneNumber}

Validate The Design Appointment Details In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Make A Get Request To The Salesforce Design Appointment API For The Design Appointment Customer And Verify The Response  ${Customer_Number}
    Verify Opportunity Name For The Design Appointment Matches With The Value  ${Contact_Opportunity_Name_SF}
    Verify Appointment Type For The Design Appointment Matches With The Value  s
    Verify Customer Number For The Design Appointment Matches With The Value  ${Customer_Number}
    Verify The Store Name For The Design Appointment Matches With The Value  106 - Kennesaw

Validate The Customer Data In SF After The Customer Is Updated In Ecomm Design Appointment
    [Arguments]     ${Customer_Number}  ${Cust_Data_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce Contact API To Validate The Customer Updated In Ecomm Design Appointment    ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Dict['FirstName']} ${Cust_Data_Dict['LastName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From Response Matches With  ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Dict['CustomerType']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}
    Verify Customer Last System Updated From Response And Verify Value Matches With    ${Cust_Data_Dict['LastUpdatedSystem']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType From Response And Verify Value Matches With     ${Cust_Data_Dict['ProSubType']}
    END

Make A Get Request To The Salesforce Design Appointment API For The Design Appointment Customer And Verify The Contractor Info In The Response
   [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing Customer Number in the Query And Verifies Response Is Successfull
   [Arguments]    ${Customer_Number}

   ${SF_Authorization_Header} =   Get The Salesforce Authorization Token
   ${SF_DesignAppointment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Contractor_Name__c,    Contractor_Email__c,    Contractor_Phone__c  FROM  Design_Appointment__c  WHERE  Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
   ${GET_SF_DesignAppointment_Response} =  Get  url=${SF_Query_URL}  params=${SF_DesignAppointment_Query}  headers=${SF_Authorization_Header}  expected_status=any
   Status Should Be    200    ${GET_SF_DesignAppointment_Response}
   set suite variable  ${GET_SF_DesignAppointment_Response}

Make A Get Request To The Salesforce Design Appointment API For The Design Appointment Customer And Verify The Response
   [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing Customer Number in the Query And Verifies Response Is Successfull
   [Arguments]    ${Customer_Number}

   ${SF_Authorization_Header} =   Get The Salesforce Authorization Token
   ${SF_DesignAppointment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Appointment_Type__c,  Project__r.Name,  Store__r.Name,  Customer__r.CUSTOMERNUMBER__c  FROM  Design_Appointment__c  WHERE  Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
   ${GET_SF_DesignAppointment_Response} =  Get  url=${SF_Query_URL}  params=${SF_DesignAppointment_Query}  headers=${SF_Authorization_Header}  expected_status=any
   Status Should Be    200    ${GET_SF_DesignAppointment_Response}
   set suite variable  ${GET_SF_DesignAppointment_Response}

Verify Opportunity Name For The Design Appointment Matches With The Value
    [Arguments]  ${Expected_Name}

    ${Contact_DesignApmnt_OpportunityName_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Project__r"]["Name"]}
    log  ${Contact_DesignApmnt_OpportunityName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_DesignApmnt_OpportunityName_SF}  ${Expected_Name}  ignore_case=True

Verify Appointment Type For The Design Appointment Matches With The Value
    [Arguments]  ${Expected_Appointment_Type}
    ${Contact_DesignApmnt_Type_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Appointment_Type__c"]}
    log  ${Contact_DesignApmnt_Type_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_DesignApmnt_Type_SF}  ${Expected_Appointment_Type}  ignore_case=True

Verify Customer Number For The Design Appointment Matches With The Value
    [Arguments]  ${Expected_Customer_Number}
    ${Contact_DesignApmnt_CustomerNumber_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Customer__r"]["CUSTOMERNUMBER__c"]}
    log  ${Contact_DesignApmnt_CustomerNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_DesignApmnt_CustomerNumber_SF}  ${Expected_Customer_Number}  ignore_case=True


Verify The Store Name For The Design Appointment Matches With The Value
    [Arguments]  ${Expected_Store_Name}
    ${Contact_DesignApmnt_StoreName_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Store__r"]["Name"]}
    log  ${Contact_DesignApmnt_StoreName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_DesignApmnt_StoreName_SF}  ${Expected_Store_Name}  ignore_case=True
