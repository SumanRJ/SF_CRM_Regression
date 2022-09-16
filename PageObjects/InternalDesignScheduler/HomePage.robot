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
${Calendar_Button}                      xpath:(//button[@class='btn btn-default'])[2]
${Date_For_Appointment}                 xpath:(//*[@class='btn btn-default btn-sm'])[22]
${Time_Slot}                            id:time-select2
${Appointment_Duration}                 duration-select2
${Select_Designer}                      designer-select2
${Next_Button}                          next-step-app
${First_Name_Field}                     cust-first-name2
${Last_Name_Field}                      cust-last-name2
${Phone_Number_Field}                   phone-field2
${Customer_Type}                        cust-type-select2
${Submit_Button}                        schedule-app-submit
${Email_Field}                          email-field2
${Appointment_Type}                     type-select2
${Address_Line1_Field}                  addressLine1
${City_Field}                           city
${State_Field}                          state
${Zipcode_Field}                        zip


*** Keywords ***

Choose a store from the dropdown
    Select From List By Value       ${Choose_A_Store}    number:117

Click on Schedule appointment button
    Click Button    ${Schedule_Appointment_Button}
    Sleep    2s

Click on Schedule By Date Internal DS
    Click Element    ${Schedule_By_Date}
    Sleep    2s

Click on Schedule By Designer Internal DS
    Click Element    ${Schedule_By_Designer}
    Sleep    2s

Select Appointment Type as In-Store
    Select From List By Label    ${Appointment_Type}    In-Store

Select Appointment Type as In-Home
    Select From List By Label    ${Appointment_Type}    In-Home

Select time slot and duration
    Click Element    ${Calendar_Button}
    Sleep    5s
    Click Button    ${Date_For_Appointment}
    Sleep    5s
    Click Element    time-select2
    Select From List By Index    ${Time_Slot}               1
    Sleep    2s
    Select From List By Index    ${Appointment_Duration}    1
    Click Button    ${Next_Button}

Select a designer
    Select From List By Label    ${Select_Designer}        Celeste Ousley
    Click Button    ${Next_Button}

Fill out the schedule form for a new homeowner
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

Fill out the schedule form for a new pro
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

Fill out the schedule form for a new homeowner In Home appointment
    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}     ${Address_Line1}    ${City}     ${ZipCode}
    Input Text      ${First_Name_Field}         ${First_Name}
    Input Text      ${Last_Name_Field}          ${Last_Name}
    Input Text      ${Phone_Number_Field}       ${Phone_Number}
    Input Text      ${Email_Field}              ${Email_Id}
    Select From List By Value    ${Customer_Type}           string:Homeowner
    Sleep    2
    Click Button    ${Next_Button}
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
