*** Settings ***
Documentation    All The Keywords Related To The Ecomm Design Services Are Located Here

Resource        ../../PageObjects/EcommPageObjects/DesignServicesPage.robot
Resource    ../../PageObjects/EcommPageObjects/HomePage.robot


*** Variables ***

*** Keywords ***
Register A Customer In Ecomm On The Design Scheduler As
    [Documentation]    Creates Customer In Ecomm Through Design Services
    [Arguments]    ${Customer_Type}
    Navigate To Design Services Schedule Appointment Page
    Enter The Customer Details In The Design Appointment Page
    Select Design Appointment InStore And Select Time
    Confirm And Submit The Design Appointment
    Sleep    60 s
    
Navigate To Design Services Schedule Appointment Page
    Click On Design Services Header In The Ecomm Home Page
    Click On Design Appointment
    Go To The Schedule Design Appointment Page
    
Enter The Customer Details In The Design Appointment Page
    Select The Store For Design Appointment
    DesignServicesPage.Enter Customer FirstName   ${Cust_First_Name_Ecomm}
    DesignServicesPage.Enter Customer LastName    ${Cust_Last_Name_Ecomm}
    DesignServicesPage.Enter Customer Email  ${Cust_Email_Id_Ecomm}
    DesignServicesPage.Enter Customer PhoneNumber  ${Cust_PhoneNumber_Ecomm}
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  DesignServicesPage.Select Customer Type As Homeowner  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  DesignServicesPage.Select Customer Type As Pro  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  DesignServicesPage.Select ProSubType And Enter The Company Name  ${Cust_Pro_SubType}  ${Cust_CompanyName}
    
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

Select Design Appointment By Designer And InStore And Select Time
    Click On Schedule By Designer
    Click On InStore
    Select The Designer For Design Appointment
    Select The Date And Time For Design Appointment


Confirm And Submit The Design Appointment
    Click Next To Navigate To Project Details
    Click Next To Confirm The Details
    Click On Confirm And Submit To Confirm The Appointment

Update Customer Data And Schedule Appointment In Ecomm Design Appointment
    [Arguments]     ${Customer_Data_Dict}
    Navigate To Design Services Schedule Appointment Page
    Add Or Update The Customer Details In The Design Appointment Page  ${Customer_Data_Dict}
    Select Design Appointment InStore And Select Time
    Confirm And Submit The Design Appointment
    Sleep    15s

Add Customer Data And Schedule Appointment In Ecomm Design Appointment
    [Arguments]     ${Customer_Data_Dict}
    Navigate To Design Services Schedule Appointment Page
    Add Or Update The Customer Details In The Design Appointment Page  ${Customer_Data_Dict}
    #Select Design Appointment By Designer And InStore And Select Time
    Select Design Appointment InStore And Select Time
    Confirm And Submit The Design Appointment
    Sleep    45s

Add Or Update The Customer Details In The Design Appointment Page
    [Arguments]  ${Customer_Data_Dict}
    Select The Store For Design Appointment
    DesignServicesPage.Enter Customer FirstName  ${Customer_Data_Dict['FirstName']}
    DesignServicesPage.Enter Customer LastName  ${Customer_Data_Dict['LastName']}
    DesignServicesPage.Enter Customer Email     ${Customer_Data_Dict['Email']}
    DesignServicesPage.Enter Customer PhoneNumber   ${Customer_Data_Dict['PhoneNumber']}
    Run Keyword If  '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
                    ...  DesignServicesPage.Select Customer Type As Homeowner

    Run Keyword If  '${Customer_Data_Dict['CustomerType']}' == 'Pro'
                    ...  DesignServicesPage.Select Customer Type As Pro

    Run Keyword If  '${Customer_Data_Dict['CustomerType']}' == 'Pro'
                    ...  DesignServicesPage.Select ProSubType And Enter The Company Name  ${Customer_Data_Dict['ProSubType']}  ${Customer_Data_Dict['CompanyName']}

    IF    '${Customer_Data_Dict['EmailOptIn']}' == 'True'
         DesignServicesPage.Select Marketing Email OptIn Checkbox
    END

    IF    '${Customer_Data_Dict['EmailOptIn']}' == 'False'
         DesignServicesPage.UnSelect Marketing Email OptIn Checkbox
    END
    #DesignServicesPage.Select Marketing Email OptIn Checkbox

    DesignServicesPage.Click Submit Button

Add A Contractor For The Customer Through Ecomm Design Services And Schedule Appointment
    [Arguments]     ${Cust_Data_Create_Dict}  ${Contractor_Data_Dict}
    Navigate To Design Services Schedule Appointment Page
    Add Or Update The Customer Details In The Design Appointment Page  ${Cust_Data_Create_Dict}
    Select Design Appointment InStore And Select Time
    Click Next To Navigate To Project Details
    Enter Contractor Details In The Project Details Page  ${Contractor_Data_Dict}
    Click Next To Confirm The Details
    Click On Confirm And Submit To Confirm The Appointment
    Sleep    45 seconds

Enter Contractor Details In The Project Details Page
    [Arguments]  ${Contractor_Data_Dict}
    #Close The Catalog Popup
    Enter Contractor Name  ${Contractor_Data_Dict['Name']}
    Enter Contractor Email  ${Contractor_Data_Dict['Email']}
    Enter Contractor Phone Number  ${Contractor_Data_Dict['PhoneNumber']}
