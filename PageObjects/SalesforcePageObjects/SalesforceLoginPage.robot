*** Settings ***
Documentation    All Objects Related To The Salesforce Login Page Are Located Here
Library          SeleniumLibrary
Resource         ../../Resources/FD_Global_Environment_Variables.robot

*** Variables ***
${Salesforce_Username_Text}             id:username
${Salesforce_Password_Text}             id:password
${Salesforce_Login_Button}              id:Login
${Salesforce_Console_Switch_Button}     id:tsidButton
${Salesforce_Sales_Link}                link:Sales
${Dev_Salesforce_URL}                   https://flooranddecor--devint.sandbox.my.salesforce.com/
${ROBOT_CI}                             False



*** Keywords ***
Open Chrome And Navigate To The Salesforce Dev Site

    IF    '${ROBOT_CI}' == 'True'
        OPEN BROWSER  ${Salesforce_UI_URL_FD}  ${BROWSER}    options=add_argument("--headless"); add_argument("--disable-gpu"); add_argument("window-size=1920,1080"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_argument("--ignore-ssl-errors=yes"); add_argument("--allow-insecure-localhost"); add_experimental_option('excludeSwitches', ['enable-logging'])
    ELSE
        OPEN BROWSER  ${Salesforce_UI_URL_FD}  ${BROWSER}    options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_experimental_option('excludeSwitches', ['enable-logging'])
    END
    MAXIMIZE BROWSER WINDOW
    page should contain  Username
    Set Selenium Implicit Wait    15 s

Enter Devint SF UserName
    [Arguments]  ${Username}
    Input Text  ${Salesforce_Username_Text}  ${Username}

Enter Devint SF Password
    [Arguments]  ${SF_PASSWORD}
    input text  ${Salesforce_Password_Text}  ${SF_PASSWORD}

Click On Devint SF Login
    click element  ${Salesforce_Login_Button}

Check Salesforce Classic Page Is Displayed

    TRY
        wait until page contains  Switch to Lightning Experience  timeout=12 seconds
    EXCEPT
        Click Element    xpath=//button/div/span/div/span
        Sleep     3 s
        Click Link    link=Switch to Salesforce Classic
        wait until page contains  Switch to Lightning Experience  timeout=12 seconds
    FINALLY
        Log  Salesforce In Classic Mode
    END

Click On Sales Console
    ${console} =  get text  ${Salesforce_Console_Switch_Button}
    log  ${console}
    ${is_sales_displayed} =  evaluate  '${console}' == 'Sales'
    IF  ${is_sales_displayed} == False
        click element  ${Salesforce_Console_Switch_Button}
        click link  ${Salesforce_Sales_Link}
        wait for condition  return document.getElementById("tsidLabel").innerHTML == "Sales"
    END

