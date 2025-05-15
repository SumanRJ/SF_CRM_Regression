*** Settings ***
Documentation    All The ES CRM Keywords Related To The Customer Ecomm Design Appointment Are Located Here
Library          String
Library          RequestsLibrary
Resource         CRMAPILibrary.robot


*** Variables ***

*** Keywords ***

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 1
    [Arguments]  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Create_Dict['FirstName']}  ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Create_Dict['CompanyName']}
    Verify Customer ProSubType Value From The Response Matches With The Value   ${Cust_Data_Create_Dict['ProSubType']}

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 2
    [Arguments]  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Create_Dict['FirstName']}  ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Update_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Update_Dict['CompanyName']}
    Verify Customer ProSubType Value From The Response Matches With The Value   ${Cust_Data_Update_Dict['ProSubType']}

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 3
    [Arguments]  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Create_Dict['FirstName']}  ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Update_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Update_Dict['CompanyName']}
    Verify Customer ProSubType Value From The Response Matches With The Value   ${Cust_Data_Update_Dict['ProSubType']}

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 4
    [Arguments]  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Create_Dict['FirstName']}  ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Update_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Create_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Create_Dict['CompanyName']}
    Verify Customer ProSubType Value From The Response Matches With The Value   ${Cust_Data_Create_Dict['ProSubType']}

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 5
    [Arguments]  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Create_Dict['FirstName']}  ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Update_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Update_Dict['CompanyName']}
    Verify Customer ProSubType Value From The Response Matches With The Value   ${Cust_Data_Update_Dict['ProSubType']}

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment-Scenario 6
    [Arguments]  ${Customer_Number}  ${Cust_Data_Create_Dict}  ${Cust_Data_Update_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Create_Dict['FirstName']}  ${Cust_Data_Create_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Create_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Create_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Create_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Update_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Create_Dict['CompanyName']}
    Verify Customer ProSubType Value From The Response Matches With The Value   ${Cust_Data_Create_Dict['ProSubType']}

Validate The Contractor Data In CRM After The Contractor Is Created Through Customer Ecomm Design Appointment
    [Arguments]  ${Cust_Data_Dict}
    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Data_Dict['Email']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Dict['Email']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Dict['PhoneNumber']}
    Verify Customer OriginSystem Value From The Response Matches With The value    ${Cust_Data_Dict['OriginSystem']}
    #Verify Customer LastUpdatedSystem Value From The Response Matches With The value    Pro/Homeowner Linking - Design Appointment
    Verify Customer PrimaryStore Value From The Response Matches With The value    ${Cust_Data_Dict['PrimaryStore']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Dict['CompanyName']}
    ${Contractor_Number} =  Get The Customer Number Of The Customer From The Response
    Set Test Variable    ${Contractor_Number}

Validate The Customer Data In CRM After The Customer Is Updated In Ecomm Design Appointment
    [Arguments]  ${Customer_Number}  ${Cust_Data_Dict}
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify FirstName LastName From The Response Matches With The Values  ${Cust_Data_Dict['FirstName']}  ${Cust_Data_Dict['LastName']}
    Verify Email From The Response Matches With The Value    ${Cust_Data_Dict['Email']}
    Verify Customer PhoneNumber From CRM Response Matches With The Value    ${Cust_Data_Dict['PhoneNumber']}
    Verify CustomerType From The Response Matches With The Value    ${Cust_Data_Dict['CustomerType']}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Data_Dict['EmailOptIn']}
    Verify Customer CompanyName From Response Matches With The Value    ${Cust_Data_Dict['CompanyName']}
    Verify Customer LastUpdatedSystem Value From The Response Matches With The value      ${Cust_Data_Dict['LastUpdatedSystem']}
    Verify Customer Phone Number For The Contact Matches To A Single Record  ${Cust_Data_Dict['PhoneNumber']}  ${Customer_Number}
    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
         Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Data_Dict['ProSubType']}
    END