*** Settings ***
Documentation       All the common funtions for the internal design scheduler app are located here
Library             SeleniumLibrary
Resource            ../../PageObjects/InternalDesignScheduler/HomePage.robot
Resource            ../../PageObjects/InternalDesignScheduler/LoginPage.robot
#Resource            ../../PageObjects/EcommPageObjects/DesignServicesPage.robot
#Resource            ../Ecomm/DesignServicesLibrary.robot
#Resource            ../../Resources/Ecomm/DesignServicesLibrary.robot


*** Variables ***

*** Keywords ***

Open the Design Scheduler App
    OPEN BROWSER    ${Internal_Design_Scheduler_URL}    ${Browser}  alias=My_Chrome    options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_experimental_option('excludeSwitches', ['enable-logging'])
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

Register A New Customer As Homeowner
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Schedule By Date - Fill Out The Schedule Form For A New Homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register A New Customer As Pro
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Schedule By Date - Fill Out The Schedule Form For A New Pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Register A New Customer As Homeowner With In-Store appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Sleep    10s
    Schedule By Date - Select Appointment Type as       ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Schedule By Date - Fill Out The Schedule Form For A New Homeowner    ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register A New Customer As Homeowner With In-Home Appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Address_Line1}     ${City}      ${ZipCode}        ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Sleep    10s
    Schedule By Date - Select Appointment Type as       ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Schedule By Date - Fill Out The Schedule Form For A New Homeowner In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}

Register A New Customer As Homeowner With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Sleep    5s
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration
    Schedule By Designer - Fill Out The Schedule Form For A New Homeowner       ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Register A New Customer As Homeowner InHome Appointment With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration
    Schedule By Designer - Fill Out The Schedule Form For A New Homeowner In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}

Register A New Customer As Pro InHome Appointment With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration
    Schedule By Designer - Fill Out The Schedule Form For A New Pro In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}

Register A New Customer As Pro For In-Store Appointment With Schedule By Date
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Sleep    5s
    Schedule By Date - Select Appointment Type as     ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Schedule By Date - Fill Out The Schedule Form For A New Pro    ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}

Register A New Customer As Pro For In-Home Appointment With Schedule By Date
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Schedule By Date Internal DS
    Sleep    5s
    Schedule By Date - Select Appointment Type as     ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Schedule By Date - Fill Out The Schedule Form For A New Pro In Home Appointment    ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}
    #For a Pro

Register A New Customer As Pro With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Schedule By Designer Internal DS
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration
    Schedule By Designer - Fill Out The Schedule Form For A New Pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}

Search For Appointment
    [Arguments]     ${Cust_Email_Id_InternalDS}
    Click on Search field
    Enter Homepage Customer Email  ${Cust_Email_Id_InternalDS}
    Submit Search Button
    Sleep    10s

Cancel Appointment
    Click Details Button
    Sleep    10s
    Click Cancel Button
    Sleep    10s
    Click Confirm Button

Extend Appointment
    [Arguments]     ${Appointment_Type}
    Click Details Button
    Sleep    10s
    Click Extend Reschedule Button
    Sleep    5s
    Update Appointment Type     ${Appointment_Type}
    Update Date Time Slot And Duration
    Sleep    5s
    Click Submit Button


#Schedule By Date - Fill Out The Schedule Form For A New Homeowner
#    [Arguments]     ${First_Name}               ${Last_Name}        ${Phone_Number}         ${Email_Id}
#    Internal DS - Enter Customer FirstName      ${First_Name}
#    Internal DS - Enter Customer LastName       ${Last_Name}
