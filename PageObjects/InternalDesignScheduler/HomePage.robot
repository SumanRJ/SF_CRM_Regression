*** Settings ***
Documentation       Homepage after the user has logged in
Library             SeleniumLibrary
Library             String
Library             DateTime
Library    RequestsLibrary

*** Variables ***
${Schedule_Availabilty}                 css:div[id='Schedule Availability']
${Schedule_Appointment}                 css:div[id='Schedule Appointment']
${Choose_A_Store}                       id:storeSelect
${IDS_Schedule_Appointment_Button}          xpath://button[@class='btn btn-primary ng-scope']
${Schedule_By_Date}                     date-tab
${Schedule_By_Designer}                 design-tab
${Calendar_Button_ByDate}               xpath:(//button[@class='btn btn-default'])[1]
${Calendar_Button_ByDesigner}           xpath:(//button[@class='btn btn-default'])[2]
${Date_For_Appointment_ByDate}          xpath:(//*[@class='btn btn-default btn-sm'])[26]
${Date_For_Appointment_ByDesigner}      xpath:(//*[@class='btn btn-default btn-sm'])[26]
${Time_Slot_ByDate}                     xpath://*[@id='time-select']
${Time_Slot_ByDesigner}                 xpath://*[@id='time-select2']
${Appointment_Duration_ByDate}          xpath://*[@id='duration-select']
${Appointment_Duration_ByDesigner}      xpath://*[@id='duration-select2']
${Select_Designer_ByDate}               xpath://*[@id='designer-select']
${Select_Designer_ByDesigner}           xpath://*[@id='designer-select2']
${Next_Button}                          next-step-app
${First_Name_Field_ByDate}              xpath://*[@id='cust-first-name']
${First_Name_Field_ByDesigner}          xpath://*[@id='cust-first-name']
${Last_Name_Field_ByDate}               xpath://*[@id='cust-last-name']
${Last_Name_Field_ByDesigner}           xpath://*[@id='cust-last-name']
${Phone_Number_Field_ByDate}            xpath://*[@id='phone-field']
${Phone_Number_Field_ByDesigner}        xpath://*[@id='phone-field']
${Customer_Type_ByDate}                 xpath://*[@id='cust-type-select']
${Customer_Type_ByDesigner}             xpath://*[@id='cust-type-select']
${Submit_Button}                        schedule-app-submit
${Email_Field_ByDate}                   xpath://*[@id='email-field']
${Email_Field_ByDesigner}               xpath://*[@id='email-field']
${Select_Appointment_Type_ByDate}       xpath://*[@id='type-select']
${Select_Appointment_Type_ByDesigner}   xpath://*[@id='type-select2']
${Address_Line1_Field_ByDate}           xpath:(//*[@name='addressLine1'])[1]
${Address_Line1_Field_ByDesigner}       xpath:(//*[@name='addressLine1'])[2]
${City_Field_ByDate}                    xpath:(//*[@name='city'])[1]
${City_Field_ByDesigner}                xpath:(//*[@name='city'])[2]
${State_Field_ByDate}                   xpath:(//*[@name='state'])[1]
${State_Field_ByDesigner}               xpath:(//*[@name='state'])[2]
${Zipcode_Field_ByDate}                 xpath:(//*[@name='zip'])[1]
${Zipcode_Field_ByDesigner}             xpath:(//*[@name='zip'])[2]
${Search_Field}                         xpath://input[@id='searchBoxInputText']
${Details_Button}                       xpath://button[contains(text(),'Details')]
${Cancel_Button}                        xpath://button[@id='cancel-app']
${Confirm_Button}                       xpath://button[@id="confirm-remove-app"]
${Extend_Button}                        xpath://button[@id='reschedule-app']
${Update_Calendar_Button}               xpath://button[@class='btn btn-default']
${UpdateDate_For_Appointment_ByDate}    xpath:(//*[@class='btn btn-default btn-sm'])[32]
${UpdateTime_Slot}                      xpath://*[@id='rs-time-select']
${Update_Duration}                      xpath://*[@id='rs-duration-select']
${Update_Submit_Button}                 xpath://*[@id='rs-submit-btn' or @id='edit-submit-btn' or @id='schedule-app-submit']
${Update_Designer}                      xpath://*[@id='rs-designer-select']
${Followup_Appointment}                 xpath://*[@id='followup-apt']
${Pro_Walkover_Tab}                     xpath://*[@id='pro-walkover-tab']
${Pro_Walkover_Tab_SelectDesignerDropdown}      xpath://*[@id='designer-select-pw']
${Pro_Walkover_SelectDesigner}           xpath://*[@id='designer-select2']
${ProSubtype_Field}                     xpath=//*[@id='prosubtype-field']
${CompanyName_Field}                    xpath=//*[@id='company-name-field']
${Customer_Number_SearchResults}        xpath=//*[@ng-repeat='customer in customerSearchResults']/td[5]
${Customer_Email_SearchResults}        xpath=//*[@ng-repeat='customer in customerSearchResults']/td[4]
${Customer_PhoneNumber_SearchResults}        xpath=//*[@ng-repeat='customer in customerSearchResults']/td[3]
${Customer_Name_SearchResults}        xpath=//*[@ng-repeat='customer in customerSearchResults']/td[2]

*** Keywords ***

Choose A Store From The Dropdown
    Select From List By Value       ${Choose_A_Store}    number:117

Click On Schedule Appointment Button
    Click Button    ${IDS_Schedule_Appointment_Button}
    Sleep    2s

Click on Create New Customer Link
    Click Link    //*[@id='create-new-customer-date']
    Sleep    2s

Click On Schedule By Date Internal DS
    Click Element    ${Schedule_By_Date}
    Sleep    2s

Click on Schedule By Designer Internal DS
    Click Element    ${Schedule_By_Designer}
    Sleep    2s

Click on Pro Walkover Tab
    Click Element    ${Pro_Walkover_Tab}

Select Designer in Pro Walkover
    Click Element    ${Pro_Walkover_Tab_SelectDesignerDropdown}
    Select From List By Label    ${Pro_Walkover_Tab_SelectDesignerDropdown}        Celeste Ousley old
    Capture Page Screenshot


Schedule By Date - Select Appointment Type as
    [Arguments]     ${Appointment_Type}
    Click Element    ${Select_Appointment_Type_ByDate}
    Sleep    5s
    Select From List By Label    ${Select_Appointment_Type_ByDate}      ${Appointment_Type}

Schedule By Designer - Select Appointment Type as
    [Arguments]     ${Appointment_Type}
    Click Element    ${Select_Appointment_Type_ByDesigner}
    Sleep    2s
    Select From List By Label    ${Select_Appointment_Type_ByDesigner}      ${Appointment_Type}

Schedule By Date - Select Time Slot And Duration
    Click Element    ${Calendar_Button_ByDate}
    Sleep    5s
    TRY
       Click Button    ${Date_For_Appointment_ByDate}
       Sleep    5s
       Select From List By Index    ${Time_Slot_ByDate}               1
    EXCEPT
       Click Element    //*[@id="date"]/form[1]/div[2]/div[1]/p/div/ul/li[2]/span/button[1]
       Sleep    5s
       Select From List By Index    ${Time_Slot_ByDate}               1
    END
    Sleep    2s
    Select From List By Label    ${Appointment_Duration_ByDate}    30 minutes


Schedule By Designer - Select Time Slot And Duration
    Click Element    ${Calendar_Button_ByDesigner}
    Sleep    5s
    TRY
       Click Button    ${Date_For_Appointment_ByDesigner}
       Sleep    5s
       Select From List By Index    ${Time_Slot_ByDesigner}               1
    EXCEPT
       Click Element  (//span[contains(text(),'01')])[2]
       Sleep    5s
       Select From List By Index    ${Time_Slot_ByDesigner}               1
    END

    Sleep    2s
    Select From List By Label    ${Appointment_Duration_ByDesigner}    30 minutes
#    Click Button    ${Next_Button}
#    Sleep   2s
#    Click Button    ${Next_Button}
#    Sleep    2
#    Click Button    ${Submit_Button}
#    Sleep    2

Schedule By Date - Select A Designer
    TRY
        Select From List By Label    ${Select_Designer_ByDate}        Celeste Ousley
    EXCEPT
        Select From List By Label    ${Select_Designer_ByDate}        Any
    END
    Click Button    ${Next_Button}

Submit Appointment
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Schedule By Designer - Select A Designer
    Select From List By Label    ${Select_Designer_ByDesigner}        Celeste Ousley
    Click Button    ${Next_Button}

Schedule By Date - Fill Out The Schedule Form For A New Homeowner
    [Arguments]     ${Cust_Data_Create_Dict}
    Input Text      ${First_Name_Field_ByDate}         ${Cust_Data_Create_Dict['FirstName']}
    Input Text      ${Last_Name_Field_ByDate}          ${Cust_Data_Create_Dict['LastName']}
    Input Text      ${Phone_Number_Field_ByDate}       ${Cust_Data_Create_Dict['PhoneNumber']}
    Input Text      ${Email_Field_ByDate}              ${Cust_Data_Create_Dict['Email']}
    Select From List By Value    ${Customer_Type_ByDate}           string:Homeowner
    IF    '${Cust_Data_Create_Dict['EmailOptIn']}' == 'False'
         Click Element    //*[@id="check-keepme-updated"]
    END
    Sleep    2

    Click Button    ${Next_Button}

Schedule By Designer - Fill Out The Schedule Form For A New Pro
    [Arguments]     ${Cust_Data_Create_Dict}
    Input Text      ${First_Name_Field_ByDate}         ${Cust_Data_Create_Dict['FirstName']}
    Input Text      ${Last_Name_Field_ByDate}          ${Cust_Data_Create_Dict['LastName']}
    Input Text      ${Phone_Number_Field_ByDate}       ${Cust_Data_Create_Dict['PhoneNumber']}
    Input Text      ${Email_Field_ByDate}              ${Cust_Data_Create_Dict['Email']}
    Select From List By Value    ${Customer_Type_ByDate}           string:Pro
    Sleep    2
    Select From List By Value      ${ProSubtype_Field}         string:${Cust_Data_Create_Dict['ProSubType']}
    Sleep    2
    Input Text      ${CompanyName_Field}        ${Cust_Data_Create_Dict['CompanyName']}
    Sleep    2
    IF    '${Cust_Data_Create_Dict['EmailOptIn']}' == 'False'
         Click Element    //*[@id="check-keepme-updated"]
    END
    Click Button    ${Next_Button}
    Sleep    2



Schedule By Date - Fill Out The Schedule Form For A New Homeowner In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field_ByDate}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDate}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDate}       ${Phone_Number}
    Input Text      ${Email_Field_ByDate}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDate}           string:Homeowner
    Sleep    2
    Click Button    ${Next_Button}

Enter Address Details And Submit
    [Arguments]     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text    ${Address_Line1_Field_ByDate}    ${Address_Line1}
    Input Text    ${City_Field_ByDate}    ${City}
    Select From List By Value   ${State_Field_ByDate}        CO
    Input Text    ${Zipcode_Field_ByDate}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Click Button    ${Submit_Button}

Enter Address Details And Submit - By Designer
    [Arguments]     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text    ${Address_Line1_Field_ByDesigner}    ${Address_Line1}
    Input Text    ${City_Field_ByDesigner}    ${City}
    Select From List By Value   ${State_Field_ByDesigner}        CO
    Input Text    ${Zipcode_Field_ByDesigner}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Click Button    ${Submit_Button}

Schedule By Designer - Fill Out The Schedule Form For A New Homeowner In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field_ByDesigner}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDesigner}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDesigner}       ${Phone_Number}
    Input Text      ${Email_Field_ByDesigner}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDesigner}           string:Homeowner
    Sleep    2
#    Input Text    ${Address_Line1_Field_ByDesigner}    ${Address_Line1}
#    Input Text    ${City_Field_ByDesigner}    ${City}
#    Select From List By Value   ${State_Field_ByDesigner}        CO
#    Input Text    ${Zipcode_Field_ByDesigner}    ${ZipCode}
#    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
#    Click Button    ${Next_Button}
#    Sleep    2
#    Click Button    ${Submit_Button}
#    Sleep    2

Schedule By Date - Fill Out The Schedule Form For A New Pro In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field_ByDate}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDate}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDate}       ${Phone_Number}
    Input Text      ${Email_Field_ByDate}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDate}           string:Pro
    Sleep    2
    Click Button    ${Next_Button}


Schedule By Designer - Fill Out The Schedule Form For A New Pro In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}      ${CompanyName}
    Input Text      ${First_Name_Field_ByDesigner}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDesigner}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDesigner}       ${Phone_Number}
    Input Text      ${Email_Field_ByDesigner}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDesigner}           string:Pro
#    Sleep    2
#    Input Text    ${Address_Line1_Field_ByDesigner}    ${Address_Line1}
#    Input Text    ${City_Field_ByDesigner}    ${City}
#    Select From List By Value   ${State_Field_ByDesigner}        CO
#    Input Text    ${Zipcode_Field_ByDesigner}    ${ZipCode}
    Select From List By Value      ${ProSubtype_Field}         string:Property Manager
    Sleep    2
    Input Text      ${CompanyName_Field}        ${CompanyName}
    Sleep    2
    Click Button    ${Next_Button}
#    Sleep    2
#    Click Button    ${Next_Button}
#    Sleep    2
#    Click Button    ${Submit_Button}
#    Sleep    2

 Enter Homepage Customer Email
    [Arguments]  ${Cust_Email_Id_InternalDS}
    Input Text  ${Search_Field}     ${Cust_Email_Id_InternalDS}
    Sleep    2s

 Click on Search field
    Click Element    ${Search_Field}
    Sleep    2s

 Submit Search Button
    Press Keys  ${Search_Field}  RETURN
    Sleep    2s

Click Details Button
    Click Button    ${Details_Button}
    Sleep    2

Click Cancel Button
    Click Button    ${Cancel_Button}
    Sleep    2

Click Confirm Button
    Click Button    ${Confirm_Button}
    Sleep    2

Click Next Button
    Click Button    ${Next_Button}

Click Extend Reschedule Button
    Click Button    ${Extend_Button}

Click Followup Appointment Button
    Click Button    ${Followup_Appointment}

Update Appointment Type
    [Arguments]     ${Appointment_Type}
    Select From List By Label       ${Select_Appointment_Type_ByDate}       ${Appointment_Type}

Update Date Time Slot And Duration
    Click Element       ${Update_Calendar_Button}
    Sleep    5s
    Click Button        ${UpdateDate_For_Appointment_ByDate}
    Sleep    5s
    Select From List By Index       ${UpdateTime_Slot}      1
    Sleep    2s
    Select From List By Label       ${Update_Duration}    30 minutes
    Sleep    2s
    Select From List By Label       ${Update_Designer}      Celeste Ousley

Click Submit Button
    Click Button    ${Update_Submit_Button}

Internal DS - Enter Customer FirstName
    [Arguments]     ${First_Name}
    Input Text    ${First_Name_Field_ByDate}         ${First_Name}

Internal DS - Enter Customer LastName
    [Arguments]     ${Last_Name}
    Input Text      ${Last_Name_Field_ByDate}          ${Last_Name}

Internal DS - Enter Phone Number
    [Arguments]     ${Phone_Number}
    Input Text      ${Phone_Number_Field_ByDate}       ${Phone_Number}

Internal DS - Enter Email Field
    [Arguments]     ${Email_Id}
    Input Text      ${Email_Field_ByDate}              ${Email_Id}

Click On Search Box
    Click Element    //*[@id='search-box-date']

Enter Customer Number Into Search Box
    [Arguments]     ${Customer_Number}
    Input Text    //*[@id='search-box-date']    ${Customer_Number}

Click On Search Button
    Click Element    //button[@type='submit']
    Sleep    5 Seconds
    Capture Page Screenshot     searchresults.png

Check For Customer Number In Results
    [Arguments]     ${Customer_Number}
    ${Customer_Number_DSApp} =  Get Text   ${Customer_Number_SearchResults}
    Log    ${Customer_Number_DSApp}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_Number_DSApp} == ${Customer_Number}  msg=The Customer Number Should Be ${Customer_Number} But The Value From CRM Is ${Customer_Number_DSApp}

Check For Customer Email In Results
    [Arguments]     ${Customer_Email}
    ${Customer_Email_DSApp} =  Get Text   ${Customer_Email_SearchResults}
    Log    ${Customer_Email_DSApp}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_Email_DSApp} == ${Customer_Email}  msg=The Customer Number Should Be ${Customer_Email} But The Value From CRM Is ${Customer_Email_DSApp}

Check For Customer PhoneNumber In Results
    [Arguments]     ${Customer_PhoneNumber}
    ${Customer_PhoneNumber_DSApp} =  Get Text   ${Customer_PhoneNumber_SearchResults}
    Log    ${Customer_PhoneNumber_DSApp}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_PhoneNumber_DSApp} == ${Customer_PhoneNumber}  msg=The Customer Number Should Be ${Customer_PhoneNumber} But The Value From CRM Is ${Customer_PhoneNumber_DSApp}

Check For Customer Name In Results
    [Arguments]     ${Customer_Name}
    ${Customer_Name_DSApp} =  Get Text   ${Customer_Name_SearchResults}
    Log    ${Customer_Name_DSApp}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_Name_DSApp} == ${Customer_Name}  msg=The Customer Number Should Be ${Customer_Name} But The Value From CRM Is ${Customer_Name_DSApp}

Enter Contractor Details
    [Arguments]         ${Contractor_FirstName}    ${Contractor_LastName}     ${Contractor_Email}     ${Contractor_PhoneNumber}     ${Contractor_CompanyName}
    Input Text    //*[@id='myTabContent']/div[1]/form[2]/contractor-info/div[1]/div/input[@placeholder='Contractor Name']       ${Contractor_CompanyName}
    Input Text    //*[@id='myTabContent']/div[1]/form[2]/contractor-info/div[2]/div/input[@placeholder='Contractor Phone']      ${Contractor_PhoneNumber}
    Input Text    //*[@id='myTabContent']/div[1]/form[2]/contractor-info/div[3]/div/input[@placeholder='Contractor Email']    ${Contractor_Email}

Schedule By Designer - Fill Out The Schedule Form For A New Homeowner
    [Arguments]     ${Cust_Data_Create_Dict}
    Input Text      ${First_Name_Field_ByDate}         ${Cust_Data_Create_Dict['FirstName']}
    Input Text      ${Last_Name_Field_ByDate}          ${Cust_Data_Create_Dict['LastName']}
    Input Text      ${Phone_Number_Field_ByDate}       ${Cust_Data_Create_Dict['PhoneNumber']}
    Input Text      ${Email_Field_ByDate}              ${Cust_Data_Create_Dict['Email']}
    Select From List By Value    ${Customer_Type_ByDesigner}           string:Homeowner
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
#    Click Button    ${Submit_Button}
#    Sleep    2

Schedule By Date - Fill Out The Schedule Form For A New Pro
    [Arguments]     ${Cust_Data_Create_Dict}
    Input Text      ${First_Name_Field_ByDate}         ${Cust_Data_Create_Dict['FirstName']}
    Input Text      ${Last_Name_Field_ByDate}          ${Cust_Data_Create_Dict['LastName']}
    Input Text      ${Phone_Number_Field_ByDate}       ${Cust_Data_Create_Dict['PhoneNumber']}
    Input Text      ${Email_Field_ByDate}              ${Cust_Data_Create_Dict['Email']}
    Select From List By Value    ${Customer_Type_ByDate}           string:Pro
    Sleep    2
    Select From List By Value      ${ProSubtype_Field}         string:Property Manager
    Sleep    2
    Input Text      ${CompanyName_Field}        ${Cust_Data_Create_Dict['CompanyName']}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2

Submit InStore Appointment
    Click Button    ${Next_Button}
    Sleep    2
    TRY
        Click Button    ${Submit_Button}
        Sleep    2
    EXCEPT
        Click Button    ${Next_Button}
        Sleep    2
        Click Button    ${Submit_Button}
        Sleep    2
    END
