*** Settings ***
Library    SeleniumLibrary
Library    XML

*** Variables ***


*** Keywords ***
Verify Add New Customer screen
    Wait Until Element Is Visible    //ion-title[contains(text(),'Add New Customer')]
    Log    User has successfully navigated to the Add New Customer screen
    Sleep    2

Input First Name
    [Arguments]     ${firstName}
    Input Text    //input[@name='firstName']    ${firstName}
    Sleep    1

Input Last Name
    [Arguments]     ${lastName}
    Input Text    //input[@name='lastName']    ${lastName}
    Sleep    1

Input Phone Number
    [Arguments]     ${phoneNumber}
    Input Text    //input[@name='primaryPhone']    ${phoneNumber}
    Sleep    1

Input Email Address
    [Arguments]     ${emailAddress}
    Input Text    //input[@name='emailAddress']    ${emailAddress}
    Sleep    1

Click Customer Type Drop Down
    Click Element    id: add-customer-type-select
    Sleep    1

Click Custmer Type Homeowner
    Click Element    (//button[@class='action-sheet-button ion-activatable ion-focusable action-sheet- select-interface-option md sc-ion-action-sheet-md'])[1]
    Sleep    1

Select Customer Type On Customer Edit Page
    [Arguments]  ${CustomerType}
    IF    '${CustomerType}' == 'HOMEOWNER'
        Click Element    id: add-customer-type-select
        Sleep    1
        Click Element    (//button[@class='action-sheet-button ion-activatable ion-focusable action-sheet- select-interface-option md sc-ion-action-sheet-md'])[1]
        Sleep    1
    ELSE
        Click Element    id: add-customer-type-select
        Sleep    1
        Click Element    (//button[@class='action-sheet-button ion-activatable ion-focusable action-sheet- select-interface-option md sc-ion-action-sheet-md'])[1]
        Sleep  1
    END


Click Customer Type Pro
    Click Element    //button[@class='action-sheet-button ion-activatable ion-focusable action-sheet- select-interface-option md sc-ion-action-sheet-md'][2]

Click Create New Customer Button
    Click Element    id:create-customer-link
    Sleep    3

Verify duplicate Customer modal
    Wait Until Element Is Visible    //h2[contains(text(),'Duplicate Customer Error')]
    Sleep    1

Click Use Existing Customer button
    Click Element    //ion-button[@id='modal-action-button']
    Sleep    1
    
Select Email Opt In
    #Select Checkbox    id:email-opt-in-checkbox
    ${Email_OptIn_CheckBox}    Get WebElement    id:email-opt-in-checkbox
    Execute Javascript    arguments[0].checked = "true";     ARGUMENTS    ${Email_OptIn_CheckBox}

UnSelect Email Opt In
    ${Email_OptIn_CheckBox}    Get WebElement    id:email-opt-in-checkbox
    Execute Javascript    arguments[0].checked = "false";     ARGUMENTS    ${Email_OptIn_CheckBox}

Select Customer Pro SubType
    [Arguments]     ${Customer_Pro_SubType}
    Click Element        id:add-pro-subtype-select
    Sleep    3 seconds
    Click Element    (//button[@class='action-sheet-button ion-activatable ion-focusable action-sheet- select-interface-option md sc-ion-action-sheet-md'])[1]

Input Company Name
    [Arguments]  ${Company_Name}
    Sleep    3 seconds
    #Wait Until Element Is Enabled    //*[@id="add-customer-company"]/input  timeout=15 seconds
    Input Text    //*[@id="add-customer-company"]/input    ${Company_Name}
    Sleep    3 seconds
    #${Company_Name_Input}    Get WebElement         //*[@id="add-customer-company"]/input
    #Execute Javascript    arguments[0].value = ${Company_Name};     ARGUMENTS    ${Company_Name_Input}

Click Create Customer On The Add New Customer
    
    Click Element    (//ion-button[contains(text(),'Create New Customer')])[1]
    Sleep    3

Get The Customer Type Value For The Customer
    [Documentation]  Returns The Customer Type For The Customer
    ${Customer_Type} =  Get Value    xpath://*[@id="add-customer-type-select"]
    RETURN    ${Customer_Type}

Click Save And Submit Button

    Click Element    (//ion-button[contains(text(),'Save & Update')])[1]
    Sleep    3

Click On The Additional Information To Enter Address Data

    #Click Element    (//p[contains(text(),'Additional Information')])[1]
    #Sleep    10
    #Execute JavaScript    window.scrollTo(0, document.body.scrollHeight)

    ${Additional_Element_Label}    Get WebElement    (//p[contains(text(),'Additional Information')])[1]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Additional_Element_Label}


Enter MyProject Customer Address Line 1 Info 
    [Arguments]  ${Address1}
    Sleep    3
    #Click Element    name=addressLine1
   #Input Text    name=addressLine1    ${Address1}
    ${Address1_Input}    Get WebElement    name=addressLine1
    Execute Javascript    arguments[0].value = "${Address1}";     ARGUMENTS    ${Address1_Input}

Enter MyProject Customer City  
    [Arguments]  ${City}
    Sleep    3
    #Input Text    name=city    ${City}
    ${City_Input}    Get WebElement    name=city
    Execute Javascript    arguments[0].value = "${City}";     ARGUMENTS    ${City_Input}

Enter MyProject Customer State  
    [Arguments]  ${State}
    Sleep    3
    #Input Text    name=provStateCode    ${State}
    ${State_Input}    Get WebElement    name=provStateCode
    Execute Javascript    arguments[0].value = "${State}";     ARGUMENTS    ${State_Input}

Enter MyProject Customer Zipcode  
    [Arguments]  ${Zipcode}
    #Input Text    name=postalZipCode    ${Zipcode}
    Sleep    3
    ${Zipcode_Input}    Get WebElement    name=postalZipCode
    Execute Javascript    arguments[0].value = "${Zipcode}";     ARGUMENTS    ${Zipcode_Input}
