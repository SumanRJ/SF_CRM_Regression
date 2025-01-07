*** Settings ***
Documentation       All the common funtions for the internal design scheduler app are located here
Library             SeleniumLibrary
Resource            ../../PageObjects/InternalDesignScheduler/HomePage.robot
Resource            ../../PageObjects/InternalDesignScheduler/LoginPage.robot
#Resource            ../../PageObjects/EcommPageObjects/DesignServicesPage.robot
#Resource            ../Ecomm/DesignServicesLibrary.robot
#Resource            ../../Resources/Ecomm/DesignServicesLibrary.robot


*** Variables ***
${ROBOT_CI}         False

*** Keywords ***

Open the Design Scheduler App

    IF    '${ROBOT_CI}' == 'True'
        OPEN BROWSER  ${Internal_Design_Scheduler_URL}  ${BROWSER}    options=add_argument("--headless"); add_argument("--disable-gpu"); add_argument("window-size=1920,1080"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_argument("--ignore-ssl-errors=yes"); add_argument("--allow-insecure-localhost"); add_experimental_option('excludeSwitches', ['enable-logging'])
    ELSE
        OPEN BROWSER  ${Internal_Design_Scheduler_URL}  ${BROWSER}    options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_experimental_option('excludeSwitches', ['enable-logging'])
        MAXIMIZE BROWSER WINDOW
    END
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	15 seconds
    set global variable  ${Implicit_Wait_Time}

Close The Internal Design Scheduler APP
    Close All Browsers

Login To Internal Design Scheduler
    [Arguments]     ${Username}     ${Password}
    Click On Internal Designer Schedular Login Link
    Wait Until The Login Form Is Displayed
    Enter The Login Username     ${Username}
    Enter The Login Password     ${Password}
    Click On The Login Button
    Sleep    5 s
    Wait Until The Login Form Is Gone

Register A New Customer As Homeowner
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Click On Schedule By Date Internal DS
    Schedule By Date - Fill Out The Schedule Form For A New Homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer

Register A New Customer As Pro
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Click On Schedule By Date Internal DS
    Schedule By Date - Fill Out The Schedule Form For A New Pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer

Register A New Customer As Homeowner With An Appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Schedule By Date - Fill Out The Schedule Form For A New Homeowner    ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}
    Click On Schedule By Date Internal DS
    Sleep    10s
    Schedule By Date - Select Appointment Type as       ${Appointment_Type}
    Schedule By Date - Select Time Slot And Duration
    Sleep    5s
    Schedule By Date - Select A Designer
    Submit Appointment


Register A New Customer As Homeowner With In-Home Appointment
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Address_Line1}     ${City}      ${ZipCode}        ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Sleep    10s
    Schedule By Date - Fill Out The Schedule Form For A New Homeowner In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}
    Click On Schedule By Date Internal DS
    Schedule By Date - Select Appointment Type as       ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Enter Address Details And Submit        ${Address_Line1}    ${City}     ${ZipCode}

Register A New Customer As Homeowner With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Sleep    5s
    Schedule By Designer - Fill Out The Schedule Form For A New Homeowner       ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}
    Click on Schedule By Designer Internal DS
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration

Register A New Customer As Homeowner InHome Appointment With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Schedule By Designer - Fill Out The Schedule Form For A New Homeowner In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}
    Click on Schedule By Designer Internal DS
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration
    Enter Address Details And Submit - By Designer        ${Address_Line1}    ${City}     ${ZipCode}


Register A New Customer As Pro InHome Appointment With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Schedule By Designer - Fill Out The Schedule Form For A New Pro In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Cust_CompanyName}
    Click on Schedule By Designer Internal DS
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration
    Enter Address Details And Submit - By Designer        ${Address_Line1}    ${City}     ${ZipCode}


Register A New Customer As Pro With Appointment Through Schedule By Date
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Cust_CompanyName}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Sleep    5s
    Schedule By Date - Fill Out The Schedule Form For A New Pro    ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}        ${Cust_CompanyName}
    Click On Schedule By Date Internal DS
    Schedule By Date - Select Appointment Type as     ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Submit Appointment

Register A New Customer As Pro For In-Home Appointment With Schedule By Date
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}    ${Address_Line1}    ${City}     ${ZipCode}     ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Sleep    5s
    Schedule By Date - Fill Out The Schedule Form For A New Pro In Home Appointment    ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}
    Click On Schedule By Date Internal DS
    Schedule By Date - Select Appointment Type as     ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Enter Address Details And Submit        ${Address_Line1}    ${City}     ${ZipCode}


Register A New Customer As Pro With Schedule By Designer
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${CompanyName}      ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Schedule By Designer - Fill Out The Schedule Form For A New Pro      ${First_Name}        ${Last_Name}       ${Phone_Number}         ${Email_Id}        ${CompanyName}
    Click on Schedule By Designer Internal DS
    Schedule By Designer - Select Appointment Type as      ${Appointment_Type}
    Schedule By Designer - Select A Designer
    Schedule By Designer - Select Time Slot And Duration

Register A New Customer As Pro For ProWalkover
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Schedule By Designer - Fill Out The Schedule Form For A New Pro      ${First_Name}        ${Last_Name}       ${Phone_Number}        ${Email_Id}

Register A New Customer As Homeowner With Schedule By Date
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Address_Line1}     ${City}      ${ZipCode}        ${Appointment_Type}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Sleep    10s
    Schedule By Date - Fill Out The Schedule Form For A New Homeowner In Home Appointment     ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}
    Click On Schedule By Date Internal DS
    Schedule By Date - Select Appointment Type as       ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Enter Address Details And Submit        ${Address_Line1}    ${City}     ${ZipCode}

Select Pro Walkover Tab and Schedule Appointment
    Click on Pro Walkover Tab
    Select Designer in Pro Walkover And Submit Appointment

Select Designer in Pro Walkover And Submit Appointment
    Select Designer in Pro Walkover
    Click Next Button
    Click Next Button
    HomePage.Click Submit Button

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

Followup Appointment
    [Arguments]     ${Appointment_Type}
    Click Details Button
    Sleep    5s
    Click Followup Appointment Button
    Sleep    5s
    Update Date Time Slot And Duration
    Sleep    5s
    Click Submit Button

Search For Customer In Schedule Appointment Window
    [Arguments]     ${Customer_Number}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click On Search Box
    Enter Customer Number Into Search Box       ${Customer_Number}
    Click On Search Button

Verify Correct Customer Number Is Returned
    [Arguments]     ${Customer_Number}
    Check For Customer Number In Results        ${Customer_Number}

Verify Correct Customer Email Is Returned
    [Arguments]     ${Customer_Email}
    Check For Customer Email In Results        ${Customer_Email}

Verify Correct Customer PhoneNumber Is Returned
    [Arguments]     ${Customer_PhoneNumber}
    Check For Customer PhoneNumber In Results        ${Customer_PhoneNumber}

Verify Correct Customer Name Is Returned
    [Arguments]     ${Customer_Name}
    Check For Customer Name In Results        ${Customer_Name}

Register A New Customer As Pro With Appointment Through Schedule By Date With Contractor Information
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}     ${Email_Id}     ${Cust_CompanyName}     ${Appointment_Type}              ${Contractor_FirstName}    ${Contractor_LastName}     ${Contractor_Email}     ${Contractor_PhoneNumber}     ${Contractor_CompanyName}
    Choose A Store From The Dropdown
    Click On Schedule Appointment Button
    Click on Create New Customer Link
    Sleep    5s
    Schedule By Date - Fill Out The Schedule Form For A New Pro    ${First_Name}        ${Last_Name}       ${Phone_Number}       ${Email_Id}        ${Cust_CompanyName}
    Click On Schedule By Date Internal DS
    Schedule By Date - Select Appointment Type as     ${Appointment_Type}
    Sleep    5s
    Schedule By Date - Select Time Slot And Duration
    Schedule By Date - Select A Designer
    Enter Contractor Details    ${Contractor_FirstName}    ${Contractor_LastName}     ${Contractor_Email}     ${Contractor_PhoneNumber}     ${Contractor_CompanyName}
    Submit Appointment
