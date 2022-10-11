*** Settings ***
Documentation       Homepage after the user has logged in
Library             SeleniumLibrary
Library             String

*** Variables ***
${Schedule_Availabilty}                 css:div[id='Schedule Availability']
${Schedule_Appointment}                 css:div[id='Schedule Appointment']
${Choose_A_Store}                       id:storeSelect
${Schedule_Appointment_Button}          xpath://button[@class='btn btn-primary ng-scope']
${Schedule_By_Date}                     date-tab
${Schedule_By_Designer}                 design-tab
${Calendar_Button_ByDate}               xpath:(//button[@class='btn btn-default'])[1]
${Calendar_Button_ByDesigner}           xpath:(//button[@class='btn btn-default'])[2]
${Date_For_Appointment_ByDate}          xpath:(//*[@class='btn btn-default btn-sm'])[28]
${Date_For_Appointment_ByDesigner}      xpath:(//*[@class='btn btn-default btn-sm'])[30]
${Date_For_Appointment}                 xpath:(//*[@class='btn btn-sm btn-info uib-datepicker-current ng-binding'])[1]
${Time_Slot_ByDate}                     xpath://*[@id='time-select']
${Time_Slot_ByDesigner}                 xpath://*[@id='time-select2']
${Appointment_Duration_ByDate}          xpath://*[@id='duration-select']
${Appointment_Duration_ByDesigner}      xpath://*[@id='duration-select2']
${Select_Designer_ByDate}               xpath://*[@id='designer-select']
${Select_Designer_ByDesigner}           xpath://*[@id='designer-select2']
${Next_Button}                          next-step-app
${First_Name_Field_ByDate}              xpath://*[@id='cust-first-name']
${First_Name_Field_ByDesigner}          xpath://*[@id='cust-first-name2']
${Last_Name_Field_ByDate}               xpath://*[@id='cust-last-name']
${Last_Name_Field_ByDesigner}           xpath://*[@id='cust-last-name2']
${Phone_Number_Field_ByDate}            xpath://*[@id='phone-field']
${Phone_Number_Field_ByDesigner}        xpath://*[@id='phone-field2']
${Customer_Type_ByDate}                 xpath://*[@id='cust-type-select']
${Customer_Type_ByDesigner}             xpath://*[@id='cust-type-select2']
${Submit_Button}                        schedule-app-submit
${Email_Field_ByDate}                   xpath://*[@id='email-field']
${Email_Field_ByDesigner}               xpath://*[@id='email-field2']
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


*** Keywords ***

Choose A Store From The Dropdown
    Select From List By Value       ${Choose_A_Store}    number:117

Click On Schedule Appointment Button
    Click Button    ${Schedule_Appointment_Button}
    Sleep    2s

Click On Schedule By Date Internal DS
    Click Element    ${Schedule_By_Date}
    Sleep    2s

Click on Schedule By Designer Internal DS
    Click Element    ${Schedule_By_Designer}
    Sleep    2s

Schedule By Date - Select Appointment Type as
    [Arguments]     ${Appointment_Type}
    Click Element    ${Select_Appointment_Type_ByDate}
    Sleep    2s
    Select From List By Label    ${Select_Appointment_Type_ByDate}      ${Appointment_Type}

Schedule By Designer - Select Appointment Type as
    [Arguments]     ${Appointment_Type}
    Click Element    ${Select_Appointment_Type_ByDesigner}
    Sleep    2s
    Select From List By Label    ${Select_Appointment_Type_ByDesigner}      ${Appointment_Type}

Schedule By Date - Select Time Slot And Duration
    Click Element    ${Calendar_Button_ByDate}
    Sleep    5s
    Click Button    ${Date_For_Appointment_ByDate}
    Sleep    5s
    Select From List By Index    ${Time_Slot_ByDate}               1
    Sleep    2s
    Select From List By Label    ${Appointment_Duration_ByDate}    30 minutes
    Click Button    ${Next_Button}

Schedule By Designer - Select Time Slot And Duration
    Click Element    ${Calendar_Button_ByDesigner}
    Sleep    5s
    Click Button    ${Date_For_Appointment_ByDesigner}
    Sleep    5s
    Select From List By Index    ${Time_Slot_ByDesigner}               1
    Sleep    2s
    Select From List By Label    ${Appointment_Duration_ByDesigner}    30 minutes
    Click Button    ${Next_Button}

Schedule By Date - Select A Designer
    Select From List By Label    ${Select_Designer_ByDate}        Celeste Ousley
    Click Button    ${Next_Button}

Schedule By Designer - Select A Designer
    Select From List By Label    ${Select_Designer_ByDesigner}        Celeste Ousley
    Click Button    ${Next_Button}

Schedule By Date - Fill Out The Schedule Form For A New Homeowner
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field_ByDate}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDate}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDate}       ${Phone_Number}
    Input Text      ${Email_Field_ByDate}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDate}           string:Homeowner
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Schedule By Designer - Fill Out The Schedule Form For A New Homeowner
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field_ByDesigner}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDesigner}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDesigner}       ${Phone_Number}
    Input Text      ${Email_Field_ByDesigner}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDesigner}           string:Homeowner
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Schedule By Date - Fill Out The Schedule Form For A New Pro
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field_ByDate}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDate}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDate}       ${Phone_Number}
    Input Text      ${Email_Field_ByDate}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDate}           string:Pro
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Schedule By Designer - Fill Out The Schedule Form For A New Pro
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field_ByDesigner}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDesigner}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDesigner}       ${Phone_Number}
    Input Text      ${Email_Field_ByDesigner}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDesigner}           string:Pro
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2


Schedule By Date - Fill Out The Schedule Form For A New Homeowner In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field_ByDate}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDate}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDate}       ${Phone_Number}
    Input Text      ${Email_Field_ByDate}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDate}           string:Homeowner
    Sleep    2
    Input Text    ${Address_Line1_Field_ByDate}    ${Address_Line1}
    Input Text    ${City_Field_ByDate}    ${City}
    Select From List By Value   ${State_Field_ByDate}        CO
    Input Text    ${Zipcode_Field_ByDate}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Schedule By Designer - Fill Out The Schedule Form For A New Homeowner In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field_ByDesigner}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDesigner}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDesigner}       ${Phone_Number}
    Input Text      ${Email_Field_ByDesigner}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDesigner}           string:Homeowner
    Sleep    2
    Input Text    ${Address_Line1_Field_ByDesigner}    ${Address_Line1}
    Input Text    ${City_Field_ByDesigner}    ${City}
    Select From List By Value   ${State_Field_ByDesigner}        CO
    Input Text    ${Zipcode_Field_ByDesigner}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Schedule By Date - Fill Out The Schedule Form For A New Pro In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field_ByDate}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDate}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDate}       ${Phone_Number}
    Input Text      ${Email_Field_ByDate}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDate}           string:Pro
    Sleep    2
    Input Text    ${Address_Line1_Field_ByDate}    ${Address_Line1}
    Input Text    ${City_Field_ByDate}    ${City}
    Select From List By Value   ${State_Field_ByDate}        CO
    Input Text    ${Zipcode_Field_ByDate}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Schedule By Designer - Fill Out The Schedule Form For A New Pro In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field_ByDesigner}         ${First_Name}
    Input Text      ${Last_Name_Field_ByDesigner}          ${Last_Name}
    Input Text      ${Phone_Number_Field_ByDesigner}       ${Phone_Number}
    Input Text      ${Email_Field_ByDesigner}              ${Email_Id}
    Select From List By Value    ${Customer_Type_ByDesigner}           string:Pro
    Sleep    2
    Input Text    ${Address_Line1_Field_ByDesigner}    ${Address_Line1}
    Input Text    ${City_Field_ByDesigner}    ${City}
    Select From List By Value   ${State_Field_ByDesigner}        CO
    Input Text    ${Zipcode_Field_ByDesigner}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Click on Search field
    Click Element    ${Search_Field}
    Sleep    2s

Enter Homepage Customer Email
    [Arguments]  ${Cust_Email_Id_InternalDS}
    Input Text  ${Search_Field}     ${Cust_Email_Id_InternalDS}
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