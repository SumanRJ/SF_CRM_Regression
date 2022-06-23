*** Settings ***
Documentation       Making an appointment for an existing homeowner in using the internal design scheduler

Resource        ../../PageObjects/DesignScheduler/HomePage.robot
Resource        ../../PageObjects/DesignScheduler/LoginPage.robot
Resource        ../../Resources/DesignScheduler/InternalDesignSchedulerFunctions.robot

Test Setup      Open the Design Scheduler App
Test Teardown   Close The Internal Design Scheduler APP

*** Variables ***
#Before running the test case make sure to enter the system cresentials to be able to login to design scheduler
${Internal_Design_Scheduler_URL}            http://fd-dcwappdev.floordecor.com:8080/design-scheduler/#
${BROWSER}                                  Chrome
${Internal_Design_Scheduler_Username}       #input system username
${Internal_Design_Scheduler_Password}       #input system password
${First_Name}                               test
${Last_Name}                                data2
${Phone_Number}                             123-123-1002

*** Test Cases ***
Register an appointment for an exsting homeowner
    [Tags]      test_homeowner
    Open the Design Scheduler App
    Login To Internal Design Scheduler      ${Internal_Design_Scheduler_Username}       ${Internal_Design_Scheduler_Password}
    Register a new Customer as Homeowner    ${First_Name}   ${Last_Name}    ${Phone_Number}

*** Keywords ***



