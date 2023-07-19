*** Settings ***
Documentation    All The Keywords Related To The CtoCoonect Website Are Located Here
Library               SeleniumLibrary
Library               OperatingSystem
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot
Resource        ../../PageObjects/EcommPageObjects/CtoConnectPage.robot
Resource        ../../PageObjects/EcommPageObjects/LoginPage.robot


*** Variables ***
${ECOMM_URL_WITHOUT_CREDS}      https://staging-web-flooranddecor.demandware.net
*** Keywords ***
Open Cto Connect App
    
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 20 seconds
    set suite variable  ${Implicit_Wait_Time}
    
    Open The Ecomm App On The Chrome Browser
    Click Accept Cookies On The Ecomm Site
    #Delete All Cookies
    go to  ${ECOMM_URL_WITHOUT_CREDS}
    sleep   10s
    #Delete All Cookies
    #CtoConnectPage.Verify Cto Connect App Is Dispalyed
    Verify Cto Connect App Is Dispalyed`
    
    
Register A Customer On Cto Connect As
    [Documentation]    Register A Customer As Either Homeowner/Pro In Cto C
    [Arguments]  ${CustType}
    CtoConnectPage.Enter FirstName
    CtoConnectPage.Enter LastName
    CtoConnectPage.Enter Email
    Run Keyword If  '${Cust_CustType_CtoConnect}' == 'Homeowner'
                    ...  CtoConnectPage.Select Customer Type As Homeowner
    
    Run Keyword If  '${Cust_CustType_CtoConnect}' == 'Pro'
                    ...  CtoConnectPage.Select Customer Type As Pro
    
    Run Keyword If  ${Cust_Marketing_Opt_In_CtoConnect} == False
                    ...  CtoConnectPage.ClickEmailOptIn
    
    Run Keyword If  ${Cust_Marketing_Opt_In_CtoConnect} == True
                    ...  Log    Marketing Email OptIn Is Already Selected    
    
    CtoConnectPage.Click Next To Enter Customer Phone Details
    sleep   10s
    CtoConnectPage.Verify Contact Phone Details Page Is Displayed
    CtoConnectPage.Enter Phone
    CtoConnectPage.Enter Password
    CtoConnectPage.Enter Confirm Password
    CtoConnectPage.Click Submit Button
    Sleep    30 s
    #Verify Login Page Is Displayed
    #Close The Catalog Popup

Register Or Update A Customer On Cto Connect
    [Documentation]    Register A Customer As Either Homeowner/Pro In Cto C
    [Arguments]  ${Cust_Data_Dict}
    Enter FirstName In CtoConnect  ${Cust_Data_Dict['FirstName']}
    Enter LastName In CtoConnect    ${Cust_Data_Dict['LastName']}
    Enter Email In CtoConnect   ${Cust_Data_Dict['Email']}
    Run Keyword If  '${Cust_Data_Dict['CustomerType']}' == 'Homeowner'
                    ...  CtoConnectPage.Select Customer Type As Homeowner

    Run Keyword If  '${Cust_Data_Dict['CustomerType']}' == 'Pro'
                    ...  CtoConnectPage.Select Customer Type As Pro

    Run Keyword If  ${Cust_Data_Dict['EmailOptIn']} == False
                    ...  CtoConnectPage.ClickEmailOptIn

    Run Keyword If  ${Cust_Data_Dict['EmailOptIn']} == True
                    ...  Log    Marketing Email OptIn Is Already Selected

    IF    '${Cust_Data_Dict['CustomerType']}' == 'Pro'
        Sleep    3 s
        CtoConnectPage.Enter Phone For Pro In CtoConnect   ${Cust_Data_Dict['PhoneNumber']}
        Select Pro Subtype From CtoConnect Page
        Select Company Name From CtoConnect Page  ${Cust_Data_Dict['CompanyName']}
        CtoConnectPage.Click Next To Enter Customer Phone Details
        CtoConnectPage.Enter Password In CtoConnect    ${Cust_Data_Dict['Password']}
        CtoConnectPage.Enter Confirm Password In CtoConnect    ${Cust_Data_Dict['Password']}
        CtoConnectPage.Click Submit Button
    ELSE
        CtoConnectPage.Click Next To Enter Customer Phone Details
        Sleep    10 seconds
        CtoConnectPage.Verify Contact Phone Details Page Is Displayed
        CtoConnectPage.Enter Phone In CtoConnect   ${Cust_Data_Dict['PhoneNumber']}
        CtoConnectPage.Enter Password In CtoConnect    ${Cust_Data_Dict['Password']}
        CtoConnectPage.Enter Confirm Password In CtoConnect    ${Cust_Data_Dict['Password']}
        CtoConnectPage.Click Submit Button
    END

    Sleep    30 s

    #Verify Login Page Is Displayed

Element Should Be In View
    [Documentation]
    ...    Partially Inspired by: https://stackoverflow.com/a/28709012/6152737
    [Arguments]    ${element}
    ${s2l}=     Get Library Instance    SeleniumLibrary
    ${js}=      Get File    IsInViewport.js
    ${visible}=    Call Method
    ...                ${s2l.driver}
    ...                execute_script    ${js} return isInViewport(arguments[0]);    ${element}
    [Return]    ${visible}