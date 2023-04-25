
*** Settings ***
Documentation   This is some basic info about SF Login
Library         SeleniumLibrary
Library    Collections

*** Variables ***
${Salesforce_Username_Text}             id:username
${Salesforce_Password_Text}             id:password
${Salesforce_Login_Button}              id:Login
${Queues}                               xpath=//span[text()="Queues"]
${search_queues}                        xpath=(//*[starts-with(@id,"7:")])[1]
${Customer_Care_Chat_queue}             xpath=//mark[text()="Chat"]/parent::div
${Queues}                               xpath=//span[text()="Queues"]
${search_queues}                        xpath=(//*[starts-with(@id,"7:")])[1]
${Pro_queue}                            xpath=//*[text()="Pro"]
${change_owner_queue_btn}               xpath=(//button[text()="Change Owner"])[2]
${Change_Case_Record_Type_btn}          xpath=//button[text()="Change Record Type"]
${WebDamage}                            xpath=//span[text()="Web Damage"]
${Next}                                 xpath=//span[text()="Next"]

*** Test Cases ***

User must login to SF cloud

    [Documentation]    This is some basic info about test
    [Tags]  Smoke
    Open Browser  https://flooranddecor--devint.sandbox.my.salesforce.com  chrome  options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_experimental_option('excludeSwitches', ['enable-logging'])
    Maximize Browser Window
    Enter UserName
    Enter Password
    Click On Login
    Check Salesforce Classic Page Is Displayed

*** Keywords ***

Enter UserName
    Sleep    2
    input text  ${Salesforce_Username_Text}  irina.kozlova@flooranddecor.com.devint

Enter Password
    Sleep    2
    input password  ${Salesforce_Password_Text}  Floor&Decor5


Click On Login
    Sleep    2
    click element  ${Salesforce_Login_Button}
    Sleep    3
    Wait Until Page Contains    Next  timeout=30 seconds
    Sleep    3

Check Salesforce Classic Page Is Displayed
    Sleep    10 s
    ${Frames} =  Get WebElements    xpath=//iframe
    ${Frames_Count} =  Evaluate    len($Frames)
    Select Frame    ${Frames[0]}
    Click Element    id=p:i:i:f:pb:d:Are_you_sure_you_want_to_reopen_this_case.Yes.radio