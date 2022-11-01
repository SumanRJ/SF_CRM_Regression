*** Settings ***
Documentation    All Objects Related To The Salesforce Login Page Are Located Here
Library          SeleniumLibrary

*** Variables ***
${Salesforce_Username_Text}             id:username
${Salesforce_Password_Text}             id:password
${Salesforce_Login_Button}              id:Login
${Salesforce_Console_Switch_Button}     id:tsidButton
${Salesforce_Sales_Link}                link:Sales





*** Keywords ***
Open Chrome And Navigate To The Salesforce Dev Site
    OPEN BROWSER  ${Dev_Salesforce_URL}  ${BROWSER}  alias=MY_CHROME  	options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation")
    MAXIMIZE BROWSER WINDOW
    page should contain  Username

Enter UserName
    input text  ${Salesforce_Username_Text}  ${SF_USERNAME}

Enter Password
    input password  ${Salesforce_Password_Text}  ${SF_PASSWORD}

Click On Login
    click element  ${Salesforce_Login_Button}

Check Salesforce Classic Page Is Displayed
    wait until page contains  Switch to Lightning Experience  timeout=20 seconds

Click On Sales Console
    ${console} =  get text  ${Salesforce_Console_Switch_Button}
    log  ${console}
    ${is_sales_displayed} =  evaluate  '${console}' == 'Sales'
    IF  ${is_sales_displayed} == False
        click element  ${Salesforce_Console_Switch_Button}
        click link  ${Salesforce_Sales_Link}
        wait for condition  return document.getElementById("tsidLabel").innerHTML == "Sales"
    END