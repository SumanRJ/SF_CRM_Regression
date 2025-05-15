*** Settings ***
Documentation    All The Keywords Related To The CtoCoonect Website Are Located Here
Library               SeleniumLibrary
Library               OperatingSystem
Resource            ../../PageObjects/EcommPageObjects/HomePage.robot
Resource            ../../PageObjects/EcommPageObjects/CtoConnectPage.robot
Resource            ../../PageObjects/EcommPageObjects/LoginPage.robot
Resource            ../../Resources/FD_Global_Environment_Variables.robot

*** Variables ***

*** Keywords ***
Open Marketing Model Connect App
    
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 20 seconds
    set suite variable  ${Implicit_Wait_Time}
    
    Open The Ecomm App On The Chrome Browser
    Click Accept Cookies On The Ecomm Site
    #Delete All Cookies
    go to  ${ECOMM_URL_WITHOUT_CREDS}
    sleep   10s
    Verify Marketing Model App Is Dispalyed
    
    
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

Register Or Update A Customer On New Marketing Model
    [Documentation]    Register A Customer As Either Homeowner/Pro In Cto C
    [Arguments]  ${Cust_Data_Dict}

    IF    '${Cust_Data_Dict['CustomerType']}' == 'Homeowner'
        Enter Email In CtoConnect   ${Cust_Data_Dict['Email']}
        CtoConnectPage.Select Customer Type As Homeowner
        CtoConnectPage.Click Signup Button On Marketing Model
        CtoConnectPage.Click Close Button On Marketing Model
    ELSE
         Enter Email In CtoConnect   ${Cust_Data_Dict['Email']}
         CtoConnectPage.Select Customer Type As Pro
         Sleep    3s
         Enter FirstName In CtoConnect  ${Cust_Data_Dict['FirstName']}
         Enter LastName In CtoConnect    ${Cust_Data_Dict['LastName']}
         Enter Phone In CtoConnect    ${Cust_Data_Dict['PhoneNumber']}
         Select Company Name From CtoConnect Page  ${Cust_Data_Dict['CompanyName']}
         Select Pro Subtype From CtoConnect Page
         CtoConnectPage.Click Signup Button On Marketing Model
         CtoConnectPage.Click Close Button On Marketing Model
    END


Element Should Be In View
    [Documentation]
    ...    Partially Inspired by: https://stackoverflow.com/a/28709012/6152737
    [Arguments]    ${element}
    ${s2l}=     Get Library Instance    SeleniumLibrary
    ${js}=      Get File    IsInViewport.js
    ${visible}=    Call Method
    ...                ${s2l.driver}
    ...                execute_script    ${js} return isInViewport(arguments[0]);    ${element}
    RETURN    ${visible}