*** Settings ***
Documentation  All The Locators And Its Action On New Opportunity Page Are Located Here

Library    SeleniumLibrary

*** Variables ***



*** Keywords ***

Click On Opportunities Tab
    Click Link    link=Opportunities
    Sleep     3s

Click On The New Opportunity Link
    Click Element    xpath=//input[@name='new']
    Sleep    3 s

Select Opportunity Record Type And Click Continue
    [Arguments]  ${QuoteRecordType}
    Select From List By Label    id=p3    ${QuoteRecordType}
    Sleep    2 s
    Click Element    css=.btn:nth-child(1)
    Sleep    3 s

Enter Project Customer
    [Arguments]  ${FirstName}
    Click Element    xpath=//span/a/img
    Switch Window   NEW
    Select Frame    id=searchFrame
    Input Text    id=lksrch    ${FirstName}
    Click Element    name=go
    Sleep     7s
    Unselect Frame
    Sleep     2s
    Select Frame    id=resultsFrame
    Click Link    partial link=${FirstName}
    Sleep    3s
    Switch Window   MAIN

Enter Opportunity Name
    [Arguments]  ${OpportunityName}
    Input Text    xpath=//input[@id='opp3']    ${OpportunityName}
    
Enter Written Date
    Click Element    css=.dateOnlyInput a

Enter Outside Commercial Opportunity Written Date
    Click Element    css=.dateInput:nth-child(2) a

Enter Inside Commercial Opportunity Written Date
    Click Element    css=.dateInput:nth-child(2) a

Enter Opportunity Stage
    [Arguments]  ${OpportunityStage}
    Select From List By Label    id=opp11   ${OpportunityStage}

Enter Opportunity Store
    [Arguments]  ${OpportunityStore}
    Input Text    xpath=//td[4]/span/input    ${OpportunityStore}

Enter Outside Commercial Opportunity Store
    [Arguments]  ${OpportunityStore}
    Input Text    xpath=//tr[5]/td[2]/div/span/input    ${OpportunityStore}

Enter Inside Commercial Opportunity Store
    [Arguments]  ${OpportunityStore}
    Input Text    xpath=//td[2]/div/span/input    ${OpportunityStore}

Click On Save To Create The New Opportunity
    Click Element    xpath=//input[@name='save']
    Sleep    9 s

Enter Opportunity Company Name
    [Arguments]  ${CompanyName}
    Click Element    xpath=(//span/a/img)[3]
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

Enter Opportunity Lead Source
    [Arguments]  ${OpportunityLeadSource}
    Select From List By Label    id=opp6    ${OpportunityLeadSource}

Enter Inside Commercial Opportunity JobType
    [Arguments]  ${JobType}
    Select From List By Label  xpath=//td[4]/div/span/select  ${JobType}