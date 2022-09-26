*** Settings ***
Documentation       All the common funtions for the internal design scheduler app are located here
Library             SeleniumLibrary
Resource            ../../PageObjects/InternalDesignScheduler/HomePage.robot
Resource            ../../PageObjects/InternalDesignScheduler/LoginPage.robot
Resource            ../../PageObjects/EcommPageObjects/DesignServicesPage.robot
Resource            ../Ecomm/DesignServicesLibrary.robot
#Resource            ../../Resources/Ecomm/DesignServicesLibrary.robot


*** Variables ***

*** Keywords ***

Open the Design Scheduler App
    OPEN BROWSER    ${Internal_Design_Scheduler_URL}    ${Browser}  alias=My_Chrome    options=add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_experimental_option('excludeSwitches', ['enable-logging'])
    MAXIMIZE BROWSER WINDOW

Close The Internal Design Scheduler APP
    Close All Browsers

Login To Internal Design Scheduler
    [Arguments]     ${Username}     ${Password}
    Click on Internal Designer Schedular login link
    Wait until the login form is displayed
    Enter the Login Username     ${Username}
    Enter the Login Password     ${Password}
    Click on the login button
    Wait Until the login form is gone

Register a new Customer as Homeowner
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Date Internal DS
    Select time slot and duration
    Select a designer
    Fill out the schedule form for a new homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register a new Customer as Pro
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Date Internal DS
    Select time slot and duration
    Select a designer
    Fill out the schedule form for a new pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Register a new Customer as Homeowner with In-Store appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Date Internal DS
    Sleep    10s
    Select Appointment Type as In-Store
    Sleep    5s
    Select time slot and duration
    Select a designer
    Fill out the schedule form for a new homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register a new Customer as Homeowner with In-Home appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Address_Line1}     ${City}      ${ZipCode}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Date Internal DS
    Sleep    10s
    Select Appointment Type as In-Home
    Sleep    5s
    Select time slot and duration
    Select a designer
    Fill out the schedule form for a new homeowner In Home appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}

 Register a new Customer as Homeowner with Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Designer Internal DS
    Select a designer
    Select time slot and duration
    Fill out the schedule form for a new homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register a new Customer as Pro with Schedule By Designer
     [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Designer Internal DS
    Select a designer
    Select time slot and duration
    Fill out the schedule form for a new pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Register a new Customer as Homeowner with In-Store appointment with Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Designer Internal DS
    Select Appointment Type as In-Store
    Select a designer
    Select time slot and duration
    Fill out the schedule form for a new homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Register a new Customer as Pro with In-Store appointment with Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Schedule By Designer Internal DS
    Select Appointment Type as In-Store
    Select a designer
    Select time slot and duration
    Fill out the schedule form for a new pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}
