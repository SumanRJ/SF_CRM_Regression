*** Settings ***
Documentation    All The ES CRM Keywords Related To The Customer MyProject Validations Are Located Here
Library          String
Library          RequestsLibrary
Resource         CRMAPILibrary.robot


*** Variables ***

*** Keywords ***
Validate The Customer Data In CRM After The Customer Is Updated In MyProject
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Dict['FirstName']}  ${Cust_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Dict['EmailOptIn']}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
       Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Dict['ProSubType']}
    END
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Dict['CompanyName']}