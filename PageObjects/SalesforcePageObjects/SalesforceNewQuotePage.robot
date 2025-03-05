*** Settings ***
Documentation  All The Locators And Its Action On New Quote Page Are Located Here

Library    SeleniumLibrary

*** Variables ***



*** Keywords ***

Click On Quotes Tab
    Click Link    link=Quotes
    Sleep     3s

Click On The New Quote Link
    Click Element    xpath=//input[@name='new']
    Sleep    3 s

Select Quote Record Type And Click Continue
    [Arguments]  ${QuoteRecordType}
    Select From List By Label    id=p3    MyProject Quote
    Sleep    2 s
    Click Element    css=.btn:nth-child(1)
    Sleep    3 s

Enter Quote Name
    [Arguments]  ${QuoteName}
    Input Text    id=Name    ${QuoteName}
    
Enter Quote Order Store Number
    [Arguments]  ${QuoteOrderStore}
    Input Text    xpath=//tr[5]/td[2]/input    ${QuoteOrderStore}
    
Enter Quote Store
    [Arguments]  ${QuoteStore}
    Input Text    xpath=//tr[21]/td[2]/span/input    ${QuoteStore}
    
Click On Save To Create The New Quote
    Click Element    xpath=//input[@name='save']
    Sleep    9 s
