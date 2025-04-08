*** Settings ***
Documentation  All Object Locators On SF UI Opportunity Page Are Located Here
Library    SeleniumLibrary

*** Variables ***


*** Keywords ***
Click Edit On The Opportunity Details Page
    Click Element  xpath=//input[@name='edit']
    
Select The Commercial Sales Assistance Option
    Click Element    xpath=//tr[9]/td[2]/input
    
Click On Save Button On The Opportunity Edit Page
    Click Element    xpath=//input[@name='save']

Click On Details To View The Opportunity Details
    Click Element    xpath=(//span[contains(text(),'Details')])[1]

Click On Quote From Opportunity Page SF UI
    Click Element    xpath=//a[3]/span
    Sleep    3 s
    Click Element    xpath=//a[contains(text(),'Quote - ')]

Validate Stage On Opportunity From SF UI Matches With The Value  
    [Arguments]  ${StageName}
    ${StageName_SF_UI} =  Get Element Attribute    xpath=//tr[8]/td[2]/div    innerHTML
    Run Keyword And Continue On Failure    Should Contain  ${StageName_SF_UI}  ${StageName}  ignore_case=True

Validate Lead Source On Opportunity From SF UI Matches With The Value  
    [Arguments]  ${LeadSource}
    ${LeadSource_SF_UI} =  Get Element Attribute    xpath=//tr[11]/td[2]/div    innerHTML
    Run Keyword And Continue On Failure    Should Contain  ${LeadSource_SF_UI}  ${LeadSource}  ignore_case=True

Get Opportunity Name From SF Opportunity Details UI
    ${Opportunity_Name} =  Get Element Attribute    xpath=//tr[3]/td[2]/div    innerHTML
    RETURN  ${Opportunity_Name}

Get MyProject QuoteID Name From SF Opportunity Details UI
    ${MyProject_QuoteId} =  Get Element Attribute    xpath=//tr[38]/td[2]/div    innerHTML
    RETURN  ${MyProject_QuoteId}

Verify Opportunity Name On Quote From SF UI Matches With The Value
    [Arguments]  ${MyProject_Opportunity_Name}
    ${Opportunity_Name_Quote_UI} =  Get Element Attribute    xpath=//tr[3]/td[2]/div/a    innerHTML
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${Opportunity_Name_Quote_UI}    ${MyProject_Opportunity_Name}  ignore_case=True

Click On Quotes Link On The Opportunity Details Page
    Click Element    xpath=//a[3]/span
    Sleep    2 s
    
Click On Add New Quote Link On The Opportunity Page
    Click Element    xpath=//input[@name='newQuote']
    Sleep   3 s