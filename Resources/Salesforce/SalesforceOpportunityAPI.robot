*** Settings ***
Documentation    All The Keywords Related To The Salesforce Opportunity is Located Here

Resource    SalesforceContactAPI.robot

*** Variables ***


*** Keywords ***

Validate Opportunity For The IME Contact In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The IME Contact  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  	Research/Gathering

Validate Opportunity For The Customer With Design Appointment In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Design Appointment Contact  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  	Shopping
    Verify Has Design Appointment Flag On The Opportunity Matches With The Value  True
    Verify Store Name On The Opportunity Matches With The Value  104 - Dallas
    Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response

Validate Opportunity For The Customer Created From Catalog Request In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Catalog Request Contact  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  	Research/Gathering
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}

Get The Opportunity Details For The IME Contact
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Id,  StageName  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Opportunity Details For The Catalog Request Contact
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Opportunity Details For The Design Appointment Contact
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.Name,  Has_Design_Apppointment__c,  Store_Name__r.Name  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}


Verify Opportunity Stage Name For The Contact Matches With The Value
    [Arguments]  ${Expected_Stage_Name}
    ${Contact_Opportunity_StageName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["StageName"]}
    log  ${Contact_Opportunity_StageName_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_StageName_SF}  ${Expected_Stage_Name}  ignore_case=True

Verify Has Design Appointment Flag On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Has_Design_Appointment_Flag}
    ${Contact_Opportunity_HasDesignAppointment_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Has_Design_Apppointment__c"]}
    log  ${Contact_Opportunity_HasDesignAppointment_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_HasDesignAppointment_SF}  ${Expected_Has_Design_Appointment_Flag}  ignore_case=True

Verify Store Name On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Store_Name}
    ${Contact_Opportunity_StoreName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Store_Name__r"]["Name"]}
    log  ${Contact_Opportunity_StoreName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_StoreName_SF}  ${Expected_Store_Name}  ignore_case=True

Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response
    ${Contact_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Name"]}
    log  ${Contact_Opportunity_Name_SF}
    Set Test Variable     ${Contact_Opportunity_Name_SF}
    [Return]  ${Contact_Opportunity_Name_SF}

Verify Customer Number For The Contact On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Customer_Number}
    ${Contact_Opportunity_CustomerNumber_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Project_Customer__r"]["CUSTOMERNUMBER__c"]}
    log  ${Contact_Opportunity_CustomerNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_CustomerNumber_SF}  ${Expected_Customer_Number}  ignore_case=True


Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS
    [Documentation]    The Opportunity Details Created For The Customer In The Internal Designer Schedular Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Opportunity Details For The Design Appointment Contact   ${Customer_Number}
    Verify Has Design Appointment Flag On The Opportunity Matches With The Value  True
    Verify Store Name On The Opportunity Matches With The Value  117 - Arvada
    Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response

