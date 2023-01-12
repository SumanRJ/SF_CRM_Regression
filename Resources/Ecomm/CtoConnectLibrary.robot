*** Settings ***
Documentation    All The Keywords Related To The CtoCoonect Website Are Located Here
Library               SeleniumLibrary
Library               OperatingSystem
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot
Resource        ../../PageObjects/EcommPageObjects/CtoConnectPage.robot
Resource        ../../PageObjects/EcommPageObjects/LoginPage.robot


*** Variables ***
${ECOMM_URL_WITHOUT_CREDS}      https://staging-web-flooranddecor.demandware.net/on/demandware.store/Sites-floor-decor-Site/default/Home-Show
*** Keywords ***
Open Cto Connect App
    
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 20 seconds
    set suite variable  ${Implicit_Wait_Time}
    
    Open The Ecomm App On The Chrome Browser
    Click Accept Cookies On The Ecomm Site
    go to  ${ECOMM_URL_WITHOUT_CREDS}
    sleep   10s
    #Delete All Cookies
    #CtoConnectPage.Verify Cto Connect App Is Dispalyed
    Verify Cto Connect App Is Dispalyed`
    
    
Register A Customer On Cto Connect As
    [Documentation]    Register A Customer As Either Homeowner/Pro In Cto C
    [Arguments]  ${CustType}
    Enter FirstName
    Enter LastName
    Enter Email
    Run Keyword If  '${Cust_CustType_CtoConnect}' == 'Homeowner'
                    ...  Select Customer Type As Homeowner  
    
    Run Keyword If  '${Cust_CustType_CtoConnect}' == 'Pro'
                    ...  Select Customer Type As Pro   
    
    Run Keyword If  ${Cust_Marketing_Opt_In_CtoConnect} == False
                    ...  ClickEmailOptIn
    
    Run Keyword If  ${Cust_Marketing_Opt_In_CtoConnect} == True
                    ...  Log    Marketing Email OptIn Is Already Selected    
    
    Click Next To Enter Customer Phone Details
    sleep   10s
    Verify Contact Phone Details Page Is Displayed
    Enter Phone
    Enter Password    
    Enter Confirm Password
    Click Submit Button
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
                    ...  Select Customer Type As Homeowner

    Run Keyword If  '${Cust_Data_Dict['CustomerType']}' == 'Pro'
                    ...  Select Customer Type As Pro

    Run Keyword If  ${Cust_Data_Dict['EmailOptIn']} == False
                    ...  ClickEmailOptIn

    Run Keyword If  ${Cust_Data_Dict['EmailOptIn']} == True
                    ...  Log    Marketing Email OptIn Is Already Selected

    Click Next To Enter Customer Phone Details
    Sleep    10 seconds
    Verify Contact Phone Details Page Is Displayed
    Enter Phone In CtoConnect   ${Cust_Data_Dict['PhoneNumber']}
    Enter Password In CtoConnect    ${Cust_Data_Dict['Password']}
    Enter Confirm Password In CtoConnect    ${Cust_Data_Dict['Password']}
    Click Submit Button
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