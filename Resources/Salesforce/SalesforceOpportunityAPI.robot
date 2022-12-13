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
    Verify Store Name On The Opportunity Matches With The Value  	106 - Kennesaw
    Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response

Validate Opportunity For The Customer Created From Catalog Request In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Catalog Request Contact  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  	Research/Gathering
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}

Validate Opportunity For The Customer With MyProject Quote In Salesforce Through API
    [Arguments]  ${Customer_Number}   ${MyProject_QuoteId}
    Get The Opportunity Details For The MyProject Quote Contact  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Purchasing
    Verify Store Name On The Opportunity Matches With The Value  104 - Dallas
    Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Quote_Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Quote Is Attached To The Opportunity  ${MyProject_QuoteId}  ${Quote_Opportunity_Name}

Validate Opportunity For The Customer With Sample Sale In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Customer With Sample Sale  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Shopping
    Verify Store Name On The Opportunity Matches With The Value  104 - Dallas
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    Verify Related Event On The Opportunity Matches With The Value  Sample Sale
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Sale Is Attached To The Opportunity  ${Opportunity_Name}  ${Customer_Number}

Validate Opportunity For The Customer With IME Quote In Salesforce Through API
    [Arguments]  ${Customer_Number}  ${Quote_Id}
    Get The Opportunity Details For The Customer With IME Quote  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Purchasing
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify IME Quote Is Attached To The Opportunity  ${Quote_Id}  ${Opportunity_Name}

Validate Opportunity For The Customer With MyProject In Salesforce Through API
   [Arguments]  ${Customer_Number}  ${Project_Id}
    Get The Opportunity Details For The Customer With MyProject  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  shopping
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Project Id From The Opportunity Matches With The Value  ${Project_Id}

Validate Opportunity For The Customer With Regular Sale Greater Than $100 In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Customer With regular Sale  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Installation
    Verify Store Name On The Opportunity Matches With The Value  104 - Dallas
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Sale Is Attached To The Opportunity  ${Opportunity_Name}  ${Customer_Number}

Validate Opportunity For The Customer With Regular Sale Less Than $100 In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Customer With regular Sale  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Purchasing
    Verify Store Name On The Opportunity Matches With The Value  104 - Dallas
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Sale Is Attached To The Opportunity  ${Opportunity_Name}  ${Customer_Number}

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

Get The Opportunity Details For The MyProject Quote Contact
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,  Store_Name__r.Name  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Opportunity Details For The Customer With Sample Sale
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,  Store_Name__r.Name,  Related_Events__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Opportunity Details For The Customer With IME Quote
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,   Related_Events__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Opportunity Details For The Customer With MyProject
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,  Project_Id__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Opportunity Details For The Customer With Regular Sale
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,  Store_Name__r.Name,  Related_Events__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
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

Verify Quote Is Attached To The Opportunity
    [Arguments]  ${Quote_Id}  ${Quote_Opportunity_Name}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Quote_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Opportunity.Name,  Contact.CUSTOMERNUMBER__c  FROM  Quote  WHERE  Quote_Id__c='${Quote_Id}'
    ${GET_SF_Opportunity_Quote_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Quote_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Quote_Response}
    Set Test Variable    ${GET_SF_Opportunity_Quote_Response}
    Verify Opportunity Name For The Quote Matches With The Value  ${Quote_Opportunity_Name}

 Verify IME Quote Is Attached To The Opportunity
    [Arguments]  ${Quote_Id}  ${Quote_Opportunity_Name}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Quote_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Opportunity.Name,  Contact.CUSTOMERNUMBER__c  FROM  Quote  WHERE  myOrderId__c='${Quote_Id}'
    ${GET_SF_Opportunity_Quote_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Quote_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Quote_Response}
    Set Test Variable    ${GET_SF_Opportunity_Quote_Response}
    Verify Opportunity Name For The Quote Matches With The Value  ${Quote_Opportunity_Name}


Verify Sale Is Attached To The Opportunity
    [Arguments]  ${Opportunity_Name}  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Sale_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Project__r.Name  FROM  JDA_Sale__c  WHERE  CSCUST__c='${Customer_Number}'
    ${GET_SF_Sale_Response} =  Get  url=${SF_Query_URL}  params=${SF_Sale_Query}  headers=${SF_Authorization_Header}  expected_status=any
    ${Opportunity_Name_From_Sale} =  set variable  ${GET_SF_Sale_Response.json()['records'][0]["Project__r"]["Name"]}
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Opportunity_Name_From_Sale}    ${Opportunity_Name}  ignore_case=True

Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response
    ${Contact_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Name"]}
    log  ${Contact_Opportunity_Name_SF}
    Set Test Variable     ${Contact_Opportunity_Name_SF}
    [Return]  ${Contact_Opportunity_Name_SF}

Get The Opportunity Name From The Opportunity API Response
    ${Contact_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Name"]}
    log  ${Contact_Opportunity_Name_SF}
    Set Test Variable     ${Contact_Opportunity_Name_SF}
    [Return]  ${Contact_Opportunity_Name_SF}

Verify Customer Number For The Contact On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Customer_Number}
    ${Contact_Opportunity_CustomerNumber_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Project_Customer__r"]["CUSTOMERNUMBER__c"]}
    log  ${Contact_Opportunity_CustomerNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_CustomerNumber_SF}  ${Expected_Customer_Number}  ignore_case=True

Verify Opportunity Name For The Quote Matches With The Value
    [Arguments]  ${Expected_Opportunity_Name}
    ${Contact_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Quote_Response.json()['records'][0]["Opportunity"]["Name"]}
    log  ${Contact_Opportunity_Name_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_Name_SF}  ${Expected_Opportunity_Name}  ignore_case=True

Verify Related Event On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Related_Event}
    ${Contact_Opportunity_RelatedEvent_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Related_Events__c"]}
    log  ${Contact_Opportunity_RelatedEvent_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_RelatedEvent_SF}  ${Expected_Related_Event}  ignore_case=True

Verify Project Id From The Opportunity Matches With The Value
     [Arguments]  ${Project_Id}
     ${Contact_Opportunity_Project_Id_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Project_Id__c"]}
    log  ${Contact_Opportunity_Project_Id_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_Project_Id_SF}  ${Project_Id}  ignore_case=True


Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS
    [Documentation]    The Opportunity Details Created For The Customer In The Internal Designer Schedular Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Opportunity Details For The Design Appointment Contact   ${Customer_Number}
    Verify Has Design Appointment Flag On The Opportunity Matches With The Value  True
    Verify Store Name On The Opportunity Matches With The Value  117 - Arvada
    Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response


