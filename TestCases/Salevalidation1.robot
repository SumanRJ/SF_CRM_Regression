*** Settings ***


Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Resource             ../Resources/Salesforce/SalesforceContactAPI.robot
Resource             ../Resources/Salesforce/SalesforceSaleResponseAPI.robot

#Scenario1 - Validate Sale,opportunity  for a Homeowner when Sale is created without Quote id and less than $100

*** Variables ***
${expected_customer_withoutquote}      104075499
${expected_customer_withquote}         910002267
${params_opportunity_withoutquote}=   q=SELECT+StageName,+TotalSales__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000DjiMF%27
${params_opportunity_withquote} =   q=SELECT+StageName,+TotalSales__c,+Percent_Converted__c,+Total_Project_Room_Count__c,+Remaining_Project_Room_Count__c,+Estimated_Remaining_Value__c,+IsConverted__c+FROM+Opportunity+WHERE+Id=%270062900000Dj7qD%27
${opportunity_id_withoutquote}        0062900000DjiMF
${opportunity_id_withquote}           0062900000Dj7qD

*** Test Cases ***

    #Posting Sale through API and validating response against expected results   
Sale Validation For A Homeowner With Sale Less Than 100
    [Documentation]  Sale without quote id and amount less than $100 on open project opportunity for a homeowner
    [Tags]  [without_quote]
    #${response}=    POST  https://flooranddecor--devint.my.salesforce.com/services/oauth2/token  params=${param}   expected_status=200
    #${access_token}  Set variable   ${response.json()['access_token']}
    #log    ${access_token}
    
    Get The Salesforce Authorization Token
    Update Total Sale Value To Zero On Opportunity Object    ${opportunity_id_withoutquote}
    Initialize Sale Data  ${expected_customer_withoutquote}  90
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Purchasing And Converted Is False  ${params_opportunity_withoutquote}

Sale Validation For A Homeowner For Sale Greater Than 100
    [Documentation]  Sale without quote id and amount greater than $100 on open project opportunity for a homeowner
    [Tags]  [without_quote]
    Get The Salesforce Authorization Token
    Initialize Sale Data  ${expected_customer_withoutquote}  100
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Installation And Converted Is True  ${params_opportunity_withoutquote}

Sale Validation For A Homeowner With Quote And Sale Less Than 100
    [Documentation]  Sale with quote id and amount less than $100 on open project opportunity for a homeowner
    [Tags]  [with_quote]
    Get The Salesforce Authorization Token
    Initialize Sale Data With Quote  ${expected_customer_withquote}  90
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Purchasing And Converted Is False  ${params_opportunity_withquote}
    Make A Get Request To Validate Quote Status Is Tendered  
    
Sale Validation For A Homeowner With Quote And Sale Greater Than 100
    [Documentation]  Sale with quote id and amount greater than $100 on open project opportunity for a homeowner
    [Tags]  [with_quote]
    Get The Salesforce Authorization Token
    Initialize Sale Data With Quote  ${expected_customer_withquote}  100
    Post The Sale Data Through API
    Make A Get Request To Get The Sale Data In Salesforce And Verify The Response
    Veirfy Sale Details From The Response Matches With Sale Data In Salesforce
    Make A Get Request To Get The Opportunity Data In Salesforce And Verify Stage Is Installation And Converted Is True    ${params_opportunity_withquote}
    Make A Get Request To Validate Quote Status Is Tendered

*** Keywords ***  

