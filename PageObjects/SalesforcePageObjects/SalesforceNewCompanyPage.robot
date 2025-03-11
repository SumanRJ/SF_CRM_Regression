*** Settings ***
Documentation   All UI Elements And The Actions On The New Company Page Are Located Here
Library    SeleniumLibrary

*** Variables ***


*** Keywords ***
Click On Companies Tab
    Click Link    link=Companies
    Sleep     3s

Click On The New Company Link
    Click Element    xpath=//input[@name='new']
    Sleep    3 s

Select Business Record Type And Click Continue
    [Arguments]  ${CompanyRecordType}
    Select From List By Label    id=p3    ${CompanyRecordType}
    Sleep    2 s
    Click Element    css=.btn:nth-child(1)
    Sleep    3 s

Enter Company Name From UI
    [Arguments]  ${CompanyName}
    Input Text    id=acc2    ${CompanyName}
    
Enter Company Store From UI
    [Arguments]  ${CompanyStore}
    Input Text    xpath=//tr[3]/td[2]/span/input    ${CompanyStore}

Click On Save To Create The New Company
    Click Element    xpath=//input[@name='save']
    Sleep    9 s

Verify Company Name From UI Matches With The Value
    [Arguments]  ${CompanyName}
    ${CompanyName_SF_UI} =  Get Element Attribute    id=acc2_ileinner    innerHTML
    Run Keyword And Continue On Failure    Should Contain  ${CompanyName_SF_UI}   ${CompanyName}   ignore_case=True
    
Verify Company Store From UI Matches With The Value
    [Arguments]  ${CompanyStore}
    ${CompanyStore_SF_UI} =  Get Element Attribute    xpath=(//tr[3]/td[2]/div)[1]    innerHTML
    Run Keyword And Continue On Failure    Should Contain  ${CompanyStore_SF_UI}   ${CompanyStore}   ignore_case=True
