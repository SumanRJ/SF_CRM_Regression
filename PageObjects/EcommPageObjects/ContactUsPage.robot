*** Settings ***
Documentation    All Objects Related To The Contact Us Page Are Located Here
Library               SeleniumLibrary

*** Variables ***
${ContactForm_Customer_FirstName_Text}                   id=dwfrm_contactus_firstname
${ContactForm_Customer_LastName_Text}                    id=dwfrm_contactus_lastname
${Reason_Contact_ListObj}                                id=dwfrm_contactus_myquestion
${ContactForm_Customer_PhoneNumber_Text}                 id=dwfrm_contactus_phone
${ContactForm_Customer_Email_Text}                       id=dwfrm_contactus_email
${ContactForm_Customer_Subject_Text}                     id=dwfrm_contactus_subject
${ContactForm_Customer_Comments_Text}                    id=dwfrm_contactus_comment
${Contact_Form_Submit_Button}                            //*[@id="dwfrm_contactus"]/div[11]/button
${Invalid_Address_Button}                                //*[@id="dwfrm_contactus"]/div[11]/button

*** Keywords ***
Enter Customer First Name On Contact Form
    [Arguments]  ${Cust_First_Name_Ecomm}
    Input Text    ${ContactForm_Customer_FirstName_Text}    ${Cust_First_Name_Ecomm}

Enter Customer Last Name On Contact Form
    [Arguments]  ${Cust_Last_Name_Ecomm}
    Input Text    ${ContactForm_Customer_LastName_Text}    ${Cust_Last_Name_Ecomm}

Enter Reason For Contact On Contact Form
    [Arguments]  ${Reason}
    Sleep    3 s
    ${Reason_Contact_List}    Get WebElement         ${Reason_Contact_ListObj}
    Execute Javascript    arguments[0].value = '${Reason}';     ARGUMENTS    ${Reason_Contact_List}

Enter Customer Email On Contact Form
    [Arguments]  ${Cust_Email_Id_Ecomm}
    Input Text    ${ContactForm_Customer_Email_Text}    ${Cust_Email_Id_Ecomm}

Enter Subject On Contact Form
    [Arguments]  ${Subject}
    Input Text    ${ContactForm_Customer_Subject_Text}    ${Subject}

Enter Comments On Contact Form
    [Arguments]  ${Comments}
    Input Text    ${ContactForm_Customer_Comments_Text}    ${Comments}

Enter Customer PhoneNumber On Contact Form
    [Arguments]  ${Cust_PhoneNumber_Ecomm}
    Input Text    ${ContactForm_Customer_PhoneNumber_Text}    ${Cust_PhoneNumber_Ecomm}

Click Submit Button On Contact Form
    ${Submit_Button}    Get WebElement    ${Contact_Form_Submit_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Submit_Button}

Verify Contact Successfully Submitted
    Wait Until Page Contains    text=Request Submitted   timeout=15 seconds