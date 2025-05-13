*** Settings ***
Documentation    All Objects Related To The Customer Account Overview Page Are Located Here
Library          SeleniumLibrary
Library          String
Resource         ../../Resources/Salesforce/SalesforceContactAPI_InternalDS.robot
Resource         ../../Resources/Salesforce/SalesforceContactAPI.robot

*** Variables ***

${Design_Services_Header}               xpath://*[@data-component='header/GlobalHeader']/div[2]/div[2]/div[1]/ul/li[4]/span  #//*[@id="ext-gen44"]/body/div[1]/header/div[2]/div[2]/div/ul/li[4]/span
${Design_Services_Link}                 link:FREE DESIGN SERVICES
${Design_Appointment_Link}              link:Design Services
${Schedule_Appointment_Link}            xpath://*[@id="wrapper"]/div[1]/a/div/picture/img
${Enter_Zipcode_City_State}             xpath://*[@placeholder="Enter your zip code, city or state"]
${Search_Button}                        xpath://*[@aria-label="search"]
${Select_Store}                         xpath://p[contains(text(),"Kennesaw")]
${DS_FirstName_Text}                    xpath://*[@id='firstName']
${DS_LastName_Text}                     xpath://*[@id='lastName']
${DS_Email_Text}                        xpath://*[@id='email']
${DS_PhoneNumber_Text}                  xpath://*[@placeholder='Enter your phone number']
${DS_ContactTime}                       xpath://span[contains(text(),'Morning')]
${DS_New_Ho_Radio_Btn}                      xpath://span[contains(text(),'Homeowner')]
${DS_New_P_Radio_Btn}                       xpath://*[@value='Pro']
${DS_Marketing_OptIn_CheckBox}          xpath://*[@id='getUpdates']
${Contractor_Name_TextField}            name:request.project.contractorName
${Contractor_Email_TextField}           name:request.project.contractorEmail
${Contractor_PhoneNumber_TextField}     name:request.project.contractorPhone
${Next_Month_Button}                    xpath=//button[@id='btnNext']
${Scheduling_Button}                    xpath://button[contains(text(),'NEXT: SCHEDULING')]
${AppointmentType_Button}               xpath://button[contains(text(),'NEXT: APPOINTMENT TYPE')]
${Designer_Dropdown}                    xpath://button/p[contains(text(),'Any available')]
${YourInformation_Button}               xpath://button[contains(text(),'NEXT: YOUR INFORMATION')]
${ScheduleAppointment_Button}           xpath://button[contains(text(),'SCHEDULE APPOINTMENT')]
${DS_InHomePhone_Option}                xpath://*[@id='inHomeServices']
${DS_ContractorFirstName_Text}          xpath://*[@id='firstName']
${DS_ContractorLastName_Text}           xpath://*[@id='lastName']
${DS_ContractorEmail}                   xpath://*[@id='email']
${DS_ContractorPhoneNumber}             xpath://*[@placeholder='Enter contractor phone number']
${DS_ContractorCompany}                 xpath://*[@id='company']
${DS_ProjectBudget}                     xpath://*[@id='budget']
#${DS_ProjectTimeline}                   xpath://*[@id='timeline-label']/../div/div/label/span[contains(text(), '${Project_Timeline}')]
${DS_ProjectRoom_Dropdown}              xpath://button/p[contains(text(), 'Select your project room')]
#${DS_ProjectRoom_Value}                 xpath://button/p[contains(text(), 'Select your project room')]/../../div/button[contains(text(), '${Project_Room}')]
${DS_ProjectArea}                       xpath://*[@id='room_1_area-label']/../div/label/span[contains(text(),'Countertop')]
${DS_ProductType}                       xpath://*[@id='interested_products-label']/../div/label/span[contains(text(),'Custom Countertops')]
*** Keywords ***

Click On Design Services Header In The Ecomm Home Page
    #Click Element    ${Design_Services_Header}
    #Click Link    href:https://staging-web-flooranddecor.demandware.net/s/floor-decor/contact-a-designer
    ${Design_Services_Nav_Header}    Get WebElement    ${Design_Services_Header}
    #${Design_Services_Nav_Header}    Get WebElement    ${Design_Services_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Design_Services_Nav_Header}

Click On Design Appointment
    Press Keys   NONE   ESC
    ${Design_Services}    Get WebElement    ${Design_Appointment_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Design_Services}
    #Click Link    ${Design_Appointment_Link}

Go To The Schedule Design Appointment Page
    Sleep    5 s
    Press Keys  NONE   ESC
    Click Element    //*[@id="wrapper"]/div[1]/div[1]/div[2]/a

Click To Enter Zipcode City Or State
    Click Element    ${Enter_Zipcode_City_State}


Enter The Zipcode Of the Store For Design Appointment
    Input Text    ${Enter_Zipcode_City_State}    30152

Click The Search Button
    ${Search_Button}    Get WebElement    ${Search_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Search_Button}

Select The Store From The Search Results
    ${Store}    Get WebElement    ${Select_Store}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Store}

Click On Appointment Type Button
    ${AppointmentType_Button}    Get WebElement    ${AppointmentType_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${AppointmentType_Button}

Click On Scheduling Button
    ${Scheduling_Button}    Get WebElement    ${Scheduling_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Scheduling_Button}
    
Select Designer
    ${Designer_Dropdown}    Get WebElement    ${Designer_Dropdown}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Designer_Dropdown}
    Sleep    5 seconds
    ${Designer_Name}    Get WebElement    //*[contains(text(),'Celeste Ousley')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Designer_Name}

 Enter Customer FirstName
    [Arguments]  ${FirstName}
    Input Text     ${DS_FirstName_Text}    ${FirstName}

 Enter Customer LastName
    [Arguments]  ${LastName}
    Input Text     ${DS_LastName_Text}    ${LastName}

 Enter Customer Email
    [Arguments]  ${Email}
    Input Text     ${DS_Email_Text}    ${Email}

 Enter Customer PhoneNumber
    [Arguments]  ${PhoneNumber}
    Wait Until Element Is Visible    ${DS_PhoneNumber_Text}
    Click Element    ${DS_PhoneNumber_Text}
    Input Text     ${DS_PhoneNumber_Text}    ${PhoneNumber}

Select Contact Time
    Click Element    ${DS_ContactTime}

Select Customer Type As Homeowner
    ${Homeowner_RadioBtn}    Get WebElement    ${DS_New_Ho_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Homeowner_RadioBtn}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails1.png

Select Customer Type As Pro
    NewDesignServicesPage.Scroll To Element    ${DS_New_P_Radio_Btn}
    ${Pro_RadioBtn}    Get WebElement    ${DS_New_P_Radio_Btn}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_RadioBtn}

Select ProSubType And Enter The Company Name
    [Arguments]  ${Pro_Sub_Type_MenuOption}  ${CompanyName}
    Sleep    5 s
    ${Pro_SubType_Select_Option}    Get WebElement    //button/p[contains(text(),'Select your PRO type')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_SubType_Select_Option}
    Sleep    5 seconds
    Log  ${Pro_Sub_Type_MenuOption}
    ${Pro_SubType_Option1}    Get WebElement    //button[contains(text(),'${Pro_Sub_Type_MenuOption}')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_SubType_Option1}

    Input Text    //*[@id='customerCompanyName']    ${CompanyName}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails1.png

Select Appointment Type As InHomePhone
    ${InHomePhone_Checkbox}    Get WebElement    ${DS_InHomePhone_Option}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${InHomePhone_Checkbox}

Select Marketing Email OptIn Checkbox
    Select Checkbox    ${DS_Marketing_OptIn_CheckBox}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails2.png

UnSelect Marketing Email OptIn Checkbox
    ${EmailOptIn}    Get WebElement    ${DS_Marketing_OptIn_CheckBox}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${EmailOptIn}

    capture page screenshot  Ecomm_DesignServices_CustomerDetails2.png


Click Submit Button
    ${Schedule_Appointment_Button}     Get WebElement    ${ScheduleAppointment_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Schedule_Appointment_Button}
    Sleep    10 seconds
    Capture Page Screenshot     ConfirmationPage.png


Click On InHome
    ${Schedule_By_Store_Button}    Get WebElement         id:in-store
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Schedule_By_Store_Button}

    #Click Button    id:in-store

Select Available Date From Calendar
    ${Bln_Available_Date_Not_Found} =  Convert To Boolean    True
    ${Current_Day} =  Evaluate    '{dt.day}'.format(dt=datetime.datetime.now())    modules=datetime
    Log    ${Current_Day}
    ${Current_Day_Int} =  Convert To Integer    ${Current_Day}
    ${Next_Day_Int} =  Evaluate  ${Current_Day_Int} + 1

    WHILE  ${Bln_Available_Date_Not_Found}
        ${Available_Date_ID} =  Evaluate  '${Next_Day_Int}'
        ${Available_Date_Count} =  SeleniumLibrary.Get Element Count    ${Available_Date_ID}
        IF    ${Available_Date_Count} == 1
            ${Bln_Available_Date_Not_Found} =  Evaluate    1 == 2
        END
        ${Next_Day_Int} =  Evaluate    ${Next_Day_Int} + 1
    END
    ${Calendar_Date_Button}    Get WebElement    ${Available_Date_ID}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Calendar_Date_Button}

Select Available Time From Calendar
    TRY
       Click Element    //*[@id="app-main"]/div/div/div/div[3]/div[2]/form/div[2]/div[2]/div[2]/div[2]/button[1]/p
    EXCEPT
       Log  Click on other time options
    END
    ${Option1_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'4:00')]
    IF    ${Option1_Count} == 1
         Click Element    //button/p[contains(text(),'4:00')]
         Return From Keyword
    END
    ${Option1_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'8:00')]
    IF    ${Option1_Count} == 1
         Click Element    //button/p[contains(text(),'8:00')]
         Return From Keyword
    END
    ${Option2_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'9:00')]
    IF    ${Option2_Count} == 1
         Click Element    //button/p[contains(text(),'9:00')]
         Return From Keyword
    END
    ${Option3_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'10:00')]
    IF    ${Option3_Count} == 1
         Click Element    //button/p[contains(text(),'10:00')]
         Return From Keyword
    END
    ${Option4_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'11:00')]
    IF    ${Option4_Count} == 1
         Click Element    //button/p[contains(text(),'11:00')]
         Return From Keyword
    END
    ${Option5_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'12:00')]
    IF    ${Option5_Count} == 1
         Click Element    //button/p[contains(text(),'12:00')]
         Return From Keyword
    END
    ${Option6_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'8:15')]
    IF    ${Option6_Count} == 1
         Click Element    //button/p[contains(text(),'8:15')]
         Return From Keyword
    END
    ${Option7_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'9:15')]
    IF    ${Option7_Count} == 1
         Click Element    //button/p[contains(text(),'9:15')]
         Return From Keyword
    END
        ${Option8_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'7:15')]
    IF    ${Option8_Count} == 1
         Click Element    //button/p[contains(text(),'7:15')]
         Return From Keyword
    END
        ${Option9_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'7:00')]
    IF    ${Option9_Count} == 1
         Click Element    //button/p[contains(text(),'7:00')]
         Return From Keyword
    END
        ${Option8_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'5:00')]
    IF    ${Option8_Count} == 1
         Click Element    //button/p[contains(text(),'5:00')]
         Return From Keyword
    END
        ${Option9_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'1:00')]
    IF    ${Option9_Count} == 1
         Click Element    //button/p[contains(text(),'1:00')]
         Return From Keyword
    END
        ${Option8_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'2:00')]
    IF    ${Option8_Count} == 1
         Click Element    //button/p[contains(text(),'2:00')]
         Return From Keyword
    END
        ${Option9_Count} =  SeleniumLibrary.Get Element Count    //button/p[contains(text(),'3:00')]
    IF    ${Option9_Count} == 1
         Click Element    //button/p[contains(text(),'3:00')]
         Return From Keyword
    END



Click On Your Confirmation Button
    ${Your_Infirmation_Button}    Get WebElement         ${YourInformation_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Your_Infirmation_Button}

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
    Scroll To Element    ${Contractor_PhoneNumber_TextField}
    Capture Page Screenshot  Contractor_Details.png

Select The Designer For Design Appointment
    ${Select_Designer_List}    Get WebElement         //*[@id="designer-select"]
    Execute Javascript    arguments[0].value = 'Susan Smith';     ARGUMENTS    ${Select_Designer_List}
    Sleep    10 s
#    DesignServicesPage.Scroll To Element    xpath=//select[@id='designer-select']/../div/div[1]
#    Select From List By Value     xpath=//select[@id='designer-select']/../div/div[1]       string:Celeste Ousley
#    Click Element   xpath=//select[@id='designer-select']/../div/div[1]
#    Click Element   xpath=//select[@id='designer-select']/../div/div[2]/div[2]/div[2]

Select The Date And Time For Design Appointment
    ${CalendarImage}    Get WebElement      //*[@id="calendarImage"]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${CalendarImage}
    
#    Click Element    //*[@id="calendarImage"]

#    ${next_month_link}    Get WebElement      //*[@id="ui-datepicker-div"]/div/a[2]/span
#    Execute Javascript    arguments[0].click();     ARGUMENTS    ${next_month_link}

#    Click Element    //*[@id="ui-datepicker-div"]/div/a[2]/span

#    ${select_first_Date}    Get WebElement      //*[@id="ui-datepicker-div"]/table/tbody/tr[1]/td[5]/a
#    Execute Javascript    arguments[0].click();     ARGUMENTS    ${select_first_Date}
    
    Click Element    //*[@id="ui-datepicker-div"]/table/tbody/tr[1]/td[5]/a
    Sleep    3 seconds
    Select From List By Index   //span[text()='Select Time']    1

Get Appointment ID And Customer Request ID
    [Arguments]    ${Customer_Number}
    Get The Salesforce Authorization Token
    ${SF_Query_URL} =  set variable            https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/
    ${SF_DesignAppointment_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Name, Appointment_ID__c, Request_ID__c FROM  Design_Appointment__c  WHERE  Customer__r.CUSTOMERNUMBER__c='${Customer_Number}'
    ${GET_SF_DesignAppointment_Response} =  Get  url=${SF_Query_URL}  params=${SF_DesignAppointment_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_DesignAppointment_Response}
    ${Customer_DesignAppointmentID_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Appointment_ID__c"]}
    log  ${Customer_DesignAppointmentID_SF}
    ${Customer_RequestID_SF} =  set variable  ${GET_SF_DesignAppointment_Response.json()['records'][0]["Request_ID__c"]}
    log  ${Customer_RequestID_SF}
    ${Reschedule_Cancel_Appointment_Link} =  set variable  ${ECOMM_URL}?appointmentId=${Customer_DesignAppointmentID_SF}&id=${Customer_RequestID_SF}
    log  ${Reschedule_Cancel_Appointment_Link}
    set suite variable  ${GET_SF_DesignAppointment_Response}
    Set Suite Variable    ${Customer_DesignAppointmentID_SF}
    Set Suite Variable    ${Customer_RequestID_SF}
    Set Suite Variable    ${Reschedule_Cancel_Appointment_Link}
    set global variable  ${SF_Query_URL}

Launch Reschedule Appointment Link
    ${Reschedule_Cancel_Appointment_Link} =  set variable  ${ECOMM_URL}?appointmentId=${Customer_DesignAppointmentID_SF}&id=${Customer_RequestID_SF}
    log  ${Reschedule_Cancel_Appointment_Link}
    Set Suite Variable    ${Reschedule_Cancel_Appointment_Link}
    IF    '${ROBOT_CI}' == 'True'
        OPEN BROWSER  ${Reschedule_Cancel_Appointment_Link}  ${BROWSER}    options=add_argument("--disable-gpu"); add_argument("window-size=1920,1080"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_experimental_option('excludeSwitches', ['enable-logging'])
    ELSE
        OPEN BROWSER  ${Reschedule_Cancel_Appointment_Link}  ${BROWSER}    options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_experimental_option('excludeSwitches', ['enable-logging'])
        MAXIMIZE BROWSER WINDOW
    END
    Capture Page Screenshot     Reschedule_Link.png
    Sleep    10 s
    
Cancel Appointment Through The Link
    Select Cancel Appointment Link
    Select Cancel Reason
    Click Element    //button[text()='Cancel Appointment']
    Capture Cancellation Confirmation Message

Select Cancel Appointment Link
    ${CancelLink}    Get WebElement      //button[text()='Cancel the appointment']
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${CancelLink}

Select Cancel Reason
    ${Cancel_Reason_Dropdown}    Get WebElement         //button/p[contains(text(),'Select your cancellation reason')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Cancel_Reason_Dropdown}
    Sleep    5 s
    ${Cancel_Reason}    Get WebElement         //button[contains(text(),'Already purchased')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Cancel_Reason}

Capture Cancellation Confirmation Message
    ${Cancellation_Confirmation_Message}    Get WebElement    //*[contains(text(), 'YOUR APPOINTMENT HAS BEEN CANCELED')]
    Wait Until Page Contains Element   ${Cancellation_Confirmation_Message}
    capture page screenshot  Ecomm_DesignServices_CustomerDetails2.png
    Wait Until Page Contains Element    //button[text()='SCHEDULE FREE APPOINTMENT']
    Wait Until Page Contains Element    //a[text()='BACK TO DESIGN SERVICES']

Select Reschedule Appointment
    Select Reschedule Appointment Link

Select Reschedule Appointment Link
    ${RescheduleLink}    Get WebElement      //button[text()='Reschedule the appointment']
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${RescheduleLink}
    Click Element    //button[text()='Reschedule Appointment']

Add Contractor Details
    [Arguments]     ${Contractor_Data_Dict}
    Input Text     ${DS_ContractorFirstName_Text}    ${Contractor_Data_Dict['FirstName']}
    Input Text     ${DS_ContractorLastName_Text}    ${Contractor_Data_Dict['LastName']}
    Input Text     ${DS_ContractorEmail}    ${Contractor_Data_Dict['Email']}
    Input Text     ${DS_ContractorPhoneNumber}    ${Contractor_Data_Dict['PhoneNumber']}
    Input Text     ${DS_ContractorCompany}   ${Contractor_Data_Dict['CompanyName']}

Click On Save Button
    Sleep    3 s
    ${Save_Button}     Get WebElement    //button[contains(text(),'Save')]
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Save_Button}
    Sleep    10 seconds
    Capture Page Screenshot     ConfirmationPageWithContractor.png

Add Project Details
    [Arguments]     ${Project_Budget}
    Input Text     ${DS_ProjectBudget}    ${Project_Budget}
    Click Element   ${DS_ProjectTimeline}
    Click Element   ${DS_ProjectRoom_Dropdown}
    Click Element   ${DS_ProjectRoom_Value}
    Click Element   ${DS_ProjectArea}
    Click Element   ${DS_ProductType}