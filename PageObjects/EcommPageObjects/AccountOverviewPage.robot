*** Settings ***
Documentation    All Objects Related To The Customer Account Overview Page Are Located Here
Library          SeleniumLibrary
Library          String

*** Variables ***

${Personal_Data_Link}                   link:Personal Data
${Customer_Profile_FirstName_Text}      id:dwfrm_profile_customer_firstname
${Customer_Number_Label}                xpath://*[@id="RegistrationForm"]/div[1]/span[2]
${MY_Account_Header}                    class:b-header_account-control
${Customer_Logout_Link}                 link:Log Out
${Customer_Store_List}                  id:homeStore

*** Keywords ***

Check If Customer Is On Account Overview Page
    wait until page contains  Personal Data

Click On The Personal Data Link
    click element  ${MY_Account_Header}
    Click link  ${Personal_Data_Link}

Get The Customer Number
    wait until element is visible  ${Customer_Profile_FirstName_Text}
    capture page screenshot  Ecomm_Customer_Number.png
    ${Customer_Number} =  get element attribute  ${Customer_Number_Label}  innerHTML
    ${Customer_Number_Ecomm} =  Strip String  ${Customer_Number}
    log  ${Customer_Number_Ecomm}
    [Return]    ${Customer_Number_Ecomm}

Click On My Account
    click element  ${MY_Account_Header}
    
Click On Logout
    click link  ${Customer_Logout_Link}
    
Verify Ecomm Login Page Is Displayed
    page should contain  Login To My Account
    

Get The Home Store Of The Customer
    [Documentation]    Returns The Assigned Home Store For The Customer
    ${Customer_PrimaryStore_Ecomm} =    Get Selected List Value  ${Customer_Store_List}
    Set Suite Variable    ${Customer_PrimaryStore_Ecomm}    
    [Return]    ${Customer_PrimaryStore_Ecomm}