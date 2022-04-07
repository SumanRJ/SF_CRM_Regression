*** Settings ***
Documentation    All Objects Related To The Ecomm Home Page Are Located Here
Library               SeleniumLibrary

*** Variables ***
${Accept_Cookies_Button}                xpath://*[@id="onetrust-accept-btn-handler"]
${Catalog_Close_Button}                 xpath:/html/body/div[10]/div/button

*** Keywords ***
Open The Ecomm App On The Chrome Browser
    OPEN BROWSER  ${ECOMM_URL}  ${BROWSER}  alias=MY_CHROME  options=add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation")
    MAXIMIZE BROWSER WINDOW

Click Accept Cookies On The Ecomm Site

    ${Accept_Cookie_Count} =  get element count  ${Accept_Cookies_Button}

    #${Accept_Cookies} =  Get WebElement  ${Accept_Cookies_Button}
    Run Keyword If    ${Accept_Cookie_Count} == 1
                      ...   click element  ${Accept_Cookies_Button}


Close The Catalog Popup

    ${Catalog_Close_Count} =  get element count  ${Catalog_Close_Button}
    #${Catalog_Close} =  get webelement  ${Catalog_Close_Button}
    Run Keyword If  ${Catalog_Close_Count} == 1
                      ...   click element  ${Catalog_Close_Button}



