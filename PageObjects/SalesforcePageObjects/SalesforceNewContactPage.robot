*** Settings ***
Documentation  All Locators On SF UI New Contact Page Are Located Here
Library   SeleniumLibrary

*** Variables ***



*** Keywords ***
Click On Contacts Tab
    Click Link    link=Contacts
    Sleep     3s

Click On The New Contact Link
    Click Element    xpath=//input[@name='new']

Enter The FirstName On SF New Contact Page
    [Arguments]  ${FirstName}
    Input Text    id=name_firstcon2    ${FirstName}

Enter The LastName On SF New Contact Page
    [Arguments]  ${LastName}
    Input Text    id=name_lastcon2    ${LastName}

Enter The Email On SF New Contact Page
    [Arguments]  ${Email}
    Input Text    id=con15    ${Email}

Enter The Customer Type On SF New Contact Page
    [Arguments]  ${CustomerType}
    Select From List By Label    xpath=//span/select    ${CustomerType}

Enter The Customer ProSubType On SF New Contact Page
    [Arguments]  ${ProSubType}
    Select From List By Label    xpath=//td[2]/span/select    ${ProSubType}


Enter The Customer Primary Store On SF New Contact Page
    [Arguments]  ${PrimaryStore}
    Input Text    xpath=//td[2]/span/input    ${PrimaryStore}

Enter The Customer Preferred Store On SF New Contact Page
    [Arguments]  ${PreferredStore}
    Input Text    xpath=//tr[10]/td[2]/span/input    ${PreferredStore}

Enter The Customer Company Name On SF New Contact Page
    [Arguments]  ${CompanyName}
    #Input Text    id=con4    ${CompanyName}
    Click Element    xpath=//span/a/img
    Sleep    3 s
    Switch Window   NEW
    Select Frame    id=searchFrame
    Input Text    id=lksrch    ${CompanyName}
    Click Element    name=go
    Sleep     7s 
    Unselect Frame
    Sleep     2s
    Select Frame    id=resultsFrame
    Click Link    link=${CompanyName}
    Sleep    3s
    Switch Window   MAIN

Click On Save To Create The New Contact On SF UI
    Click Element    xpath=//input[@name='save_new']