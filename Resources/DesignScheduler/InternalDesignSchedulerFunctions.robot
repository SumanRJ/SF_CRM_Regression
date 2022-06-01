*** Settings ***
Documentation       All the common funtions for the internla design scheduler app are located here
Library             SeleniumLibrary
Resource            ../../PageObjects/DesignScheduler/HomePage.robot
Resource            ../../PageObjects/DesignScheduler/LoginPage.robot

*** Variables ***

*** Keywords ***

Open the Design Scheduler App
    OPEN BROWSER    ${Internal_Design_Scheduler_URL}    ${Browser}  alias=My_Chrome    options=add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_experimental_option('excludeSwitches', ['enable-logging'])
    MAXIMIZE BROWSER WINDOW

Close The Internal Design Scheduler APP
    Close All Browsers

Login To Internal Design Scheduler
    [Arguments]     ${Username}     ${Password}
    Click on login link
    Wait until the login form is displayed
    Enter the Login Username     ${Username}
    Enter the Login Password     ${Password}
    Click on the login button
    Wait Until the login form is gone

Register a new Customer as Homeowner
    [Arguments]     ${First_Name}       ${Last_Name}        ${Phone_Number}
    Choose a store from the dropdown
    Click on Schedule appointment button
    Click on Shedule by date
    Select time slot and duration
    Select a designer
    Fill out the schedule form for an existing homeowner      ${First_Name}        ${Last_Name}       ${Phone_Number}
