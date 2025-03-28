*** Settings ***
Documentation    All Objects Related To The Salesforce Contact Details Page Are Located Here
Library          SeleniumLibrary
Library          String

*** Variables ***
${Salesforce_Contact_Search_Text}              id:phSearchInput
${Salesforce_Contact_Search_Button}            id:phSearchButton
${Salesforce_Contact_CustType_Text}            xpath://*[@id="00N29000001r9yz_ileinner"]
${Salesforce_Contact_CustName_Text}            id:con2_ileinner
${Salesforce_Contact_Email_Text}               xpath://*[@id="con15_ileinner"]/a
${Salesforce_Contact_CustNumber_Text}          xpath://*[@id="00Nj0000008GU6o_ileinner"]
${Salesforce_Contact_ProChecked_Checkbox}      xpath://*[@id="00Nj000000BBKnL_chkbox"]
${Salesforce_Contact_EcommID_Text}             xpath://*[@id="00N0a00000ChnnD_ileinner"]
${Salesforce_Contact_CustOriginCreation_Text}  xpath://*[@id="00N0a00000ChjVK_ileinner"]
${Salesforce_Contact_Communications_Preferences_Link}  link:Communication Preferences Help
${Salesforce_Contact_EmailOptIn_Checkbox}       xpath://*[@id="00N29000002SVC3_chkbox"]
${Salesforce_User_Navbar}                       xpath://*[@id="userNavLabel"]
${Salesforce_User_Logout}                       link:Logout


*** Keywords ***

Enter Customer Number In Search
    input text  ${Salesforce_Contact_Search_Text}  ${Customer_Number_Ecomm}

Enter Customer Number Or Email In Search
    [Arguments]  ${Customer_ID_Email}
    input text  ${Salesforce_Contact_Search_Text}  ${Customer_ID_Email}

Click Search Button
    Sleep     3 s
    click button  ${Salesforce_Contact_Search_Button}

Click On The Contact Link
    [Arguments]  ${Cust_Name_Ecomm}
    TRY
       click link  link:${Cust_Name_Ecomm} 
    EXCEPT
       Sleep    5 s
       Click Element    xpath=//input[@id='secondSearchButton']
       Sleep    3 s
       click link  link:${Cust_Name_Ecomm}
    END
    

Click On C2P Enroll Link
    Click Element    xpath=//input[@name='confirm2pay_enroll']
    Sleep    5 s

Click On Opportunities Link On Contact Page
    Click Element    xpath=//a[13]/span

Click On The Opportunity Name Link
    Click Element    xpath=//div[17]/div/div/div[2]/table/tbody/tr[2]/th/a


Click On Confirm2Pay CheckBox
    Run Keyword And Continue On Failure    Page Should Contain    By marking this Contact as eligible for Confirm2Pay, your store is accepting any fraud or chargeback risk related to this Contact using Confirm2Pay
    Click Element  xpath=//label/span
    
Verify C2P Enrollemnt Error Message
    Run Keyword And Continue On Failure    Page Should Contain    Unable to enroll - This customer is not eligible for Confirm2Pay. If you have any questions, please email C2P@flooranddecor.com
    Close Window
    Switch Window  Main

Click On Submit Button To Enroll Confirm To Pay
    Click Element    xpath=//button[@type='Submit']

Get Customer Details In View
    Scroll Element Into View  ${Salesforce_Contact_CustType_Text}
    Capture Page Screenshot  Salesforce_Customer_Details.png
    Close Window

Get Customer Name And Verify Value Matches With The Ecomm
    ${Customer_Name_Salesforce} =  get text  ${Salesforce_Contact_CustName_Text}
    log  ${Customer_Name_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_Name_Salesforce}' == '${Cust_Name_Ecomm}'

Get Customer Email And Verify Value Matches With The Ecomm
    ${Customer_Email_Salesforce} =  get text  ${Salesforce_Contact_Email_Text}
    log  ${Customer_Email_Salesforce}
    ${Customer_Email_Salesforce} =  strip string  ${Customer_Email_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_Email_Salesforce}' == '${Cust_Email_Id_Ecomm}'

Get Customer Number And Verify Value Matches With The Ecomm
    ${Customer_Number_Salesforce} =   get text  ${Salesforce_Contact_CustNumber_Text}
    log  ${Customer_Number_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  ${Customer_Number_Salesforce} == ${Customer_Number_Ecomm}


Get Customer Type And Verify Value Matches With The Ecomm
    ${Customer_Type_Salesforce} =  get text  ${Salesforce_Contact_CustType_Text}
    log  ${Customer_Type_Salesforce}
    ${Customer_Type_Salesforce_Lower} =  CONVERT TO LOWER CASE  ${Customer_Type_Salesforce}
    ${Cust_CustType_Ecomm_Lower} =  CONVERT TO LOWER CASE  ${Cust_CustType_Ecomm}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_Type_Salesforce_Lower}' == '${Cust_CustType_Ecomm_Lower}'


Get IsPro For HO Customer And Verify Value Is Not Checked
    ${Pro_Checked_For_HO_Customer_In_Salesforce} =  get element attribute  ${Salesforce_Contact_ProChecked_Checkbox}  attribute=title
    log  ${Pro_Checked_For_HO_Customer_In_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Pro_Checked_For_HO_Customer_In_Salesforce}' == 'Not Checked'

Get IsPro For Pro Customer And Verify Value Is Checked
    ${Pro_Checked_For_Pro_Customer_In_Salesforce} =  get element attribute  ${Salesforce_Contact_ProChecked_Checkbox}  attribute=title
    log  ${Pro_Checked_For_Pro_Customer_In_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Pro_Checked_For_Pro_Customer_In_Salesforce}' == 'Checked'

Get Customer EcommID Detail In View
    Scroll Element Into View  ${Salesforce_Contact_EcommID_Text}
    Capture Page Screenshot  Salesforce_Customer_Ecomm_Details.png

Get Customer EcommID And Verify Value Matches With CRM
    ${Customer_Ecommid_Salesforce} =  get text  ${Salesforce_Contact_EcommID_Text}
    log  ${Customer_Ecommid_Salesforce}
    ${Customer_Ecommid_Salesforce} =  STRIP STRING  ${Customer_Ecommid_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_Ecommid_Salesforce}' == '${Customer_EcommId_CRM}'

Get Origin System In View
    Scroll Element Into View  ${Salesforce_Contact_CustOriginCreation_Text}
    Capture Page Screenshot  Salesforce_Customer_Origin_Details.png

Get Origin System And Verify Value IS Website Account Creation
    ${Customer_Originsystem_Salesforce} =  get text  ${Salesforce_Contact_CustOriginCreation_Text}
    log  ${Customer_Originsystem_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Customer_Originsystem_Salesforce}' == 'Website - Account Creation'

Get Customer Communication Preferences Detail In View
    Scroll Element Into View  ${Salesforce_Contact_Communications_Preferences_Link}
    Capture Page Screenshot  Salesforce_Customer_CommunicationPreferences.png

Get Customer Email Opt In Value And Verify The Value Is Checked
    ${Contact_Communication_Preferences_Link} =  Catenate	    SEPARATOR='s${SPACE}  ${Cust_Name_Ecomm}  Preferences
    Log  ${Contact_Communication_Preferences_Link}
    click link  link:${Contact_Communication_Preferences_Link}
    ${Email_Opt_In_Checked_For_Customer_In_Salesforce} =  get element attribute  ${Salesforce_Contact_EmailOptIn_Checkbox}  attribute=title
    log  ${Email_Opt_In_Checked_For_Customer_In_Salesforce}
    RUN KEYWORD AND CONTINUE ON FAILURE  should be true  '${Email_Opt_In_Checked_For_Customer_In_Salesforce}' == 'Checked'
    Capture Page Screenshot  Salesforce_Customer_EmailOptIn.png
    Go Back

Click On The User Profile
    click element  ${Salesforce_User_Navbar}

Click The Logout Link
    click link  ${Salesforce_User_Logout}

Verify Salesforce Login Page Is Displayed
    page should contain  Username