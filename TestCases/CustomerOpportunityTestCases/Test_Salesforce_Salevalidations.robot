*** Settings ***


Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Resource             ../Resources/Salesforce/SalesforceContactAPI.robot
Resource             ../Resources/Salesforce/SalesforceSaleResponseAPI.robot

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

