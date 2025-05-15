*** Settings ***
Documentation  All The Objects On Store Page Are Located Here
Library    SeleniumLibrary

*** Variables ***

*** Keywords ***

Click All Tabs On SF Home Page
    Click Element  css=img.allTabsArrow
    Sleep    3 s

Click On Stores
    Click Element    xpath=//a[contains(text(),'Stores')]

Select The Store
    [Arguments]  ${Store}
    Select From List By Label    name=fcf   All Stores
    Click Element    xpath=//input[@name='go']
    Sleep    3 s
    Click Element    (//*/text()[normalize-space(.)='${Store}']/parent::*)[2]
    Sleep    3 s
Click Edit On The Store Details Page
    Click Element    xpath=//input[@name='edit']

Enter The Store Address
    [Arguments]  ${Address}
    Input Text    (//textarea)[1]    ${Address}

Enter The Store Phone Number
    [Arguments]  ${PhoneNumber}
    Input Text    xpath=//tr[10]/td[2]/input    ${PhoneNumber}

Enter The Store Page Title
    [Arguments]  ${StoreTitle}
    Input Text    //div[5]/table/tbody/tr/td[2]/input    ${StoreTitle}

Enter The Store Normal Hours Open
    [Arguments]  ${StoreHoursOpen}
    Enter Monday Store Open Time  ${StoreHoursOpen}
    Enter Tuesday Store Open Time  ${StoreHoursOpen}
    Enter Wednesday Store Open Time  ${StoreHoursOpen}
    Enter Thursday Store Open Time  ${StoreHoursOpen}
    Enter Friday Store Open Time  ${StoreHoursOpen}
    Enter Saturday Store Open Time  ${StoreHoursOpen}
    Enter Sunday Store Open Time  ${StoreHoursOpen}
    
Enter The Store Normal Hours Close
    [Arguments]  ${StoreHoursClose}
    Enter Monday Store Close Time  ${StoreHoursClose}
    Enter Tuesday Store Close Time  ${StoreHoursClose}
    Enter Wednesday Store Close Time  ${StoreHoursClose}
    Enter Thursday Store Close Time  ${StoreHoursClose}
    Enter Friday Store Close Time  ${StoreHoursClose}
    Enter Saturday Store Close Time  ${StoreHoursClose}
    Enter Sunday Store Close Time  ${StoreHoursClose}

Enter The Store Pickup Hours Open
    [Arguments]  ${PickupHoursOpen}
    Enter Monday Store Pickup Open Time  ${PickupHoursOpen}
    Enter Tuesday Store Pickup Open Time  ${PickupHoursOpen}
    Enter Wednesday Store Pickup Open Time  ${PickupHoursOpen}
    Enter Thursday Store Pickup Open Time  ${PickupHoursOpen}
    Enter Friday Store Pickup Open Time  ${PickupHoursOpen}
    Enter Saturday Store Pickup Open Time  ${PickupHoursOpen}
    Enter Sunday Store Pickup Open Time  ${PickupHoursOpen}

Enter The Store Pickup Hours Close
    [Arguments]  ${PickupHoursClose}
    Enter Monday Store Pickup Close Time  ${PickupHoursClose}
    Enter Tuesday Store Pickup Close Time  ${PickupHoursClose}
    Enter Wednesday Store Pickup Close Time  ${PickupHoursClose}
    Enter Thursday Store Pickup Close Time  ${PickupHoursClose}
    Enter Friday Store Pickup Close Time  ${PickupHoursClose}
    Enter Saturday Store Pickup Close Time  ${PickupHoursClose}
    Enter Sunday Store Pickup Close Time  ${PickupHoursClose}

Enter The Store CEM
    [Arguments]  ${Store_details_CEM}
    Click Element    xpath=//div/span/a/img
    Sleep    3 s
    Switch Window   NEW
    Select Frame    id=searchFrame
    Input Text    id=lksrch    ${Store_details_CEM}
    Click Element    name=go
    Sleep     7s
    Unselect Frame
    Sleep     2s
    Select Frame    id=resultsFrame
    Click Link    link=${Store_details_CEM}
    Sleep    3s
    Switch Window   MAIN

Click On Publish To Website
    Select Checkbox    xpath=(//div[2]/div[3]/table/tbody/tr/td[2]/input)[1]

Click On Save To Update The Store Details
    Click Element    xpath=//input[@name='save']
    Sleep    9 s

Enter Monday Store Open Time  
    [Arguments]  ${StoreHoursOpen}
    Input Text    xpath=(//tr[7]/td[2]/input)[2]    ${StoreHoursOpen}

Enter Tuesday Store Open Time  
    [Arguments]  ${StoreHoursOpen}
    Input Text    xpath=(//tr[9]/td[2]/input)[1]    ${StoreHoursOpen}

Enter Wednesday Store Open Time
    [Arguments]  ${StoreHoursOpen}
    Input Text    xpath=(//tr[11]/td[2]/input)[1]    ${StoreHoursOpen}

Enter Thursday Store Open Time
    [Arguments]  ${StoreHoursOpen}
    Input Text    xpath=//div[11]/table/tbody/tr[13]/td[2]/input    ${StoreHoursOpen}

Enter Friday Store Open Time  
    [Arguments]  ${StoreHoursOpen}
    Input Text    xpath=//div[11]/table/tbody/tr[15]/td[2]/input    ${StoreHoursOpen}

Enter Saturday Store Open Time  
    [Arguments]  ${StoreHoursOpen}
    Input Text    xpath=//div[11]/table/tbody/tr[17]/td[2]/input    ${StoreHoursOpen}

Enter Sunday Store Open Time  
    [Arguments]  ${StoreHoursOpen}
    Input Text    xpath=//div[11]/table/tbody/tr[19]/td[2]/input    ${StoreHoursOpen}

Enter Monday Store Close Time
    [Arguments]  ${StoreHoursClose}
    Input Text    (//tr[8]/td[2]/input)[1]    ${StoreHoursClose}

Enter Tuesday Store Close Time
    [Arguments]  ${StoreHoursClose}
    Input Text    (//tr[10]/td[2]/input)[2]    ${StoreHoursClose}
    
Enter Wednesday Store Close Time
    [Arguments]  ${StoreHoursClose}
    Input Text    (//tr[12]/td[2]/input)[1]    ${StoreHoursClose}

Enter Thursday Store Close Time
    [Arguments]  ${StoreHoursClose}
    Input Text    //div[11]/table/tbody/tr[14]/td[2]/input    ${StoreHoursClose}

Enter Friday Store Close Time
    [Arguments]  ${StoreHoursClose}
    Input Text    //div[11]/table/tbody/tr[16]/td[2]/input    ${StoreHoursClose}

Enter Saturday Store Close Time
    [Arguments]  ${StoreHoursClose}
    Input Text    //div[11]/table/tbody/tr[18]/td[2]/input    ${StoreHoursClose}

Enter Sunday Store Close Time
    [Arguments]  ${StoreHoursClose}
    Input Text    //div[11]/table/tbody/tr[20]/td[2]/input    ${StoreHoursClose}

Enter Monday Store Pickup Open Time
    [Arguments]  ${PickupHoursOpen}
    Input Text    xpath=(//tr[7]/td[4]/input)[1]    ${PickupHoursOpen}

Enter Tuesday Store Pickup Open Time
    [Arguments]  ${PickupHoursOpen}
    Input Text    xpath=(//tr[9]/td[4]/input)[1]    ${PickupHoursOpen}

Enter Wednesday Store Pickup Open Time
    [Arguments]  ${PickupHoursOpen}
    Input Text    xpath=(//tr[11]/td[4]/input)[1]    ${PickupHoursOpen}

Enter Thursday Store Pickup Open Time
    [Arguments]  ${PickupHoursOpen}
    Input Text    xpath=(//tr[13]/td[4]/input)[2]    ${PickupHoursOpen}

Enter Friday Store Pickup Open Time
    [Arguments]  ${PickupHoursOpen}
    Input Text    xpath=(//tr[15]/td[4]/input)[2]    ${PickupHoursOpen}

Enter Saturday Store Pickup Open Time
    [Arguments]  ${PickupHoursOpen}
    Input Text    xpath=(//tr[17]/td[4]/input)[2]    ${PickupHoursOpen}

Enter Sunday Store Pickup Open Time
    [Arguments]  ${PickupHoursOpen}
    Input Text    xpath=(//tr[19]/td[4]/input)[2]    ${PickupHoursOpen}

Enter Monday Store Pickup Close Time
    [Arguments]  ${PickupHoursClose}
    Input Text    xpath=(//tr[8]/td[4]/input)[1]    ${PickupHoursClose}

Enter Tuesday Store Pickup Close Time
    [Arguments]  ${PickupHoursClose}
    Input Text    xpath=//div[11]/table/tbody/tr[10]/td[4]/input    ${PickupHoursClose}

Enter Wednesday Store Pickup Close Time
    [Arguments]  ${PickupHoursClose}
    Input Text    xpath=//div[11]/table/tbody/tr[12]/td[4]/input    ${PickupHoursClose}

Enter Thursday Store Pickup Close Time
    [Arguments]  ${PickupHoursClose}
    Input Text    xpath=//div[11]/table/tbody/tr[14]/td[4]/input    ${PickupHoursClose}

Enter Friday Store Pickup Close Time
    [Arguments]  ${PickupHoursClose}
    Input Text    xpath=//div[11]/table/tbody/tr[16]/td[4]/input    ${PickupHoursClose}

Enter Saturday Store Pickup Close Time
    [Arguments]  ${PickupHoursClose}
    Input Text    xpath=//div[11]/table/tbody/tr[18]/td[4]/input    ${PickupHoursClose}

Enter Sunday Store Pickup Close Time
    [Arguments]  ${PickupHoursClose}
    Input Text    xpath=//div[11]/table/tbody/tr[20]/td[4]/input    ${PickupHoursClose}
