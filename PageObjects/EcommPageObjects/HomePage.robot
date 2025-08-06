*** Settings ***
Documentation    All Objects Related To The Ecomm Home Page Are Located Here
Library               SeleniumLibrary
Resource              ../../Resources/FD_Global_Environment_Variables.robot

*** Variables ***
${Accept_Cookies_Button}                    xpath://*[@id="onetrust-accept-btn-handler"]
${Catalog_Close_Button}                     xpath:/html/body/div[11]/div/button
${Newsletter_FirstName_Text}                //*[@id="dwfrm_newsletter_firstname"]
${Newsletter_LastName_Text}                 //*[@id="dwfrm_newsletter_lastname"]
${Newsletter_Email_Text}                    //*[@id="dwfrm_newsletter_email"]
${Newsletter_CustType_HO_RadioButton}       //*[@id="dwfrm_newsletter_userType_Homeowner"]
${Newsletter_CustType_Pro_RadioButton}       //*[@id="dwfrm_newsletter_userType_PRO"]
${Newsletter_SignUp_Button}                  //*[@id="submitBtn-m"]
${Request_Catalog_Link}                     link:Request a Catalog
${ContactUS_Link}                           link:Contact Us
${ROBOT_CI}                                 False
${ECOMM_DEV_URL}                            https://storefront:***REMOVED_ECOMM_PASSWORD***@xdn-dev.flooranddecor.com/
${ECOMM_Store_URL}                          https://storefront:***REMOVED_ECOMM_PASSWORD***@int-dev.flooranddecor.com

*** Keywords ***
Open The Ecomm App On The Chrome Browser
    IF    '${ROBOT_CI}' == 'True'
        OPEN BROWSER  ${ECOMM_URL}  ${BROWSER}    alias=EcommBrowser  options=add_argument("--headless"); add_argument("--disable-gpu"); add_argument("window-size=1920,1080"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_argument("--ignore-ssl-errors=yes"); add_argument("--allow-insecure-localhost"); add_experimental_option('excludeSwitches', ['enable-logging'])
    ELSE
        OPEN BROWSER  ${ECOMM_URL}  ${BROWSER}    alias=EcommBrowser  options=add_argument("--disable-gpu"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_experimental_option('excludeSwitches', ['enable-logging'])
        MAXIMIZE BROWSER WINDOW
        Set Selenium Implicit Wait    18 s
    END

Open The DEV Ecomm
    IF    '${ROBOT_CI}' == 'True'
        OPEN BROWSER  ${ECOMM_DEV_URL}  ${BROWSER}    options=add_argument("--headless"); add_argument("--disable-gpu"); add_argument("window-size=1920,1080"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_argument("--ignore-ssl-errors=yes"); add_argument("--allow-insecure-localhost"); add_experimental_option('excludeSwitches', ['enable-logging'])
        Click Accept Cookies On The Ecomm Site
    ELSE
        OPEN BROWSER  ${ECOMM_DEV_URL}  ${BROWSER}    options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_experimental_option('excludeSwitches', ['enable-logging'])
        MAXIMIZE BROWSER WINDOW
        Click Accept Cookies On The Ecomm Site
    END

Open The Ecomm Store URL
    [Arguments]  ${StoreNumber}
    IF    '${ROBOT_CI}' == 'True'
        OPEN BROWSER  ${ECOMM_Store_URL}/store?storeID=${StoreNumber}  ${BROWSER}    options=add_argument("--headless"); add_argument("--disable-gpu"); add_argument("window-size=1920,1080"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_argument("--ignore-ssl-errors=yes"); add_argument("--allow-insecure-localhost"); add_experimental_option('excludeSwitches', ['enable-logging'])
        Click Accept Cookies On The Ecomm Site
    ELSE
        OPEN BROWSER  ${ECOMM_Store_URL}/store?storeID=${StoreNumber}  ${BROWSER}    options=add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_experimental_option('excludeSwitches', ['enable-logging'])
        MAXIMIZE BROWSER WINDOW
        Click Accept Cookies On The Ecomm Site
    END


Click Accept Cookies On The Ecomm Site

    ${Accept_Cookie_Count} =  SeleniumLibrary.Get Element Count  ${Accept_Cookies_Button}

    #${Accept_Cookies} =  Get WebElement  ${Accept_Cookies_Button}
    #Run Keyword If    ${Accept_Cookie_Count} == 1
    #                  ...   click element  ${Accept_Cookies_Button}
    IF    ${Accept_Cookie_Count} == 1
         ${Accept_Button}    Get WebElement    ${Accept_Cookies_Button}
         Execute Javascript    arguments[0].click();     ARGUMENTS    ${Accept_Button}
    END

Close The Catalog Popup

    ${Catalog_Close_Count} =  SeleniumLibrary.Get Element Count  ${Catalog_Close_Button}
    #${Catalog_Close} =  get webelement  ${Catalog_Close_Button}
    Run Keyword If  ${Catalog_Close_Count} == 1
                      ...   click element  ${Catalog_Close_Button}

Enter The SKU Number In The Search To Add The Item In the Cart
    [Arguments]    ${SKU_Number}
    Press Keys  NONE  ESC
    TRY
       Click Element    xpath://input[@name='q']
    EXCEPT
       Press Keys  NONE  ESC
       Click Element    xpath://input[@name='q']
    END
    Input Text    xpath://input[@name='q']    ${SKU_Number}


Click On The Sku Item
    #Click Element    css=.b-result_products-item_link
    Press Keys   None  RETURN
    
Scroll To Newsletter Signup
    HomePage.Scroll To Element    ${Newsletter_FirstName_Text}
    Press Keys   NONE   ESC
    
Enter FirstName In The Newsletter Signup
    Input Text    ${Newsletter_FirstName_Text}    ${Cust_First_Name_Ecomm}

Enter The FirstName In The Newsletter Signup
    [Arguments]  ${First_Name}
    Input Text    ${Newsletter_FirstName_Text}    ${First_Name}

Enter LastName In The Newsletter Signup
    Input Text    ${Newsletter_LastName_Text}    ${Cust_Last_Name_Ecomm}    

Enter The LastName In The Newsletter Signup
    [Arguments]  ${LastName}
    Input Text    ${Newsletter_LastName_Text}    ${LastName}

Enter Email In The Newsletter Signup
    Input Text    ${Newsletter_Email_Text}    ${Cust_Email_Id_Ecomm}

Enter The Email In The Newsletter Signup
    [Arguments]  ${Email}
    Input Text    ${Newsletter_Email_Text}    ${Email}

Select Customer Type In The Newsletter Signup As Homeowner
    TRY
        ${Ho_Radio_Button}    Get WebElement    ${Newsletter_CustType_HO_RadioButton}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Ho_Radio_Button}
    EXCEPT
        Log  The Customer Type is removed or not needed
    FINALLY
        Log  Continue with Execution
    END

Select Customer Type In The Newsletter Signup As Pro

    TRY
        ${Pro_Radio_Button}    Get WebElement    ${Newsletter_CustType_Pro_RadioButton}
        Execute Javascript    arguments[0].click();     ARGUMENTS    ${Pro_Radio_Button}
    EXCEPT
        Log  The Customer Type is removed or not needed
    FINALLY
        Log  Continue with Execution
    END

Click SignUp Button
    ${SignUp_Button}    Get WebElement    ${Newsletter_SignUp_Button}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${SignUp_Button}
    
Verify Customer Signed Up Successfully
    Press Keys   NONE   ESC
    Wait Until Page Contains    THANK YOU FOR SIGNING UP   timeout=20 seconds


Scroll To Element
    [Arguments]    ${locator}
    ${x}=        Get Horizontal Position  ${locator}
    ${y}=        Get Vertical Position    ${locator}
    Execute Javascript  window.scrollTo(${x}, ${y})

Click On The Request Catalog Link
    #Click Link    ${Request_Catalog_Link}
    ${Catalog_Link}    Get WebElement    ${Request_Catalog_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Catalog_Link}

Click On The Contact Us Form Link
    ${ContactUs}    Get WebElement    ${ContactUS_Link}
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${ContactUs}

Get The Store Address From The Ecomm Store Page
    ${Store_Address_Ecomm} =  Get Element Attribute    xpath=(//address)[1]    innerHTML
    RETURN  ${Store_Address_Ecomm}

Get The Store Phone Number From The Ecomm Store Page
    ${Store_PhoneNumber_Ecomm} =  Get Element Attribute    xpath=(//div[7]/div/div/a/span)[1]    innerHTML
    RETURN  ${Store_PhoneNumber_Ecomm}

Get The Store Manager From The Ecomm Store Page
    ${Store_Manager_Ecomm} =  Get Element Attribute    xpath=(//div[8]/div/div[2]/a/span)[1]    innerHTML
    RETURN  ${Store_Manager_Ecomm}

Click On See Store Hours
    Click Element    css=span.m-see
    Sleep    3 s

Validate The Store Hours
    [Arguments]  ${StoreHoursOpen}  ${StoreHoursClose}
    ${Monday_Hours} =  Get Element Attribute    (//div[6]/div/div/div/ul/li)[1]    innerHTML
    Log  ${Monday_Hours}
    ${StoreHoursClose} =  Convert To Integer    ${StoreHoursClose}
    ${StoreHoursClose_int} =  Evaluate    ${StoreHoursClose}-12
    Run Keyword And Continue On Failure    Should Contain  ${Monday_Hours}  ${StoreHoursOpen} am - ${StoreHoursClose_int} pm

Validate The Store Pickup Hours
    [Arguments]  ${PickupHoursOpen}  ${PickupHoursClose}
    ${Monday_Pickup_Hours} =  Get Element Attribute    (//div[6]/div/div/div/ul/li)[8]    innerHTML
    Log  ${Monday_Pickup_Hours}
    ${Store_Pickup_Hours_Close} =  Convert To Integer    ${PickupHoursClose}
    ${Store_Pickup_Hours_Close} =  Evaluate    ${Store_Pickup_Hours_Close}-12
    Run Keyword And Continue On Failure    Should Contain  ${Monday_Pickup_Hours}  ${PickupHoursOpen} am - ${Store_Pickup_Hours_Close} pm
