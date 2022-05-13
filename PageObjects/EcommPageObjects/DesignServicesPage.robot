*** Settings ***
Documentation    All Objects Related To The Customer Account Overview Page Are Located Here
Library          SeleniumLibrary
Library          String

*** Variables ***

${Design_Services_Header}               xpath://*[@id="main-nav-free-design-services"]
${Design_Appointment_Link}              link:Design Appointment
${Schedule_Appointment_Link}            xpath://*[@id="wrapper"]/div[1]/a/div/picture/img
${Store_Picker_Button}                  xpath://*[@id="dsStorePicker"]/button
${Zipcode_Text}                         //*[@id="dsStorePicker"]/div[2]/input
${Search_Zipcode_Button}                xpath://*[@id="dsStorePicker"]/div[2]/div[2]/button
${First_Store_Link}                     //*[@id="dsStorePicker"]/div[2]/div[3]/div/div[2]/div[1]/h4
${FirstName_Text}                       name:request.custFirstName
${LastName_Text}                        name:request.custLastName
${Email_Text}                           name:request.custEmail
${PhoneNumber_Text}                     name:request.custPhone
${Ho_Radio_Btn}                         //*[@id="homeowner"]
${P_Radio_Btn}                          //*[@id="pro"]
${Marketing_OptIn_CheckBox}             id:ds-optin-checkbox


*** Keywords ***
    
Click On Design Services Header In The Ecomm Home Page
    Click Element    ${Design_Services_Header}
    #${Design_Services_H}    Get WebElement    ${Design_Services_Header}
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${Design_Services_H}

Click On Design Appointment
    Click Link    ${Design_Appointment_Link}
    
Go To The Schedule Design Appointment Page
    Click Element    ${Schedule_Appointment_Link}
    
Click On Store Picker Button
    Click Button    ${Store_Picker_Button}

Enter The Zipcode Of the Store For Design Appointment
    Input Text    ${Zipcode_Text}    30152
    
Click The Search Button
    ${Search_Button}    Get WebElement    ${Search_Zipcode_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Search_Button}
    
Select The First Store From The Search Results
    ${Store_Link}    Get WebElement    ${First_Store_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Store_Link}
    
 Enter Customer FirstName
    Input Text     ${FirstName_Text}    ${Cust_First_Name_Ecomm}
    
 Enter Customer LastName
    Input Text     ${LastName_Text}    ${Cust_Last_Name_Ecomm}    

 Enter Customer Email
    Input Text     ${Email_Text}    ${Cust_Email_Id_Ecomm}    

 Enter Customer PhoneNumber
    Input Text     ${PhoneNumber_Text}    ${Cust_PhoneNumber_Ecomm}
    
Select Customer Type As Homeowner
    ${Homeowner_RadioBtn}    Get WebElement    ${Ho_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Homeowner_RadioBtn}

Select Customer Type As Pro
    #Scroll Element Into View    ${Marketing_OptIn_CheckBox}
    DesignServicesPage.Scroll To Element    ${P_Radio_Btn}
    ${Pro_RadioBtn}    Get WebElement    ${P_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_RadioBtn}

Select ProSubType And Enter The Company Name
    Select From List By Value    name:request.custProSubtype    ${Cust_Pro_SubType}
    Input Text    name:request.custCompanyName    ${Cust_CompanyName}
    
Select Marketing Email OptIn Checkbox
    Select Checkbox    ${Marketing_OptIn_CheckBox}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails.png


Click Submit Button
    ${Next_Btn}    Get WebElement    id:step1NextBtn
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Next_Btn}
    
Click On Schedule By Date
    ${Schedule_By_Date_Button}    Get WebElement         id:by-date-tab
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Schedule_By_Date_Button}
    
    #Click Button    id:by-date-tab

Click On InStore
    ${Schedule_By_Store_Button}    Get WebElement         id:in-store
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Schedule_By_Store_Button}
    
    #Click Button    id:in-store
    
Select Available Date From Calendar
    ${Calendar_Date_Button}    Get WebElement    id:dsCalCellBtn24
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Calendar_Date_Button}

Select Available Time From Calendar
    Wait Until Element Is Enabled    id:time-select    timeout=15 s   
    Select From List By Index    id:time-select    1

Click Submit To Confirm The Time
     ${Confirm_Time_Button}    Get WebElement         id:ds-cal-submit-btn
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Confirm_Time_Button}
    
Click Next To Navigate To Project Details
    ${Project_Details_Button}    Get WebElement     id:calNextBtn
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Project_Details_Button}

Click Next To Confirm The Details
    ${Confirm_Details_Button}    Get WebElement     id:step3NextBtn
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Confirm_Details_Button}
 
Click On Confirm And Submit To Confirm The Appointment
    ${Confirm_Submit_Button}    Get WebElement      xpath://*[@id="ds-step-body-4"]/div/div[2]/button[2]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Confirm_Submit_Button}
    
Scroll To Element
    [Arguments]    ${locator}
    ${x}=        Get Horizontal Position  ${locator}
    ${y}=        Get Vertical Position    ${locator}
    Execute Javascript  window.scrollTo(${x}, ${y})
