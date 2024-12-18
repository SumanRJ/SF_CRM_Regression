*** Settings ***
Documentation    All Objects Related To The Catalog Page Are Located Here
Library               SeleniumLibrary

*** Variables ***
${Catalog_Customer_FirstName_Text}                   id=dwfrm_catalogrequest_firstName
${Catalog_Customer_LastName_Text}                    id=dwfrm_catalogrequest_lastName
${Catalog_Customer_Address1_Text}                    id=dwfrm_catalogrequest_address1
${Catalog_Customer_City_Text}                        id=dwfrm_catalogrequest_city
${Catalog_Customer_State_ListValue}                  id=dwfrm_catalogrequest_states_state
${Catalog_Customer_Zipcode_Text}                     id=dwfrm_catalogrequest_postalCode
${Catalog_Customer_PhoneNumber_Text}                 id=dwfrm_catalogrequest_phone
${Catalog_Customer_Email_Text}                       id=dwfrm_catalogrequest_email
${Catalog_Email_OptIn_Checkbox}                      id=dwfrm_catalogrequest_addToEmailList
${Request_Catalog_Button}                            name=dwfrm_catalogrequest_request
${Invalid_Address_Button}                            //*[@id="address-confirm-container"]/div[2]/div[3]/div/button
${Catalog_Customer_CompanyName_Text}                 id=dwfrm_catalogrequest_companyName
${Catalog_Customer_ProSubtype_ListValue}             id=dwfrm_catalogrequest_proSubtype

*** Keywords ***
Enter Customer First Name
    [Arguments]  ${Cust_First_Name_Ecomm}
    Input Text    ${Catalog_Customer_FirstName_Text}    ${Cust_First_Name_Ecomm}

Enter Customer Last Name
    [Arguments]  ${Cust_Last_Name_Ecomm}
    Input Text    ${Catalog_Customer_LastName_Text}    ${Cust_Last_Name_Ecomm}

Enter Customer Address 1
    [Arguments]  ${Cust_Address1_Ecomm}
    Input Text    ${Catalog_Customer_Address1_Text}    ${Cust_Address1_Ecomm}

Enter Customer City
    [Arguments]  ${Cust_City_Ecomm}
    Input Text    ${Catalog_Customer_City_Text}    ${Cust_City_Ecomm}

Enter Customer State
    [Arguments]  ${Cust_State_Ecomm}
    Sleep    3 s
    ${Select_State_List}    Get WebElement         ${Catalog_Customer_State_ListValue}
    Execute Javascript    arguments[0].value = '${Cust_State_Ecomm}';     ARGUMENTS    ${Select_State_List}
    #Wait Until Element Is Visible    ${Catalog_Customer_State_ListValue}  timeout=15 s
    #Select From List By Value    ${Catalog_Customer_State_ListValue}  ${Cust_State_Ecomm}

Enter Customer Zipcode
    [Arguments]  ${Cust_Zipcode_Ecomm}
    Input Text    ${Catalog_Customer_Zipcode_Text}    ${Cust_Zipcode_Ecomm}

Enter Customer Email
    [Arguments]  ${Cust_Email_Id_Ecomm}
    Input Text    ${Catalog_Customer_Email_Text}    ${Cust_Email_Id_Ecomm}

Enter Customer PhoneNumber
    [Arguments]  ${Cust_PhoneNumber_Ecomm}
    Input Text    ${Catalog_Customer_PhoneNumber_Text}    ${Cust_PhoneNumber_Ecomm}

Click On The Homeowner Radio Btn
    #Click Element    id:profile_homeowner
    ${Request_Catalog_Homeowner}    Get WebElement    id:dwfrm_catalogrequest_userType_Homeowner
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Request_Catalog_Homeowner}

Click On The Pro Radio Btn
    #Click Element    id:profile_pro
    ${Request_Catalog_Pro}   Get WebElement    id:dwfrm_catalogrequest_userType_Pro
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Request_Catalog_Pro}

Enter Customer CompanyName
    [Arguments]  ${Cust_CompanyName_Ecomm}
    Input Text    ${Catalog_Customer_CompanyName_Text}    ${Cust_CompanyName_Ecomm}

Enter Customer ProSubtype
    [Arguments]  ${Cust_ProSubtype_Ecomm}
    Sleep    3 s
    ${Select_ProSubtype_List}    Get WebElement         ${Catalog_Customer_ProSubtype_ListValue}
    Execute Javascript    arguments[0].value = '${Cust_ProSubtype_Ecomm}';     ARGUMENTS    ${Select_ProSubtype_List}



Click Email OptIn For The Customer
    #Select Checkbox    ${Catalog_Email_OptIn_Checkbox}
    ${Request_Catalog_EmailOptIn}    Get WebElement    ${Catalog_Email_OptIn_Checkbox}
    Execute Javascript    arguments[0].checked=true;     ARGUMENTS    ${Request_Catalog_EmailOptIn}


Uncheck Email OptIn For The Customer
    ${Request_Catalog_EmailOptOut}    Get WebElement    ${Catalog_Email_OptIn_Checkbox}
    Execute Javascript    arguments[0].checked=false;     ARGUMENTS    ${Request_Catalog_EmailOptOut}

Click Request Catalog Button
    ${Request_Catalog}    Get WebElement    ${Request_Catalog_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Request_Catalog}
    ${Address_Confirm_Popup}=  SeleniumLibrary.Get Element Count   ${Invalid_Address_Button}

    IF    ${Address_Confirm_Popup} > 0
            Select Radio Button    group_name=badRadio    value=false
            ${Select_Button}    Get WebElement    ${Invalid_Address_Button}
            Execute Javascript    arguments[0].click();     ARGUMENTS    ${Select_Button}
    END
    ${Use_Address1_Button} =  SeleniumLibrary.Get Element Count    //button[contains(text(), "Use as entered")]
    IF    ${Use_Address1_Button} == 1
         Click Element    //button[contains(text(), "Use as entered")]
    END

    #${Request_Catalog}    Get WebElement    ${Request_Catalog_Button}
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${Request_Catalog}

Verify Registration Successfull
    Wait Until Page Contains    text=Request  timeout=15 seconds