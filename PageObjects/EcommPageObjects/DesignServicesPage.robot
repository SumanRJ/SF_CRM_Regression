*** Settings ***
Documentation    All Objects Related To The Customer Account Overview Page Are Located Here
Library          SeleniumLibrary
Library          String

*** Variables ***

${Design_Services_Header}               xpath://*[@id="ext-gen44"]/body/div[1]/header/div[2]/div[2]/div/ul/li[4]/span
${Design_Services_Link}                 link:FREE DESIGN SERVICES
${Design_Appointment_Link}              link:Design Services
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
${Contractor_Name_TextField}            name:request.project.contractorName
${Contractor_Email_TextField}           name:request.project.contractorEmail
${Contractor_PhoneNumber_TextField}     name:request.project.contractorPhone
${Next_Month_Button}                    xpath=//button[@id='btnNext']


*** Keywords ***
    
Click On Design Services Header In The Ecomm Home Page
    #Click Element  //*[@id="ext-gen44"]/body/div[1]/header/div[2]/div[5]/div/a/img
    #Click Element    ${Design_Services_Header}
    #Click Link    href:https://staging-web-flooranddecor.demandware.net/s/floor-decor/contact-a-designer
    ${Design_Services_Nav_Header}    Get WebElement    ${Design_Services_Header}
    #${Design_Services_Nav_Header}    Get WebElement    ${Design_Services_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Design_Services_Nav_Header}

Click On Design Appointment
    Sleep    3 seconds
    Press Keys    None    RETURN
    ${Design_Services}    Get WebElement    ${Design_Appointment_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Design_Services}
    #Click Link    ${Design_Appointment_Link}
    
Go To The Schedule Design Appointment Page
    #Sleep    3 seconds
    #Press Keys    None    RETURN

    ${Cto_Connect_Close_Count} =  SeleniumLibrary.Get Element Count  //*[@id="ext-gen44"]/body/div[17]/div/button
    IF    ${Cto_Connect_Close_Count} == 1
        Click Element    //*[@id="ext-gen44"]/body/div[17]/div/button
    END
    ${counter} =  Convert To Integer    1
    FOR    ${counter}    IN RANGE    1    10
        ${Design_Image_Count} =  SeleniumLibrary.Get Element Count    xpath://*[@id="wrapper"]/div[${counter}]/a/div/picture/img
         IF    ${Design_Image_Count} == 1
              Click Element    xpath://*[@id="wrapper"]/div[${counter}]/a/div/picture/img
              Exit For Loop
         END
    END
    #${Sch_Appoint_Link}  Get WebElement    ${Schedule_Appointment_Link}
    #Execute Javascript    arguments[0].click();     ARGUMENTS    ${Sch_Appoint_Link}
    #Wait Until Element Is Enabled    ${Schedule_Appointment_Link}  timeout=9 seconds
    #Click Element    ${Schedule_Appointment_Link}
    #Wait For Condition    condition
    ${Appoint_Link}  Get WebElement    //*[@id="primary"]/section/div[2]/div/div[1]/a/picture/img
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Appoint_Link}
    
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
    [Arguments]  ${FirstName}
    Input Text     ${FirstName_Text}    ${FirstName}
    
 Enter Customer LastName
    [Arguments]  ${LastName}
    Input Text     ${LastName_Text}    ${LastName}

 Enter Customer Email
    [Arguments]  ${Email}
    Input Text     ${Email_Text}    ${Email}

 Enter Customer PhoneNumber
    [Arguments]  ${PhoneNumber}
    Input Text     ${PhoneNumber_Text}    ${PhoneNumber}
    
Select Customer Type As Homeowner
    ${Homeowner_RadioBtn}    Get WebElement    ${Ho_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Homeowner_RadioBtn}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails1.png

Select Customer Type As Pro
    #Scroll Element Into View    ${Marketing_OptIn_CheckBox}
    DesignServicesPage.Scroll To Element    ${P_Radio_Btn}
    ${Pro_RadioBtn}    Get WebElement    ${P_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_RadioBtn}

Select ProSubType And Enter The Company Name
    [Arguments]  ${ProSubType}  ${CompanyName}
    Select From List By Value    name:request.custProSubtype    ${ProSubType}
    Input Text    name:request.custCompanyName    ${CompanyName}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails1.png

Select Marketing Email OptIn Checkbox
    Select Checkbox    ${Marketing_OptIn_CheckBox}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails2.png

UnSelect Marketing Email OptIn Checkbox
    ${EmailOptIn}    Get WebElement    ${Marketing_OptIn_CheckBox}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${EmailOptIn}

    capture page screenshot  Ecomm_DesignServices_CustomerDetails2.png


Click Submit Button
    ${Next_Btn}    Get WebElement    id:step1NextBtn
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Next_Btn}
    
Click On Schedule By Date
    ${Schedule_By_Date_Button}    Get WebElement         id:by-date-tab
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Schedule_By_Date_Button}
    
    #Click Button    id:by-date-tab
Click On Schedule By Designer
    ${Schedule_By_Designer_Button}    Get WebElement         //*[@id="by-designer-tab"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Schedule_By_Designer_Button}

Click On InStore
    ${Schedule_By_Store_Button}    Get WebElement         id:in-store
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Schedule_By_Store_Button}
    
    #Click Button    id:in-store
    
Select Available Date From Calendar

    ${Bln_Available_Date_Not_Found} =  Convert To Boolean    True
    ${Current_Day} =  Evaluate    '{dt.day}'.format(dt=datetime.datetime.now())    modules=datetime
    ${Current_Day_Int} =  Convert To Integer    ${Current_Day}
    ${Next_Day_Int} =  Evaluate  ${Current_Day_Int} + 1

    WHILE  ${Bln_Available_Date_Not_Found}
        ${Available_Date_ID} =  Evaluate  'id:dsCalCellBtn' + '${Next_Day_Int}'
        ${Available_Date_Count} =  SeleniumLibrary.Get Element Count    ${Available_Date_ID}
        IF    ${Available_Date_Count} == 1
            ${Bln_Available_Date_Not_Found} =  Evaluate    1 == 2
        END
        ${Next_Day_Int} =  Evaluate    ${Next_Day_Int} + 1
    END
    ${Calendar_Date_Button}    Get WebElement    ${Available_Date_ID}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Calendar_Date_Button}

Select Available Time From Calendar
    #Wait Until Element Is Enabled    id:time-select    timeout=15 s
    Sleep    3 seconds
    Select From List By Index    id:time-select    1
    #${Select_Time}    Get WebElement         id:time-select
    #Execute Javascript    arguments[0].selectedIndex = 1;     ARGUMENTS    ${Select_Time}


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

Enter Contractor Name
    [Arguments]  ${Name}
    Press Keys    None    ESC
    Input Text    ${Contractor_Name_TextField}    ${Name}

Enter Contractor Email
    [Arguments]  ${Email}
    Input Text    ${Contractor_Email_TextField}    ${Email}

Enter Contractor Phone Number
    [Arguments]  ${PhoneNumber}
    Input Text    ${Contractor_PhoneNumber_TextField}    ${PhoneNumber}
    DesignServicesPage.Scroll To Element    ${Contractor_PhoneNumber_TextField}
    Capture Page Screenshot  Contractor_Details.png

Select The Designer For Design Appointment
    #${Select_Designer_List}    Get WebElement         //*[@id="designer-select"]
    #Execute Javascript    arguments[0].value = 'Susan Smith';     ARGUMENTS    ${Select_Designer_List}
    Sleep    3 s
    DesignServicesPage.Scroll To Element    xpath=//select[@id='designer-select']
    Select From List By Label     xpath=//select[@id='designer-select']  Susan Smith

Select The Date And Time For Design Appointment
    ${CalendarImage}    Get WebElement      //*[@id="calendarImage"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${CalendarImage}

    ${next_month_link}    Get WebElement      //*[@id="ui-datepicker-div"]/div/a[2]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${next_month_link}


    ${select_first_Date}    Get WebElement      //*[@id="ui-datepicker-div"]/table/tbody/tr[1]/td[5]/a
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${select_first_Date}

    Sleep    3 seconds
    Select From List By Index    id:select-time    1