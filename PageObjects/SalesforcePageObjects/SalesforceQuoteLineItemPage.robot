*** Settings ***
Documentation  All Object Locators On SF Quote Line Item Page Are Declared Here
Library    SeleniumLibrary

*** Variables ***


*** Keywords ***
Click On The Quote Line Items Link From Navigation Links
    Click Element  xpath=//a[2]/span
    
Click On Add Quote Line Item Link
    Click Element    xpath=//input[@name='addQuoteLine']

Choose Default Price Book And Save
    Wait Until Element Is Visible    xpath=//select[@id='p1']   timeout=18 s
    Click Element    xpath=//input[@name='save']

Verify Find Products Page Is Displayed
    Wait Until Element Is Visible    xpath=//select[@id='PricebookEntrycol0']   timeout=18 s

Select Find By Product SKU Filter
    Select From List By Label    xpath=//select[@id='PricebookEntrycol0']  Product SKU
    Select From List By Label    xpath=//select[@id='PricebookEntryoper0']  equals
    
Enter Product SKU Number
    [Arguments]  ${Sku_Number}
    Input Text    id=PricebookEntryfval0    ${Sku_Number}

Click On Search To Find The Product
    Click Element    id=save_filter_PricebookEntry

Select The Product From The Search Results
    Wait Until Element Is Visible    xpath=//div/div/table/tbody/tr/td/div/input  timeout=18 s
    Sleep    3 s
    Click Element    xpath=//div/div/table/tbody/tr/td/div/input
    Click Element    xpath=//input[@name='edit']

Enter SKU Quantity To Be Added To The Quote
    [Arguments]  ${Quantity}
    Wait Until Element Is Visible    xpath=//td[2]/input  timeout=15 s
    Input Text    xpath=//td[2]/input    ${Quantity}
    
Enter SKU Each Sales Price To Be Added To The Quote
    [Arguments]  ${Price}
    Input Text    xpath=//td[3]/input    ${Price}

Click On Save To Add The Line Item
    Click Element  (//tr[7]/td/input)[1]

Click On Save More To Add Another Line Item
    Click Element  (//tr[7]/td/input)[2]

Navigate To The Quote Line Item Page
    [Arguments]  ${SKU_Desc}
    Wait Until Page Contains    Quote Detail   timeout=10 s
    Click Element    xpath=//a[2]/span
    Click Link    link:${SKU_Desc}

Get The Line Item SKU Quantity From The Line Item UI Page
    ${SKU_Qty_SF_UI} =  Get Element Attribute    xpath=//div[@id='Quantity_ileinner']    innerHTML
    RETURN  ${SKU_Qty_SF_UI}

Get The Line Item SKU Price From The Line Item UI Page
    ${SKU_Price_SF_UI} =  Get Element Attribute    xpath=//div[@id='UnitPrice_ileinner']    innerHTML
    RETURN  ${SKU_Price_SF_UI}

Get The Line Item SKU Number From The Line Item UI Page
    [Arguments]  ${SKU_Desc}
    Click Link    link=${SKU_Desc}
    Sleep    5 s
    ${SKU_Number_SF_UI} =  Get Element Attribute    xpath=//div[@id='ProductCode_ileinner']    innerHTML
    RETURN  ${SKU_Number_SF_UI}

Navigate Back To The Quote Details Page
    Go Back
    Sleep    3 s
    Go Back
    Sleep    3 s