*** Settings ***
Documentation     A resource file with reusable keywords.
...
...               The system specific keywords created here form our own
...               domain specific language. They utilize keywords provided
...               by the imported SeleniumLibrary.
Library           SeleniumLibrary
Resource          objects.robot

*** Variables ***
${SERVER}         localhost:7272
${DELAY}          0
${VALID USER}     demo
${VALID PASSWORD}    mode
${WELCOME URL}    http://${SERVER}/welcome.html
${ERROR URL}      http://${SERVER}/error.html
${LOGIN_URL}      https://staging-web-flooranddecor.demandware.net/s/floor-decor/account
${LOGIN_URL_SANDBOX}      https://aaqj-019.sandbox.us01.dx.commercecloud.salesforce.com/s/floor-decor/account
${LOGIN_URL_DEV}      https://storefront:***REMOVED_ECOMM_PASSWORD***@development-web-flooranddecor.demandware.net/s/floor-decor/account
${BROWSER}        Chrome

*** Keywords ***
Initialize Tests
    Log  Test
    Open Browser    ${LOGIN_URL_DEV}    ${BROWSER}    executable_path=C:\\WebDrivers\\chromedriver.exe
    Set Selenium Implicit Wait    30 seconds
    Maximize Browser Window
    Accept Cookies
    
End Tests
    Close Browser

Accept Cookies 
    ${present}=  Run Keyword And Return Status    Element Should Be Visible   ${ACCEPT_COOKIES}
    Run Keyword If    ${present}    Click Element  ${ACCEPT_COOKIES}
    
Login
    [Arguments]   ${username}=sathaiah.chippa@flooranddecor.com   ${password}=password
    Input Text   ${LOGIN_USERNAME_TEXTBOX}   ${username}
    Input Text   ${LOGIN_PASSWORD_TEXTBOX}   ${password}
    Click  ${LOGIN_LOGIN_BUTTON}
    
Logout
    Click  ${MY_ACCOUNT_BUTTON}
    Click  ${LOGOUT_BUTTON}
    Click  ${MY_ACCOUNT_BUTTON}
    Click  ${LOGIN_BUTTON}
    
Navigate to my projects page
    Click  ${PROJECTS_LINK}

Click
    [Arguments]   ${element}
    Click Element  ${element}
    Sleep  3s
    ${present}=  Run Keyword And Return Status    Element Should Be Visible   ${ACCEPT_COOKIES}
    Run Keyword If    ${present}    Click Element  ${ACCEPT_COOKIES}
    
Verify my projects page displayed for empty state
    Element Should Be Visible   ${LANDING_HEADER}
    Element Should Be Visible   ${LANDING_HEADER_CREATE_NEW}
    Element Should Be Visible   ${LANDING_PINNED_HEADER}
    Element Should Be Visible   ${LANDING_PINNED_MY_FAVORITES_HEADER} 
    Element Should Be Visible   ${LANDING_PINNED_MY_FAVORITES_SUB_HEADER} 
    Element Should Be Visible   ${LANDING_NO_FAVORITES}
    Element Should Be Visible   ${LANDING_NO_FAVORITES_SHOP_NOW}
    Element Should Be Visible   ${LANDING_ALL_HEADER}
    
Verify my projects page displayed for favorites only state
    Element Should Be Visible   ${LANDING_HEADER}
    Element Should Be Visible   ${LANDING_HEADER_CREATE_NEW}
    Element Should Be Visible   ${LANDING_PINNED_HEADER}
    Element Should Be Visible   ${LANDING_PINNED_MY_FAVORITES_HEADER} 
    Element Should Be Visible   ${LANDING_PINNED_MY_FAVORITES_SUB_HEADER} 
    Element Should Be Visible   ${LANDING_FAVORITES_ITEM}
    Element Should Be Visible   ${LANDING_ALL_HEADER}
    
    
    
