*** Settings ***
Documentation  All Locators For The Abandoned Cart Page Are Located Here

Library    SeleniumLibrary

*** Variables ***


*** Keywords ***

Click On Abandoned Carts Link
    Click Element  xpath=//*/text()[normalize-space(.)='Abandoned Carts']/parent::*
    
Click On New Abandoned Cart
    Click Element    xpath=//div[9]/div/div/div/table/tbody/tr/td[2]/input
    
Enter The Cart Id
    [Arguments]  ${CartId}
    Input Text    xpath=//td[2]/div/input    ${CartId}
    
Enter The Cart Store Number
    [Arguments]  ${StoreNumber}
    Input Text    xpath=//tr[2]/td[2]/input    ${StoreNumber}

Click On Save Button In The Abandoned Cart Page
    Click Element    css=#bottomButtonRow > input[name="save"]
    Sleep    5 s
    
Click On The New Abondoned Line Item Link
    Click Element    xpath=//div/div/div/table/tbody/tr/td[2]/input
    
Enter The Abandoned Line Item Name
    [Arguments]  ${LineItemName}
    Input Text    id=Name    ${LineItemName}

Click On Save Button In The Abandoned Line Item Page
    Click Element    css=#bottomButtonRow > input[name="save"]

Click On The CartID Link
    [Arguments]  ${CartId}
    Click Link   link:${CartId}

Verify Store Number On The Abandoned Cart
    [Arguments]  ${StoreNumber}
    ${StoreNumber_AC} =  Get Element Attribute    xpath=//tr[2]/td[2]/div    innerHTML
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${StoreNumber_AC}    ${StoreNumber}  ignore_case=True

