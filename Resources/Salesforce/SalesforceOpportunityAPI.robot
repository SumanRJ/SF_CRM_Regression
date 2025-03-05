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
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Quote_Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Quote Is Attached To The Opportunity  ${MyProject_QuoteId}  ${Quote_Opportunity_Name}

Validate Opportunity For The Customer With Quote Created From MyProject App
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The MyProject Quote Contact  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Purchasing
    Verify Store Name On The Opportunity Matches With The Value  104 - Dallas
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}

Validate Opportunity For The Customer With Sample Sale In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Customer With Sample Sale  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Shopping
    Verify Store Name On The Opportunity Matches With The Value  104 - Dallas
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    Verify Related Event On The Opportunity Matches With The Value  Sample Sale
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Sale Is Attached To The Opportunity  ${Opportunity_Name}  ${Customer_Number}

Validate Opportunity Details For The MyProject Customer With A Sale Created From POS
    [Arguments]  ${Customer_Number}   ${POS_Sale_Id}   ${Opportunity_Details_Expected_Dict}
    Get The Opportunity Details For The Customer With A POS Sale  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  ${Opportunity_Details_Expected_Dict['StageName']}
    Verify Converted Flag On The Opportunity Matches With The Value  ${Opportunity_Details_Expected_Dict['ConvertedFlag']}
    Verify Store Name On The Opportunity Matches With The Value  ${Opportunity_Details_Expected_Dict['OpportunityStore']}
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify POS Sale ID Is Attached To The Opportunity  ${Opportunity_Name}  ${POS_Sale_Id}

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

Validate Project Opportunity Details Created From Salesforce UI
    [Arguments]  ${Customer_Number}  ${Cust_Project_Oppor_Salesforce_UI_Dict}
    Get The Opportunity Details For The Customer With MyProject  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  ${Cust_Project_Oppor_Salesforce_UI_Dict['OpportunityStage']}
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    Verify Opportunity Store Details For The Contact Matches With The Value  ${Cust_Project_Oppor_Salesforce_UI_Dict['OpportunityStore']}
    Verify Opportunity Created By For The Contact Matches With The Value  Salesforce

Validate Outside Commercial Opportunity Details Created From Salesforce UI
    [Arguments]  ${OutsideCommercial_Oppor_Salesforce_UI_Dict}
    Get The Opportunity Details For Outside Commercial   ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityName']}
    Verify Opportunity Name For The Outside Commercial Matches With The Value  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityName']}
    Verify Opportunity Stage Name For The Outside Commercial Matches With The Value  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityStage']}
    Verify Opportunity Store Details For The Outside Commercial Matches With The Value  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityStore']}
    Verify Opportunity Lead Source For The Outside Commercial Matches With The Value  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityLeadSource']}
    Verify Opportunity Written Date For The Outside Commercial

Validate Project Room And Area From The Opportunity In SF
    [Arguments]  ${Customer_Number}  ${Project_Details_Dict}
    Get The Opportunity Details For The Customer With MyProject  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  shopping
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    Verify Project Reference Id From The Opportunity Matches With The Value  ${Project_Details_Dict['ProjectReferenceId']}
    ${Project_Id} =  Get The Project Id From The Project Opportunity In SF
    ${Project_Room_Details_Dict_SF} =  Get The Project Room Details From Room Object In SF  ${Project_Id}
    ${Project_Area_Details_Dict_SF} =  Get The Project Area Details From Area Object In SF  ${Project_Id}
    Run Keyword And Continue On Failure    Should Be Equal As Strings   ${Project_Room_Details_Dict_SF['ProjectRoomType']}   ${Project_Details_Dict['ProjectRoomType']}   ignore_case=True
    Run Keyword And Continue On Failure    Should Be Equal As Strings   ${Project_Area_Details_Dict_SF['ProjectRoomAreaType']}   ${Project_Details_Dict['ProjectRoomAreaType']}   ignore_case=True

Validate Opportunity For The Customer With Regular Sale Greater Than $100 In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Customer With regular Sale  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Installation
    Verify Store Name On The Opportunity Matches With The Value  106 - Kennesaw
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Sale Is Attached To The Opportunity  ${Opportunity_Name}  ${Customer_Number}

Validate Opportunity For The Customer With Regular Sale Less Than $100 In Salesforce Through API
    [Arguments]  ${Customer_Number}
    Get The Opportunity Details For The Customer With regular Sale  ${Customer_Number}
    Verify Opportunity Stage Name For The Contact Matches With The Value  Purchasing
    Verify Store Name On The Opportunity Matches With The Value  106 - Kennesaw
    Verify Customer Number For The Contact On The Opportunity Matches With The Value  ${Customer_Number}
    ${Opportunity_Name} =  Get The Opportunity Name From The Opportunity API Response
    Verify Sale Is Attached To The Opportunity  ${Opportunity_Name}  ${Customer_Number}

Validate The Contact Role On Opportunity For The IME Contact In SF
    [Arguments]  ${Customer_Data_Dict}
    Get The Contact Role Details On The Opportunity Through Query API  ${Customer_Data_Dict['email']}
    Verify Contact Name On The Contact Role Matches With The Value  ${Customer_Data_Dict['firstName']} ${Customer_Data_Dict['lastName']}
    Verify Contact Email On The Contact Role Matches With The Value  ${Customer_Data_Dict['email']}
    Verify Contact Phone On The Contact Role Matches With The Value  ${Customer_Data_Dict['phone']}
    Verify Contact Company On The Contact Role Matches With The Value  ${Customer_Data_Dict['company']}
    Verify Role On The Contact Role Matches With The Value  Primary
    Verify IsPrimary Flag On The Contact Role Matches With The Value  True

Validate The Contact Role On Opportunity For The Design Appointment Contact In SF
    [Arguments]  ${Customer_Data_Dict}
    Get The Contact Role Details On The Opportunity Through Query API  ${Customer_Data_Dict['Email']}
    Verify Contact Name On The Contact Role Matches With The Value  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Verify Contact Email On The Contact Role Matches With The Value  ${Customer_Data_Dict['Email']}
    Verify Contact Phone On The Contact Role Matches With The Value  ${Customer_Data_Dict['PhoneNumber']}
    Verify Contact Company On The Contact Role Matches With The Value  ${Customer_Data_Dict['CompanyName']}
    Verify Role On The Contact Role Matches With The Value  ${Customer_Data_Dict['Role']}
    Verify IsPrimary Flag On The Contact Role Matches With The Value  ${Customer_Data_Dict['IsPrimaryFlag']}

Validate The Contact Role For Contractor On Opportunity For The Design Appointment Contact In SF
    [Arguments]  ${Contractor_Data_Dict}
    Get The Contact Role Details On The Opportunity Through Query API  ${Contractor_Data_Dict['Email']}
    Verify Contact Name On The Contact Role Matches With The Value  ${Contractor_Data_Dict['Name']}
    Verify Contact Email On The Contact Role Matches With The Value  ${Contractor_Data_Dict['Email']}
    Verify Contact Phone On The Contact Role Matches With The Value  ${Contractor_Data_Dict['PhoneNumber']}
    Verify Contact Company On The Contact Role Matches With The Value  ${Contractor_Data_Dict['CompanyName']}
    Verify Role On The Contact Role Matches With The Value  Installer
    Verify IsPrimary Flag On The Contact Role Matches With The Value  False
    Verify Origin Source On The Contact Role Matches With The Value  Design Appointment

Validate Contact Role On The Opportunity For The Contact
    [Arguments]  ${Contact_Role_Expected_Data_Dict}
    Get The Contact Role Details On The Opportunity Through Query API  ${Contact_Role_Expected_Data_Dict['Email']}
    Verify Contact Name On The Contact Role Matches With The Value  ${Contact_Role_Expected_Data_Dict['FirstName']} ${Contact_Role_Expected_Data_Dict['LastName']}
    Verify Contact Email On The Contact Role Matches With The Value  ${Contact_Role_Expected_Data_Dict['Email']}
    Verify Contact Phone On The Contact Role Matches With The Value  ${Contact_Role_Expected_Data_Dict['PhoneNumber']}
    Verify Contact Company On The Contact Role Matches With The Value  ${Contact_Role_Expected_Data_Dict['CompanyName']}
    Verify Role On The Contact Role Matches With The Value  ${Contact_Role_Expected_Data_Dict['Role']}
    Verify IsPrimary Flag On The Contact Role Matches With The Value  ${Contact_Role_Expected_Data_Dict['IsPrimaryFlag']}
    Verify Origin Source On The Contact Role Matches With The Value  ${Contact_Role_Expected_Data_Dict['OriginSource']}

Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API
    [Documentation]    The Opportunity Details Created For The Customer In The Ecomm Designer Schedular Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Opportunity Details For The Design Appointment Contact   ${Customer_Number}
    Verify Has Design Appointment Flag On The Opportunity Matches With The Value  True
    Verify Store Name On The Opportunity Matches With The Value  106 - kennesaw
    Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response

Validate Contact Role Is Deleted On The Opportunity For The Contact
    [Arguments]  ${Contact_Role_Expected_Data_Dict}
    Get The Contact Role Details On The Opportunity Through Query API  ${Contact_Role_Expected_Data_Dict['Email']}
    Verify The Contact Role Is Deleted

Get The Contact Role Details On The Opportunity Through Query API
    [Arguments]  ${Customer_Email}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_ContactRole_Opportunity_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Role,  IsPrimary,  Contact.Name,  Contact.Email,  Contact.Phone,  Contact.Company_Name__c,  Origin_Source__c  FROM  OpportunityContactRole  WHERE  Contact.Email='${Customer_Email}'
    ${GET_SF_ContactRole_Response} =  Get  url=${SF_Query_URL}  params=${SF_ContactRole_Opportunity_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_ContactRole_Response}
    Set Test Variable    ${GET_SF_ContactRole_Response}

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

Get The Opportunity Details For The Customer With A POS Sale
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,  IsConverted__c,  Store_Name__r.Name,  Related_Events__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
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
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,  Project_Id__c,  My_Project_Reference_Id__c,  Created_By_System__c,  Store_Name__r.Name  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Opportunity Details For Outside Commercial
    [Arguments]  ${Opportunity_Name}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_OutsideCommercial_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Store_Name__r.Name,  LeadSource,  CloseDate,  AccountId  FROM  Opportunity  WHERE  Name='${Opportunity_Name}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_OutsideCommercial_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Get The Project Room Details From Room Object In SF
    [Arguments]  ${Project_Id}
    ${SF_Opportunity_ProjectRoom_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Type__c,  Id,  Active__c,  Room_Id__c,  Status__c,  Project_Id__c  FROM  Project_Room__c  WHERE  Project_Id__c='${Project_Id}'
    ${GET_SF_Opportunity_Room_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_ProjectRoom_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Room_Response}
    ${Project_Opportunity_RoomType_SF} =  set variable  ${GET_SF_Opportunity_Room_Response.json()['records'][-1]["Type__c"]}
    log  ${Project_Opportunity_RoomType_SF}

    ${Project_Opportunity_RoomId_SF} =  set variable  ${GET_SF_Opportunity_Room_Response.json()['records'][-1]["Room_Id__c"]}
    log  ${Project_Opportunity_RoomId_SF}

    ${Project_Opportunity_RoomActiveFlag_SF} =  set variable  ${GET_SF_Opportunity_Room_Response.json()['records'][-1]["Active__c"]}
    log  ${Project_Opportunity_RoomActiveFlag_SF}

     &{Project_Room_Details_Dict_SF} =  Create Dictionary
                                 ...    ProjectRoomId           ${Project_Opportunity_RoomId_SF}
                                 ...    ProjectRoomType         ${Project_Opportunity_RoomType_SF}
                                 ...    ProjectRoomActiveFlag   ${Project_Opportunity_RoomActiveFlag_SF}

    RETURN  ${Project_Room_Details_Dict_SF}

Get The Project Area Details From Area Object In SF
    [Arguments]  ${Project_Id}
    ${SF_Opportunity_ProjectRoomArea_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Type__c,  Id,  Active__c,  Area_Id__c,  Status__c,  Project_Id__c  FROM  Project_Room_Area__c  WHERE  Project_Id__c='${Project_Id}'
    ${GET_SF_Opportunity_RoomArea_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_ProjectRoomArea_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_RoomArea_Response}
    ${Project_Opportunity_RoomAreaType_SF} =  set variable  ${GET_SF_Opportunity_RoomArea_Response.json()['records'][-1]["Type__c"]}
    log  ${Project_Opportunity_RoomAreaType_SF}

    ${Project_Opportunity_RoomAreaId_SF} =  set variable  ${GET_SF_Opportunity_RoomArea_Response.json()['records'][-1]["Area_Id__c"]}
    log  ${Project_Opportunity_RoomAreaId_SF}

    ${Project_Opportunity_RoomAreaActiveFlag_SF} =  set variable  ${GET_SF_Opportunity_RoomArea_Response.json()['records'][-1]["Active__c"]}
    log  ${Project_Opportunity_RoomAreaActiveFlag_SF}

     &{Project_RoomArea_Details_Dict_SF} =  Create Dictionary
                                 ...    ProjectRoomAreaId       ${Project_Opportunity_RoomAreaId_SF}
                                 ...    ProjectRoomAreaType     ${Project_Opportunity_RoomAreaType_SF}
                                 ...    ProjectRoomActiveFlag   ${Project_Opportunity_RoomAreaActiveFlag_SF}

    RETURN  ${Project_RoomArea_Details_Dict_SF}

Get The Opportunity Details For The Customer With Regular Sale
    [Arguments]  ${Customer_Number}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Opportunity_Contact_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name,  Id,  StageName,  Project_Customer__r.CUSTOMERNUMBER__c,  Store_Name__r.Name,  Related_Events__c  FROM  Opportunity  WHERE  Project_Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_Opportunity_Response} =  Get  url=${SF_Query_URL}  params=${SF_Opportunity_Contact_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_Opportunity_Response}
    Set Test Variable    ${GET_SF_Opportunity_Response}

Verify Opportunity Name For The Outside Commercial Matches With The Value
    [Arguments]  ${OpportunityName}
    ${OC_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Name"]}
    log  ${OC_Opportunity_Name_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${OC_Opportunity_Name_SF}  ${OpportunityName}  ignore_case=True  msg=The Opportunity StageName In SF Should Be ${OpportunityName} But The Actual Value Is ${OC_Opportunity_Name_SF}

Verify Opportunity Stage Name For The Outside Commercial Matches With The Value
    [Arguments]  ${OpportunityStage}
    ${OC_Opportunity_StageName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["StageName"]}
    log  ${OC_Opportunity_StageName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${OC_Opportunity_StageName_SF}  ${OpportunityStage}  ignore_case=True  msg=The Opportunity StageName In SF Should Be ${OpportunityStage} But The Actual Value Is ${OC_Opportunity_StageName_SF}

Verify Opportunity Store Details For The Outside Commercial Matches With The Value
    [Arguments]  ${OpportunityStore}
    ${OC_Opportunity_StoreName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Store_Name__r"]["Name"]}
    log  ${OC_Opportunity_StoreName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${OC_Opportunity_StoreName_SF}  ${OpportunityStore}  ignore_case=True  msg=The Opportunity StoreName In SF Should Be ${OpportunityStore} But The Actual Value Is ${OC_Opportunity_StoreName_SF}

Verify Opportunity Lead Source For The Outside Commercial Matches With The Value
    [Arguments]  ${OpportunityLeadSource}
    ${OC_Opportunity_LeadSource_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["LeadSource"]}
    log  ${OC_Opportunity_LeadSource_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${OC_Opportunity_LeadSource_SF}  ${OpportunityLeadSource}  ignore_case=True  msg=The Opportunity StoreName In SF Should Be ${OpportunityLeadSource} But The Actual Value Is ${OC_Opportunity_LeadSource_SF}

Verify Opportunity Written Date For The Outside Commercial
    ${OC_Opportunity_ClosedDate_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["CloseDate"]}
    log  ${OC_Opportunity_ClosedDate_SF}

Verify Opportunity Stage Name For The Contact Matches With The Value
    [Arguments]  ${Expected_Stage_Name}
    ${Contact_Opportunity_StageName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["StageName"]}
    log  ${Contact_Opportunity_StageName_SF}
    #run keyword and continue on failure  SHOULD BE TRUE  ${Contact_LeadSource_SF} == ${Lead_Flag}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_StageName_SF}  ${Expected_Stage_Name}  ignore_case=True  msg=The Opportunity StageName In SF Should Be ${Expected_Stage_Name} But The Actual Value Is ${Contact_Opportunity_StageName_SF}

Verify Opportunity Store Details For The Contact Matches With The Value
    [Arguments]  ${OpportunityStore}
    ${Contact_Opportunity_StoreName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Store_Name__r"]["Name"]}
    log  ${Contact_Opportunity_StoreName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_StoreName_SF}  ${OpportunityStore}  ignore_case=True  msg=The Opportunity StoreName In SF Should Be ${OpportunityStore} But The Actual Value Is ${Contact_Opportunity_StoreName_SF}

Verify Opportunity Created By For The Contact Matches With The Value
    [Arguments]  ${Created_By_System}
    ${Contact_Opportunity_CreatedBySystem_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Created_By_System__c"]}
    log  ${Contact_Opportunity_CreatedBySystem_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_CreatedBySystem_SF}  ${Created_By_System}  ignore_case=True  msg=The Opportunity CreatedBySytem In SF Should Be ${Created_By_System} But The Actual Value Is ${Contact_Opportunity_CreatedBySystem_SF}

Verify Converted Flag On The Opportunity Matches With The Value
    [Arguments]  ${Converted_Flag_Expected}
    ${ContactSale_Opportunity_ConvertedFlag_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["IsConverted__c"]}
    log  ${ContactSale_Opportunity_ConvertedFlag_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${ContactSale_Opportunity_ConvertedFlag_SF}  ${Converted_Flag_Expected}  ignore_case=True  msg=The Opportunity Converted Flag In SF Should Be ${Converted_Flag_Expected} But The Actual Value Is ${ContactSale_Opportunity_ConvertedFlag_SF}

Verify Has Design Appointment Flag On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Has_Design_Appointment_Flag}
    ${Contact_Opportunity_HasDesignAppointment_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Has_Design_Apppointment__c"]}
    log  ${Contact_Opportunity_HasDesignAppointment_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_HasDesignAppointment_SF}  ${Expected_Has_Design_Appointment_Flag}  ignore_case=True  msg=The Has Design Appointment Flag On Opportunity In SF Should Be ${Expected_Has_Design_Appointment_Flag} But The Actual Value Is ${Contact_Opportunity_HasDesignAppointment_SF}

Verify Store Name On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Store_Name}
    ${Contact_Opportunity_StoreName_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Store_Name__r"]["Name"]}
    log  ${Contact_Opportunity_StoreName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_StoreName_SF}  ${Expected_Store_Name}  ignore_case=True  msg=The Store Name On Opportunity In SF Should Be ${Expected_Store_Name} But The Actual Value Is ${Contact_Opportunity_StoreName_SF}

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
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Opportunity_Name_From_Sale}    ${Opportunity_Name}  ignore_case=True  msg=The Opportunity Name From Sale In SF Should Be ${Opportunity_Name} But The Actual Value Is ${Opportunity_Name_From_Sale}

Verify POS Sale ID Is Attached To The Opportunity
    [Arguments]  ${Opportunity_Name}  ${POS_Sale_Id}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    ${SF_Sale_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Project__r.Name  FROM  JDA_Sale__c  WHERE  POSTRANSACTION__c='${POS_Sale_Id}'
    ${GET_SF_Sale_Response} =  Get  url=${SF_Query_URL}  params=${SF_Sale_Query}  headers=${SF_Authorization_Header}  expected_status=any
    ${Opportunity_Name_From_Sale} =  set variable  ${GET_SF_Sale_Response.json()['records'][0]["Project__r"]["Name"]}
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Opportunity_Name_From_Sale}    ${Opportunity_Name}  ignore_case=True  msg=The Opportunity Name From Sale In SF Should Be ${Opportunity_Name} But The Actual Value Is ${Opportunity_Name_From_Sale}


Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response
    ${Contact_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Name"]}
    log  ${Contact_Opportunity_Name_SF}
    Set Test Variable     ${Contact_Opportunity_Name_SF}
    RETURN  ${Contact_Opportunity_Name_SF}

Get The Opportunity Name From The Opportunity API Response
    ${Contact_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Name"]}
    log  ${Contact_Opportunity_Name_SF}
    Set Test Variable     ${Contact_Opportunity_Name_SF}
    RETURN  ${Contact_Opportunity_Name_SF}

Verify Customer Number For The Contact On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Customer_Number}
    ${Contact_Opportunity_CustomerNumber_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Project_Customer__r"]["CUSTOMERNUMBER__c"]}
    log  ${Contact_Opportunity_CustomerNumber_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_CustomerNumber_SF}  ${Expected_Customer_Number}  ignore_case=True  msg=The Customer Number For Contact On Opportunity In SF Should Be ${Expected_Customer_Number} But The Actual Value Is ${Contact_Opportunity_CustomerNumber_SF}

Verify Opportunity Name For The Quote Matches With The Value
    [Arguments]  ${Expected_Opportunity_Name}
    ${Contact_Opportunity_Name_SF} =  set variable  ${GET_SF_Opportunity_Quote_Response.json()['records'][0]["Opportunity"]["Name"]}
    log  ${Contact_Opportunity_Name_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_Name_SF}  ${Expected_Opportunity_Name}  ignore_case=True  msg=The Opportunity Name From Quote In SF Should Be ${Expected_Opportunity_Name} But The Actual Value Is ${Contact_Opportunity_Name_SF}

Verify Related Event On The Opportunity Matches With The Value
    [Arguments]  ${Expected_Related_Event}
    ${Contact_Opportunity_RelatedEvent_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Related_Events__c"]}
    log  ${Contact_Opportunity_RelatedEvent_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_RelatedEvent_SF}  ${Expected_Related_Event}  ignore_case=True  msg=The Related Event On Opportunity In SF Should Be ${Expected_Related_Event} But The Actual Value Is ${Contact_Opportunity_RelatedEvent_SF}

Verify Project Id From The Opportunity Matches With The Value
    [Arguments]  ${Project_Id}
    ${Contact_Opportunity_Project_Id_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Project_Id__c"]}
    log  ${Contact_Opportunity_Project_Id_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_Project_Id_SF}  ${Project_Id}  ignore_case=True  msg=The ProjectId On Opportunity In SF Should Be ${Project_Id} But The Actual Value Is ${Contact_Opportunity_Project_Id_SF}

Get The Project Id From The Project Opportunity In SF
    ${Contact_Opportunity_Project_Id_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["Project_Id__c"]}
    log  ${Contact_Opportunity_Project_Id_SF}
    RETURN  ${Contact_Opportunity_Project_Id_SF}

Verify Project Reference Id From The Opportunity Matches With The Value
    [Arguments]  ${ProjectReferenceId}
    ${Contact_Opportunity_Project_RefId_SF} =  set variable  ${GET_SF_Opportunity_Response.json()['records'][0]["My_Project_Reference_Id__c"]}
    log  ${Contact_Opportunity_Project_RefId_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${Contact_Opportunity_Project_RefId_SF}  ${ProjectReferenceId}  ignore_case=True  msg=The ProjectId On Opportunity In SF Should Be ${ProjectReferenceId} But The Actual Value Is ${Contact_Opportunity_Project_RefId_SF}

Validate Opportunity Details Created Through Internal Designer Schedular In Salesforce Through API's for Internal DS
    [Documentation]    The Opportunity Details Created For The Customer In The Internal Designer Schedular Are Verified In SF For The Customer Number Passed
    [Arguments]    ${Customer_Number}
    Get The Opportunity Details For The Design Appointment Contact   ${Customer_Number}
    Verify Has Design Appointment Flag On The Opportunity Matches With The Value  True
    Verify Store Name On The Opportunity Matches With The Value  117 - Arvada
    Get The Opportunity Name For The Design Appointment Contact From The Opportunity API Response


Verify Contact Name On The Contact Role Matches With The Value
    [Arguments]   ${Customer_Name_Expected}
    ${ContactRole_ContactName_SF} =  set variable  ${GET_SF_ContactRole_Response.json()['records'][0]["Contact"]["Name"]}
    log  ${ContactRole_ContactName_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${ContactRole_ContactName_SF}  ${Customer_Name_Expected}  ignore_case=True

Verify The Contact Role Is Deleted
    ${ContactRole_Row_Count} =  Get Length  ${GET_SF_ContactRole_Response.json()['records']}
    log  ${ContactRole_Row_Count}
    Run Keyword And Continue On Failure  Should Be True    ${ContactRole_Row_Count}==0

Verify Contact Email On The Contact Role Matches With The Value
    [Arguments]  ${Customer_Email_Expected}
    ${ContactRole_ContactEmail_SF} =  set variable  ${GET_SF_ContactRole_Response.json()['records'][0]["Contact"]["Email"]}
    log  ${ContactRole_ContactEmail_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${ContactRole_ContactEmail_SF}  ${Customer_Email_Expected}  ignore_case=True

Verify Contact Phone On The Contact Role Matches With The Value
    [Arguments]  ${Customer_Phone_Expected}
    ${ContactRole_ContactPhone_SF} =  set variable  ${GET_SF_ContactRole_Response.json()['records'][0]["Contact"]["Phone"]}
    log  ${ContactRole_ContactPhone_SF}
    IF    '${ContactRole_ContactPhone_SF}' == 'None'
        IF    '${Customer_Phone_Expected}' == '${EMPTY}'
            Log  The Customer Phone Number Is Blank As Expected
        ELSE
            Log  The Customer Phone Number Is Blank
            Run Keyword And Continue On Failure    Should Be True    ${ContactRole_ContactPhone_SF} != None  msg=Customer PhoneNumber Is Blank
        END
    ELSE
        ${PhoneNumber_LastFour_Expected} =	Get Substring	${Customer_Phone_Expected}	 -4
        ${PhoneNumber_LastFour_SF} =	Get Substring	${ContactRole_ContactPhone_SF}	 -4
        Run Keyword And Continue On Failure  Should Be Equal As Strings  ${PhoneNumber_LastFour_SF}  ${PhoneNumber_LastFour_Expected}  ignore_case=True
    END

Verify Contact Company On The Contact Role Matches With The Value
    [Arguments]  ${Customer_Company_Expected}
    ${ContactRole_ContactCompany_SF} =  set variable  ${GET_SF_ContactRole_Response.json()['records'][0]["Contact"]["Company_Name__c"]}
    log  ${ContactRole_ContactCompany_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${ContactRole_ContactCompany_SF}  ${Customer_Company_Expected}  ignore_case=True  msg=The Contact Company On The Contact Role In SF Should Be ${Customer_Company_Expected} But The Actual Value Is ${ContactRole_ContactCompany_SF}

Verify Role On The Contact Role Matches With The Value
    [Arguments]  ${Customer_Role_Expected}
    ${ContactRole_Role_SF} =  set variable  ${GET_SF_ContactRole_Response.json()['records'][0]["Role"]}
    log  ${ContactRole_Role_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${ContactRole_Role_SF}  ${Customer_Role_Expected}  ignore_case=True  msg=The Contact Role In SF Should Be ${Customer_Role_Expected} But The Actual Value Is ${ContactRole_Role_SF}

Verify IsPrimary Flag On The Contact Role Matches With The Value
    [Arguments]  ${Primary_Flag_Expected}
    ${ContactRole_IsRolePrimary_SF} =  set variable  ${GET_SF_ContactRole_Response.json()['records'][0]["IsPrimary"]}
    log  ${ContactRole_IsRolePrimary_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${ContactRole_IsRolePrimary_SF}  ${Primary_Flag_Expected}  ignore_case=True  msg=The Primary Flag In SF Should Be ${Primary_Flag_Expected} But The Actual Value Is ${ContactRole_IsRolePrimary_SF}

Verify Origin Source On The Contact Role Matches With The Value
    [Arguments]  ${Origin_Source}
    ${ContactRole_OriginSource_SF} =  set variable  ${GET_SF_ContactRole_Response.json()['records'][0]["Origin_Source__c"]}
    log  ${ContactRole_OriginSource_SF}
    Run Keyword And Continue On Failure  Should Be Equal As Strings  ${ContactRole_OriginSource_SF}  ${Origin_Source}  ignore_case=True  msg=The Origin Source In SF Should Be ${Origin_Source} But The Actual Value Is ${ContactRole_OriginSource_SF}
