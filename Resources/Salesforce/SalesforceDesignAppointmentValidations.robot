*** Settings ***
Documentation    All The SF Keywords Related To The Customer Ecomm Design Appointment Are Located Here
Library          String
Library          RequestsLibrary
Resource    SalesforceContactAPI.robot

*** Variables ***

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
    #Verify Customer Company Name From Response And Verify Value Matches With    ${Cust_Data_Dict['CompanyName']}   ${Customer_CompanyName_CRM}
    Verify Customer Origin System From Response And Verify Value Matches With    ${Cust_Data_Dict['OriginSystem']}
    Verify Customer Primary Store Number Value From Response And Verify The Value Matches With    ${Cust_Data_Dict['PrimaryStore']}
    Verify Contact Lead Flag From The Response And Verify The Value Matches With   ${Cust_Data_Dict['LeadFlag']}
    Verify Contact Lead Source From The Response And Verify The Value Matches With   ${Cust_Data_Dict['LeadSource']}

    Verify Contact Lead Stage From The Response And Verify The Value Matches With   ${Cust_Data_Dict['LeadStage']}