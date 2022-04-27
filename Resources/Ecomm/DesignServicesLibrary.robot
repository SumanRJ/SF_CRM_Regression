*** Settings ***
Documentation    All The Keywords Related To The Ecomm Design Services Are Located Here

Resource        ../../PageObjects/EcommPageObjects/DesignServicesPage.robot


*** Variables ***

*** Keywords ***
Register A Customer In Ecomm On The Design Scheduler As
    [Documentation]    Creates Customer In Ecomm Through Design Services
    [Arguments]    ${Customer_Type}
    Navigate To Design Services Schedule Appointment Page
    Enter The Customer Details In The Design Appointment Page
    Select Design Appointment InStore And Select Time
    Confirm And Submit The Design Appointment
    Sleep    60s    
    
Navigate To Design Services Schedule Appointment Page
    Click On Design Services Header In The Ecomm Home Page
    Click On Design Appointment
    Go To The Schedule Design Appointment Page
    
Enter The Customer Details In The Design Appointment Page
    Select The Store For Design Appointment
    DesignServicesPage.Enter Customer FirstName
    DesignServicesPage.Enter Customer LastName
    DesignServicesPage.Enter Customer Email
    DesignServicesPage.Enter Customer PhoneNumber
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  DesignServicesPage.Select Customer Type As Homeowner  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  DesignServicesPage.Select Customer Type As Pro  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  DesignServicesPage.Select ProSubType And Enter The Company Name
    
    DesignServicesPage.Select Marketing Email OptIn Checkbox
    DesignServicesPage.Click Submit Button
    
Select The Store For Design Appointment
    Click On Store Picker Button
    Enter The Zipcode Of the Store For Design Appointment
    DesignServicesPage.Click The Search Button
    Select The First Store From The Search Results
    
Select Design Appointment InStore And Select Time
    Click On Schedule By Date
    Click On InStore
    Select Available Date From Calendar
    Select Available Time From Calendar
    Click Submit To Confirm The Time

Confirm And Submit The Design Appointment
    Click Next To Navigate To Project Details
    Click Next To Confirm The Details
    Click On Confirm And Submit To Confirm The Appointment