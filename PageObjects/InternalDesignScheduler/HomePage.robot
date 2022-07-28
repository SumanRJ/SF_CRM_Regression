*** Settings ***
Documentation       Homepage after the user has logged in
Library             SeleniumLibrary
Library             String

*** Variables ***
${Schedule_Avaialbilty}                 css:div[id='Schedule Availability']
${Schedule_Appointment}                 css:div[id='Schedule Appointment']
${Choose_A_Store}                       id:storeSelect
${Schedule_Appointment_Button}          xpath://button[@class='btn btn-primary ng-scope']
${Schedule_By_Date}                     date-tab
@{Calendar_Button}                      xpath:(//button[@class='btn btn-default'])[1]
${Data_For_Appointment_may31}           xpath:(//td[@class='uib-day text-center ng-scope']//button)[39]
${Time_Slot}                            id:time-select
${Appointment_Duration}                 duration-select
${Designer}                             designer-select
${Next_Button}                          next-step-app
${First_Name_Field}                     cust-first-name
${Last_Name_Field}                      cust-last-name
${Phone_Number_Field}                   phone-field
${Customer_Type}                        cust-type-select
${Submit_Button}                        schedule-app-submit
${Email_Field}                          email-field

*** Keywords ***

Choose a store from the dropdown
    Select From List By Value       ${Choose_A_Store}    number:117

Click on Schedule appointment button
    Click Button    ${Schedule_Appointment_Button}
    Sleep    2s

Click on Shedule by date
    Click Element    ${Schedule_By_Date}
    Sleep    2s
    Click Element    ${Calendar_Button}
    Sleep    2s
    Click Button    ${Data_For_Appointment_may31}
    Sleep    2s

Select time slot and duration
    Click Element    time-select
    Select From List By Index    ${Time_Slot}               1
    Sleep    2s
    Select From List By Index    ${Appointment_Duration}    1

Select a designer
    Select From List By Label    ${Designer}        Celeste Ousley
    Click Button    ${Next_Button}

Fill out the schedule form for an existing homeowner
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

Fill out the schedule form for an existing pro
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

