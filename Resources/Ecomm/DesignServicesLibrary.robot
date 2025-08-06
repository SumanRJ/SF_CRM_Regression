*** Settings ***
Documentation    All The Keywords Related To The Ecomm Design Services Are Located Here

Resource        ../../PageObjects/EcommPageObjects/DesignServicesPage.robot
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot
Resource        ../../PageObjects/EcommPageObjects/NewDesignServicesPage.robot



*** Variables ***

*** Keywords ***

Schedule InStore Appointment For A Guest User Through Ecomm Design Scheduler As
    [Documentation]    Creates Customer In Ecomm Through Design Services
    [Arguments]    ${Cust_Data_Create_Dict}     ${Appointment_Type}
    Navigate To Design Services Schedule Appointment Page
    Select The Store For Design Appointment
    Select Customer Type    ${Cust_Data_Create_Dict}
    Select Appointment Type As InStore
    Select Designer And Select Time
    Enter Customer Information And Submit The Design Appointment    ${Cust_Data_Create_Dict}
    Sleep    30 s

Register A Customer In Ecomm On The Design Scheduler As
    [Documentation]    Creates Customer In Ecomm Through Design Services
    [Arguments]    ${Customer_Type}
    Navigate To Design Services Schedule Appointment Page
    Enter The Customer Details In The Design Appointment Page
    Select Design Appointment InStore And Select Time
    Confirm And Submit The Design Appointment
    Sleep    60 s
    
Navigate To Design Services Schedule Appointment Page
    NewDesignServicesPage.Click On Design Services Header In The Ecomm Home Page
    NewDesignServicesPage.Click On Design Appointment
    NewDesignServicesPage.Go To The Schedule Design Appointment Page
    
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
    NewDesignServicesPage.Click To Enter Zipcode City Or State
    NewDesignServicesPage.Enter The Zipcode Of the Store For Design Appointment
    NewDesignServicesPage.Click The Search Button
    NewDesignServicesPage.Select The Store From The Search Results
    NewDesignServicesPage.Click On Appointment Type Button
    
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
    Sleep    45s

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

Select Customer Type
    [Arguments]     ${Cust_Data_Create_Dict}
    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Homeowner'
                    ...  NewDesignServicesPage.Select Customer Type As Homeowner

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Pro'
                    ...  NewDesignServicesPage.Select Customer Type As Pro

    Run Keyword If  '${Cust_Data_Create_Dict['CustomerType']}' == 'Pro'
                    ...  NewDesignServicesPage.Select ProSubType And Enter The Company Name  ${Cust_Data_Create_Dict['ProSubType']}  ${Cust_Data_Create_Dict['CompanyName']}
    Capture Page Screenshot     ProDetails.png

Add Contractor Information
    [Arguments]     ${Contractor_Data_Dict}
    Add Contractor Details      ${Contractor_Data_Dict}
    Click On Save Button

Select Appointment Type As InStore
       NewDesignServicesPage.Click On Scheduling Button

Select Designer And Select Time
    Select Designer
#    Select Available Date From Calendar
    Sleep    5 seconds
    Select Available Time From Calendar
    Click On Your Confirmation Button

Enter Customer Information And Submit The Design Appointment
    [Arguments]     ${Cust_Data_Create_Dict}
    NewDesignServicesPage.Enter Customer FirstName   ${Cust_Data_Create_Dict['FirstName']}
    NewDesignServicesPage.Enter Customer LastName    ${Cust_Data_Create_Dict['LastName']}
    NewDesignServicesPage.Enter Customer Email      ${Cust_Data_Create_Dict['Email']}
    Sleep    5 seconds
    NewDesignServicesPage.Enter Customer PhoneNumber    ${Cust_Data_Create_Dict['PhoneNumber']}
    NewDesignServicesPage.Select Contact Time
    IF    '${Cust_Data_Create_Dict['EmailOptIn']}' == 'True'
        NewDesignServicesPage.Select Marketing Email OptIn Checkbox
    ELSE
        NewDesignServicesPage.UnSelect Marketing Email OptIn Checkbox
    END
    NewDesignServicesPage.Click Submit Button