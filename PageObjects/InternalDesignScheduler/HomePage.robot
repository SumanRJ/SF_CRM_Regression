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
${Calendar_Button}                      xpath:(//button[@class='btn btn-default'])[2] | (//button[@class='btn btn-default'])[1]
${Date_For_Appointment}                 xpath:(//*[@class='btn btn-default btn-sm'])[24]
${Time_Slot}                            xpath://*[@id='time-select2'] | //*[@id='time-select']
${Appointment_Duration}                 xpath://*[@id='duration-select2'] | //*[@id='duration-select']
${Select_Designer}                      xpath://*[@id='designer-select2'] | //*[@id='designer-select']
${Next_Button}                          next-step-app
${First_Name_Field}                     xpath://*[@id='cust-first-name2'] | //*[@id='cust-first-name']
${Last_Name_Field}                      xpath://*[@id='cust-last-name2'] | //*[@id='cust-last-name']
${Phone_Number_Field}                   xpath://*[@id='phone-field2'] | //*[@id='phone-field']
${Customer_Type}                        xpath://*[@id='cust-type-select2'] | //*[@id='cust-type-select']
${Submit_Button}                        schedule-app-submit
${Email_Field}                          xpath://*[@id='email-field2'] | //*[@id='email-field']
${Select_Appointment_Type}              xpath://*[@id='type-select2'] | //*[@id='type-select']
${Address_Line1_Field}                  xpath:(//*[@name='addressLine1'])[2] | (//*[@name='addressLine1'])[1]
${City_Field}                           xpath:(//*[@name='city'])[2] | (//*[@name='city'])[1]
${State_Field}                          xpath:(//*[@name='state'])[2] | (//*[@name='state'])[1]
${Zipcode_Field}                        xpath:(//*[@name='zip'])[2] | (//*[@name='zip'])[1]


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

Select Appointment Type as
    [Arguments]     ${Appointment_Type}
    Select From List By Label    ${Select_Appointment_Type}     ${Appointment_Type}

Select Time Slot And Duration
    Click Element    ${Calendar_Button}
    Sleep    5s
    Click Button    ${Date_For_Appointment}
    Sleep    5s
    Select From List By Index    ${Time_Slot}               1
    Sleep    2s
    Select From List By Label    ${Appointment_Duration}    30 minutes
    Click Button    ${Next_Button}

Select A Designer
    Select From List By Label    ${Select_Designer}        Celeste Ousley
    Click Button    ${Next_Button}

Fill Out The Schedule Form For A New Homeowner
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field}         ${First_Name}
    Input Text      ${Last_Name_Field}          ${Last_Name}
    Input Text      ${Phone_Number_Field}       ${Phone_Number}
    Input Text      ${Email_Field}              ${Email_Id}
    Select From List By Value    ${Customer_Type}           string:Homeowner
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Fill Out The Schedule Form For A New Pro
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
    Input Text      ${First_Name_Field}         ${First_Name}
    Input Text      ${Last_Name_Field}          ${Last_Name}
    Input Text      ${Phone_Number_Field}       ${Phone_Number}
    Input Text      ${Email_Field}              ${Email_Id}
    Select From List By Value    ${Customer_Type}           string:Pro
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2


Fill Out The Schedule Form For A New Homeowner In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field}         ${First_Name}
    Input Text      ${Last_Name_Field}          ${Last_Name}
    Input Text      ${Phone_Number_Field}       ${Phone_Number}
    Input Text      ${Email_Field}              ${Email_Id}
    Select From List By Value    ${Customer_Type}           string:Homeowner
    Sleep    2
    Input Text    ${Address_Line1_Field}    ${Address_Line1}
    Input Text    ${City_Field}    ${City}
    Select From List By Value   ${State_Field}        CO
    Input Text    ${Zipcode_Field}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2

Fill Out The Schedule Form For A New Pro In Home Appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field}         ${First_Name}
    Input Text      ${Last_Name_Field}          ${Last_Name}
    Input Text      ${Phone_Number_Field}       ${Phone_Number}
    Input Text      ${Email_Field}              ${Email_Id}
    Select From List By Value    ${Customer_Type}           string:Pro
    Sleep    2
    Input Text    ${Address_Line1_Field}    ${Address_Line1}
    Input Text    ${City_Field}    ${City}
    Select From List By Value   ${State_Field}        CO
    Input Text    ${Zipcode_Field}    ${ZipCode}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Next_Button}
    Sleep    2
    Click Button    ${Submit_Button}
    Sleep    2