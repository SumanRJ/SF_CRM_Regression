*** Settings ***

Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Resource              ../../Resources/Salesforce/SalesforceSaleResponseAPI.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource              ../../Resources/CRM/CRMAPILibrary.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***
${expected_customer_withoutquote}      104075499
${expected_customer_withquote}         910002267
${expected_procustomer_withquote}      104075532
${params_opportunity_withoutquote}=   q=SELECT+StageName,+TotalSales__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000DjiMF%27
${params_opportunity_withquote} =    q=SELECT+StageName,+TotalSales__c,+Percent_Converted__c,+Total_Project_Room_Count__c,+Remaining_Project_Room_Count__c,+Estimated_Remaining_Value__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000DjkVs%27
${params_opportunity_withquote_pro} =  q=SELECT+StageName,+TotalSales__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000DjkgC%27
${opportunity_id_withoutquote}        0062900000DjiMF
${opportunity_id_withquote}           0062900000DjkVs
${opportunity_id_pro_withquote}       0062900000DjkgC
${expected_moQuoteId__c_homeowner}    MQ104EPT3AKMPAQ
${expected_moQuoteId__c_pro}          MQ104CKBTCGNDLT
#${ECOMM_URL}                          https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${BROWSER}                          Chrome
${SKU_Number}                       100268952

*** Test Cases ***
Sale Validation For A Homeowner With Sale Less Than 100

    [Documentation]  Sale without quote id and amount less than $100 on open project opportunity for a homeowner
    [Tags]    Homeowner_salelessthan100_without_quote  Regression_Customer_Quote

    Get The Salesforce Authorization Token
    Update Total Sale Value To Zero On Opportunity Object    ${opportunity_id_withoutquote}
    Initialize Sale Data  ${expected_customer_withoutquote}  90
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Purchasing And Converted Is False  ${params_opportunity_withoutquote}

Sale Validation For A Homeowner For Sale Greater Than 100
    [Documentation]  Sale without quote id and amount greater than $100 on open project opportunity for a homeowner
    [Tags]  [without_quote]  Regression_Customer_Quote
    Get The Salesforce Authorization Token
    Update Total Sale Value To Zero On Opportunity Object    ${opportunity_id_withoutquote}
    Initialize Sale Data  ${expected_customer_withoutquote}  100
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Installation And Converted Is True  ${params_opportunity_withoutquote}

Sale Validation For A Homeowner With Quote And Sale Less Than 100
    [Documentation]  Sale with quote id and amount less than $100 on open project opportunity for a homeowner
    [Tags]  [with_quote]  Regression_Customer_Quote
    Get The Salesforce Authorization Token
    Update Total Sale Value To Zero On Opportunity Object    ${opportunity_id_withquote}
    Initialize Sale Data With Quote  ${expected_customer_withquote}  90   ${expected_moQuoteId__c_homeowner}
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Purchasing And Converted Is False  ${params_opportunity_withquote}
    Make A Get Request To Validate Quote Status Is Tendered for Homeowner


Sale Validation For A Homeowner With Quote And Sale Greater Than 100
    [Documentation]  Sale with quote id and amount greater than $100 on open project opportunity for a homeowner
    [Tags]  [with_quote]  Regression_Customer_Quote
    Get The Salesforce Authorization Token
    Update Total Sale Value To Zero On Opportunity Object    ${opportunity_id_withquote}
    Initialize Sale Data With Quote  ${expected_customer_withquote}  100  ${expected_moQuoteId__c_homeowner}
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Installation And Converted Is True  ${params_opportunity_withquote}
    Make A Get Request To Validate Quote Status Is Tendered for Homeowner

Sale Validation For A Pro With Quote And Sale Less Than 100
    [Documentation]  Sale with quote id and amount less than $100 on open project opportunity for a pro
    [Tags]  [with_quote]  Regression_Customer_Quote
    Get The Salesforce Authorization Token
    Update Total Sale Value To Zero On Opportunity Object    ${opportunity_id_pro_withquote}
    Initialize Sale Data With Quote  ${expected_procustomer_withquote}  90  ${expected_moQuoteId__c_pro}
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Purchasing And Converted Is False  ${params_opportunity_withquote_pro}
    Make A Get Request To Validate Quote Status Is Tendered for Pro
    Make A Get Request To Validate Point Events for Pro

Sale Validation For A Pro With Quote And Sale Greater Than 100
    [Documentation]  Sale with quote id and amount greater than $100 on open project opportunity for a pro
    [Tags]  [with_quote]  Regression_Customer_Quote
    Get The Salesforce Authorization Token
    Update Total Sale Value To Zero On Opportunity Object    ${opportunity_id_pro_withquote}
    Initialize Sale Data With Quote  ${expected_procustomer_withquote}  100  ${expected_moQuoteId__c_pro}
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Installation And Converted Is True  ${params_opportunity_withquote_pro}
    Make A Get Request To Validate Quote Status Is Tendered for Pro
    Make A Get Request To Validate Point Events for Pro

Verify Sale Transaction Validation In Salesforce After A Order Is Created From Website
    [Documentation]  Select a product and create order on website.Wait for 5 mins to run the backend order export jobs.
    ...  Now  validate a sale transaction available on contact object in SF and Sale line is available on sale transaction
    [Tags]  Ecomm_Order_Sale_Validation  CRM_Regression  Regression_Update
    Initialize Test Data Homeowner
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Guest Checkout As   "Homeowner"
    Sleep    15 s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Cust_Email_Id_Ecomm}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response
    Sleep    5 minutes
    Validate The Sale Line Item In Salesforce For The Customer  ${Customer_Number}  ${SKU_Number}



*** Keywords ***

Initialize Test Data Homeowner

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name_Ecomm} =  Catenate	SEPARATOR=	testHOFN
    ${Cust_Last_Name_Ecomm} =  Catenate	SEPARATOR=  testHOLN
    ${Cust_Email_Id_Ecomm} =  Catenate	    SEPARATOR=@  testhots${timestamp}  test.com
    ${Cust_CustType_Ecomm} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Is_Pro_Ecomm} =  convert to boolean  False
    ${Cust_Name_Ecomm} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_Ecomm}  ${Cust_Last_Name_Ecomm}
    ${Cust_CompanyName} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_Last_Name_Ecomm}  Household
    ${Cust_Marketing_Opt_In_Ecomm} =  convert to boolean  False
    ${Cust_OriginSystem_Ecomm} =  Catenate	 SEPARATOR=   Website - Billing Page
    ${Cust_LastSystemUpdated_Ecomm} =  Catenate	 SEPARATOR=   POS Central
    ${Cust_PhoneNumber_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Pro_SubType_HO_CRM_Expected} =  Set Variable    None
    ${Cust_Pro_SubType_HO_SF_Expected} =  Set Variable    None
    ${Cust_Address1_Ecomm} =  Generate Random String    length=10  chars=[NUMBERS][LETTERS]
    ${Cust_City_Ecomm} =  Set Variable    Dallas
    ${Cust_Zipcode_Ecomm} =  Set Variable    75234
    ${Cust_State_Ecomm} =  Set Variable    Texas



    set suite variable  ${Cust_First_Name_Ecomm}
    set suite variable  ${Cust_Last_Name_Ecomm}
    set suite variable  ${Cust_Email_Id_Ecomm}
    set suite variable  ${Cust_Is_Pro_Ecomm}
    set suite variable  ${Cust_CustType_Ecomm}
    set suite variable  ${Cust_Marketing_Opt_In_Ecomm}
    set suite variable  ${Cust_Name_Ecomm}
    set suite variable  ${Cust_CompanyName}
    Set Suite Variable  ${Cust_OriginSystem_Ecomm}
    Set Suite Variable  ${Cust_LastSystemUpdated_Ecomm}
    Set Suite Variable  ${Cust_PhoneNumber_Ecomm}
    Set Suite Variable  ${Cust_Pro_SubType_HO_CRM_Expected}
    Set Suite Variable  ${Cust_Pro_SubType_HO_SF_Expected}

    Set Suite Variable  ${Cust_Address1_Ecomm}
    Set Suite Variable  ${Cust_City_Ecomm}
    Set Suite Variable  ${Cust_Zipcode_Ecomm}
    Set Suite Variable  ${Cust_State_Ecomm}

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 18 seconds
    set global variable  ${Implicit_Wait_Time}

Cleanup Resources
    Close All Browsers
