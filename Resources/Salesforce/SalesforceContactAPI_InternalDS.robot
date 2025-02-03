*** Settings ***
Documentation    All The Keywords Related To The Saleforce Contact API Are In Here
Library               RequestsLibrary
Library               BuiltIn
Resource              SalesforceContactAPIResponseValidations.robot


*** Variables ***



*** Keywords ***

Validate The Customer Contact Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS
    [Documentation]    The Customer Details Created For The Customer In The Internal Designer Schedular Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}   ${Cust_Data_Create_Dict}
    Get The Salesforce Authorization Token Internal DS
    Make A Get Request To The Salesforce Contact API For The Internal Designer Schedular Customer And Verify The Response     ${Customer_Number}
    Verify Customer Name From Response Matches With The Name  ${Cust_Data_Create_Dict['CustFullName']}
    Verify Customer Email From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['Email']}
    Verify Customer Type From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer IsPro From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['IsPro']}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Create_Dict['OriginSystem']}
    Verify Customer Marketing Email Opt In Value From Response And Verify The Value Matches With  ${Customer_Number}    ${Cust_Data_Create_Dict['EmailOptIn']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Homeowner'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['HOSFExpectedProSubtype']}

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Pro'
                    ...      Verify Customer ProSubType From Response And Verify Value Matches With  ${Cust_Data_Create_Dict['ProSubType']}

#Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS
#    [Documentation]    The Opportunity Details Created For The Customer In The Internal Designer Schedular Are Verified In SF For The Customer Number Passed
#    [Arguments]    ${Customer_Number}
#    Get The Salesforce Authorization Token Internal DS
#    Make A Get Request To The Salesforce Opportunity API For The Internal Designer Schedular Customer And Verify The Response   ${Customer_Number}
#    Verify Customer Store Name From Response Matches With The Name  ${Cust_Store_Name_InternalDS}
#    Verify Has Design Appointment From Response Matches With The Value  ${Cust_Has_DesignAppointment_InternalDS}

Validate Design Appointment Details Created Through Internal Designer Schedular In Salesforce Through API for Internal DS
    [Documentation]    The Design Appointment Details Created For The Customer In The Internal Designer Schedular Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}   ${Design_AppointmentType_InternalDS}
    Get The Salesforce Authorization Token Internal DS
    Make A Get Request To The Salesforce Design Appointment API For The Internal Designer Schedular Customer And Verify The Response   ${Customer_Number}
    Verify Appointment Type From Response Matches With The Value  ${Design_AppointmentType_InternalDS}
#    Verify the Duration matches with the value ${Appointment_Duration}

Get The Salesforce Authorization Token Internal DS
    [Documentation]    Creates a SalesForce Authorization Token And Sets The SF_Authorization_Header As A Global Variable

    ${Query_Params_Auth} =                     CATENATE  SEPARATOR=&
                                        ...    grant_type=password
                                        ...    username=***REMOVED_SERVICE_ACCOUNT***
                                        ...    password=***REMOVED_SF_AUTH_PASSWORD***
                                        ...    client_id=***REMOVED_SF_CLIENT_ID***
                                        ...    client_secret=***REMOVED_SF_CLIENT_SECRET***

    ${Auth_Token_URL} =  set variable          https://flooranddecor--devint.sandbox.my.salesforce.com/services/oauth2/token

    ${Post_Response} =  Post  ${Auth_Token_URL}  params=${Query_Params_Auth}  expected_status=any
    Status Should Be    200    ${Post_Response}
    ${SF_Access_Token} =  set variable  ${Post_Response.json()['access_token']}
    ${SF_Access_Token_Type} =  set variable  ${Post_Response.json()['token_type']}
    set global variable  ${SF_Access_Token}
    set global variable  ${SF_Access_Token_Type}
    ${SF_Authorization_Header} =  Create Dictionary    Authorization=${SF_Access_Token_Type} ${SF_Access_Token}
    set global variable  ${SF_Authorization_Header}
    [Return]    ${SF_Authorization_Header}


Make A Get Request To The Salesforce Contact API For The Internal Designer Schedular Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing A Contact Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/
    ${SF_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Email,  Customer_Type__c,  Company_Name_Migration__c,  PRO__c,  Last_System_Updated__c,  Origin_System__c,  Type_of_Pro__c  FROM  Contact  WHERE  CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Contact_Response} =  Get  url=${SF_Query_URL}  params=${SF_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Contact_Response}
    set suite variable  ${GET_SF_Contact_Response}
    set global variable  ${SF_Query_URL}

 Make A Get Request To The Salesforce Opportunity API For The Internal Designer Schedular Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing An Opportunity in the Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/
    ${SF_Opportunity_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  StageName,  Project_Customer__r.Name,  Store_Name__r.Name,  Has_Design_Apppointment__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    set suite variable  ${GET_SF_Opportunity_Response}
    set global variable  ${SF_Query_URL}

 Make A Get Request To The Salesforce Design Appointment API For The Internal Designer Schedular Customer And Verify The Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing Customer Number in the Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/
    ${SF_DesignAppointment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Appointment_Type__c,  Appointment_ID__c,  Request_ID__c FROM  Design_Appointment__c  WHERE  Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_DesignAppointment_Response} =  Get  url=${SF_Query_URL}  params=${SF_DesignAppointment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_DesignAppointment_Response}
    ${Customer_DesignAppointmentID_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Appointment_ID__c"]}
    log  ${Customer_DesignAppointmentID_SF}
    ${Customer_RequestID_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Request_ID__c"]}
    log  ${Customer_RequestID_SF}
    set suite variable  ${GET_SF_DesignAppointment_Response}
    Set Suite Variable    ${Customer_DesignAppointmentID_SF}
    Set Suite Variable    ${Customer_RequestID_SF}
    set global variable  ${SF_Query_URL}

 Validate Cancellation of Design Appointment Created Through Internal Designer Schedular In Salesforce Through API for Internal DS
    [Documentation]    The Design Appointment Details Created For The Customer In The Internal Designer Schedular Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}   ${Cancelled_Flag}
    Get The Salesforce Authorization Token Internal DS
    Make A Get Request To The Salesforce Design Appointment API For The Internal Designer Schedular Customer And Verify The Cancellation Response  ${Customer_Number}
    Verify Cancelled Flag From Response  ${Cancelled_Flag}

Validate Reschedule Flag of Design Appointment In Salesforce Through API
    [Documentation]    Reschedule Flag Is Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}   ${Reschedule_Flag}
    Get The Salesforce Authorization Token Internal DS
    Make A Get Request To The Salesforce Design Appointment API For The Internal Designer Schedular Customer And Verify The Cancellation Response  ${Customer_Number}
    Verify Rescheduled Flag From Response  ${Reschedule_Flag}

 Make A Get Request To The Salesforce Design Appointment API For The Internal Designer Schedular Customer And Verify The Cancellation Response
    [Documentation]    Sends A Get Request To The SalesForce Query URL By Passing Customer Number in the Query And Verifies Response Is Successfull
    [Arguments]    ${Customer_Number}
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/
    ${SF_DesignAppointment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Cancelled__c,  Rescheduled__c, Appointment_Type__c FROM  Design_Appointment__c  WHERE  Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_DesignAppointment_Response} =  Get  url=${SF_Query_URL}  params=${SF_DesignAppointment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_DesignAppointment_Response}
    set suite variable  ${GET_SF_DesignAppointment_Response}
    set global variable  ${SF_Query_URL}