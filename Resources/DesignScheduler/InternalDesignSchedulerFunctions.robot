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
    Click On Internal Designer Schedular Login Link
    Wait Until The Login Form Is Displayed
    Enter The Login Username     ${Username}
    Enter The Login Password     ${Password}
    Click On The Login Button
    Wait Until The Login Form Is Gone

Register a new Customer as Homeowner
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Select Time Slot And Duration
    Select A Designer
    Fill Out The Schedule Form For A New Homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register a new Customer as Pro
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Select Time Slot And Duration
    Select A Designer
    Fill Out The Schedule Form For A New Pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Register a new Customer as Homeowner with In-Store appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Sleep    10s
    Select Appointment Type as In-Store
    Sleep    5s
    Select Time Slot And Duration
    Select A Designer
    Fill Out The Schedule Form For A New Homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register a new Customer as Homeowner with In-Home appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Address_Line1}     ${City}      ${ZipCode}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Sleep    10s
    Select Appointment Type as In-Home
    Sleep    5s
    Select Time Slot And Duration
    Select A Designer
    Fill Out The Schedule Form For A New Homeowner In Home appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}

Register a new Customer as Homeowner with Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Select Appointment Type as      ${Appointment_Type}
    Select A Designer
    Select Time Slot And Duration
    Fill Out The Schedule Form For A New Homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Register A New Customer As Homeowner InHome Appointment With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Select Appointment Type as      ${Appointment_Type}
    Select A Designer
    Select Time Slot And Duration
    Fill Out The Schedule Form For A New Homeowner In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}

Register A New Customer As Pro InHome Appointment With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Select Appointment Type as      ${Appointment_Type}
    Select A Designer
    Select Time Slot And Duration
    Fill Out The Schedule Form For A New Pro In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}

Register a new Customer as Pro with Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Select Appointment Type as      ${Appointment_Type}
    Select A Designer
    Select Time Slot And Duration
    Fill Out The Schedule Form For A New Pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}
