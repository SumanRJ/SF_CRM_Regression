*** Settings ***
Documentation    All The Keywords Related To The Salesforce is Located Here
Resource        ../../PageObjects/SalesforcePageObjects/SalesforceContactDetailsPage.robot
Resource        ../../PageObjects/SalesforcePageObjects/SalesforceLoginPage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceNewContactPage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceNewQuotePage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceNewOpportunityPage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceNewCompanyPage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceAbandonedCartsPage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceOpportunityPage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceQuoteLineItemPage.robot
Resource    ../../PageObjects/SalesforcePageObjects/SalesforceStoreDetailsPage.robot

*** Variables ***
${SF_Query_URL}             https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/

*** Keywords ***

Login TO Salesforce
    [Arguments]  ${Username}  ${Password}

    #OPEN BROWSER  ${ECOMM_URL}  ${BROWSER}  alias=chrome
    #Set Selenium Implicit Wait	20 seconds
    Open Chrome And Navigate To The Salesforce Dev Site
    Enter Devint SF UserName  ${Username}
    Enter Devint SF Password  ${Password}
    Click On Devint SF Login
    Check Salesforce Classic Page Is Displayed
    Click On Sales Console

Verify Customer Details In SalesForce

    Enter Customer Number In Search
    Click Search Button
    Click On The Contact Link
    Get Customer Details In View
    Get Customer Name And Verify Value Matches With The Ecomm
    Get Customer Email And Verify Value Matches With The Ecomm
    Get Customer Number And Verify Value Matches With The Ecomm
    Get Customer Type And Verify Value Matches With The Ecomm
    Run Keyword If   '${Cust_CustType_Ecomm}' == 'Homeowner'
                        ...   Get IsPro For HO Customer And Verify Value Is Not Checked

    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                        ...   Get IsPro For Pro Customer And Verify Value Is Checked
    Get Customer EcommID Detail In View
    Get Customer EcommID And Verify Value Matches With CRM
    Get Origin System In View
    Get Origin System And Verify Value IS Website Account Creation
    Get Customer Communication Preferences Detail In View
    Get Customer Email Opt In Value And Verify The Value Is Checked

Logout From Salesforce
    Click On The User Profile
    Click The Logout Link
    Verify Salesforce Login Page Is Displayed

Search For The Contact In Salesforce
    [Arguments]  ${Customer_Data_Dict}
    Sleep     3 s
    Enter Customer Number Or Email In Search   ${Customer_Data_Dict['Email']}
    Click Search Button
    Sleep    5 s
    Click On The Contact Link  ${Customer_Data_Dict['FirstName']} ${Customer_Data_Dict['LastName']}
    Sleep    10 s

Create A Contact In Salesforce From UI
    [Arguments]  ${Customer_Data_Dict}
    Click On Contacts Tab
    Click On The New Contact Link
    Enter The FirstName On SF New Contact Page   ${Customer_Data_Dict['FirstName']}
    Enter The LastName On SF New Contact Page   ${Customer_Data_Dict['LastName']}
    Enter The Email On SF New Contact Page   ${Customer_Data_Dict['Email']}
    Enter The Customer Type On SF New Contact Page   ${Customer_Data_Dict['CustomerType']}
    Enter The Customer ProSubType On SF New Contact Page   ${Customer_Data_Dict['ProSubType']}
    Enter The Customer Primary Store On SF New Contact Page   ${Customer_Data_Dict['PrimaryStore']}
    Enter The Customer Preferred Store On SF New Contact Page   ${Customer_Data_Dict['PreferredStore']}
    Enter The Customer Company Name On SF New Contact Page   ${Customer_Data_Dict['CompanyName']}
    Click On Save To Create The New Contact On SF UI

Create A Quote In Salesforce From UI
    [Arguments]  ${Customer_Quote_Data_Dict}
    SalesforceNewQuotePage.Click On Quotes Tab
    SalesforceNewQuotePage.Click On The New Quote Link
    Select Quote Record Type And Click Continue   ${Customer_Quote_Data_Dict['QuoteRecordType']}
    Enter Quote Name   ${Customer_Quote_Data_Dict['QuoteName']}
    Enter Quote Order Store Number   ${Customer_Quote_Data_Dict['QuoteOrderStore']}
    Enter Quote Store   ${Customer_Quote_Data_Dict['QuoteStore']}
    Click On Save To Create The New Quote
    SalesforceNewQuotePage.Select Quote Record Type And Click Continue   ${Customer_Quote_Data_Dict['QuoteRecordType']}
    SalesforceNewQuotePage.Enter Quote Name   ${Customer_Quote_Data_Dict['QuoteName']}
    SalesforceNewQuotePage.Enter Quote Order Store Number   ${Customer_Quote_Data_Dict['QuoteOrderStore']}
    SalesforceNewQuotePage.Enter Quote Store   ${Customer_Quote_Data_Dict['QuoteStore']}
    SalesforceNewQuotePage.Click On Save To Create The New Quote
    Sleep    5 s

Create A Quote From The Opportunity Page In Salesforce UI
    [Arguments]  ${Customer_Quote_Data_Dict}
    Click On Quotes Link On The Opportunity Details Page
    Click On Add New Quote Link On The Opportunity Page
    Select Quote Record Type And Click Continue   ${Customer_Quote_Data_Dict['QuoteRecordType']}
    Enter Quote Name   ${Customer_Quote_Data_Dict['QuoteName']}
    Enter Quote Order Store Number   ${Customer_Quote_Data_Dict['QuoteOrderStore']}
    Enter Quote Store   ${Customer_Quote_Data_Dict['QuoteStore']}
    Click On Save To Create The New Quote
    Sleep    5 s

Create A Quote Line Item From The Quote Page In Salesforce UI
    [Arguments]  ${Quote_LineItem_SF_UI_Dict}
    Click On The Quote Line Items Link From Navigation Links
    Click On Add Quote Line Item Link
    Choose Default Price Book And Save
    Verify Find Products Page Is Displayed
    Select Find By Product SKU Filter
    Enter Product SKU Number  ${Quote_LineItem_SF_UI_Dict['SKUNumber']}
    Click On Search To Find The Product
    Select The Product From The Search Results
    Enter SKU Quantity To Be Added To The Quote  ${Quote_LineItem_SF_UI_Dict['SKUQuantity']}
    Enter SKU Each Sales Price To Be Added To The Quote  ${Quote_LineItem_SF_UI_Dict['SKUSalesPrice']}
    Click On Save To Add The Line Item

Add Multiple Line Items To The Quote From SF UI
    [Arguments]  ${Quote_LineItem1_SF_UI_Dict}  ${Quote_LineItem2_SF_UI_Dict}
    Click On The Quote Line Items Link From Navigation Links
    Click On Add Quote Line Item Link
    Choose Default Price Book And Save
    Verify Find Products Page Is Displayed
    Select Find By Product SKU Filter
    Enter Product SKU Number  ${Quote_LineItem1_SF_UI_Dict['SKUNumber']}
    Click On Search To Find The Product
    Select The Product From The Search Results
    Enter SKU Quantity To Be Added To The Quote  ${Quote_LineItem1_SF_UI_Dict['SKUQuantity']}
    Enter SKU Each Sales Price To Be Added To The Quote  ${Quote_LineItem1_SF_UI_Dict['SKUSalesPrice']}
    Click On Save More To Add Another Line Item
    Verify Find Products Page Is Displayed
    Select Find By Product SKU Filter
    Enter Product SKU Number  ${Quote_LineItem2_SF_UI_Dict['SKUNumber']}
    Click On Search To Find The Product
    Select The Product From The Search Results
    Enter SKU Quantity To Be Added To The Quote  ${Quote_LineItem2_SF_UI_Dict['SKUQuantity']}
    Enter SKU Each Sales Price To Be Added To The Quote  ${Quote_LineItem2_SF_UI_Dict['SKUSalesPrice']}
    Click On Save To Add The Line Item

Verify The Quote Line Item Details From SF UI Page
    [Arguments]  ${Quote_LineItem_SF_UI_Dict}

    Navigate To The Quote Line Item Page  ${Quote_LineItem_SF_UI_Dict['SKUDescription']}

    ${SKU_Qty_SF_UI} =  Get The Line Item SKU Quantity From The Line Item UI Page
    Run Keyword And Continue On Failure    Should Contain  ${SKU_Qty_SF_UI}   ${Quote_LineItem_SF_UI_Dict['SKUQuantity']}

    ${SKU_Price_SF_UI} =  Get The Line Item SKU Price From The Line Item UI Page
    Run Keyword And Continue On Failure    Should Contain  ${SKU_Price_SF_UI}   ${Quote_LineItem_SF_UI_Dict['SKUSalesPrice']}

    ${SKU_Number_SF_UI} =  Get The Line Item SKU Number From The Line Item UI Page  ${Quote_LineItem_SF_UI_Dict['SKUDescription']}
    Run Keyword And Continue On Failure    Should Contain  ${SKU_Number_SF_UI}   ${Quote_LineItem_SF_UI_Dict['SKUNumber']}

    Navigate Back To The Quote Details Page


Create A Project Opportunity In Salesforce From UI
    [Arguments]  ${Cust_Project_Salesforce_UI_Dict}
    Click On Opportunities Tab
    Click On The New Opportunity Link
    Select Opportunity Record Type And Click Continue   ${Cust_Project_Salesforce_UI_Dict['OpportunityRecordType']}
    Enter Project Customer   ${Cust_Project_Salesforce_UI_Dict['FirstName']}
    Enter Opportunity Name   ${Cust_Project_Salesforce_UI_Dict['OpportunityName']}
    Enter Written Date
    Enter Opportunity Stage  ${Cust_Project_Salesforce_UI_Dict['OpportunityStage']}
    Enter Opportunity Store  ${Cust_Project_Salesforce_UI_Dict['OpportunityStore']}
    Click On Save To Create The New Opportunity

Create A Outside Commercial Project Opportunity In Salesforce From UI
    [Arguments]  ${OutsideCommercial_Oppor_Salesforce_UI_Dict}
    Click On Opportunities Tab
    Click On The New Opportunity Link
    Select Opportunity Record Type And Click Continue   ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityRecordType']}
    Enter Opportunity Name   ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityName']}
    Enter Opportunity Company Name  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['CompanyName']}
    Enter Outside Commercial Opportunity Store  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityStore']}
    Enter Outside Commercial Opportunity Written Date
    Enter Opportunity Stage  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityStage']}
    Enter Opportunity Lead Source  ${OutsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityLeadSource']}
    Click On Save To Create The New Opportunity

Create A Inside Commercial Project Opportunity In Salesforce From UI
    [Arguments]  ${InsideCommercial_Oppor_Salesforce_UI_Dict}
    Click On Opportunities Tab
    Click On The New Opportunity Link
    Select Opportunity Record Type And Click Continue   ${InsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityRecordType']}
    Enter Opportunity Name   ${InsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityName']}
    Enter Opportunity Company Name  ${InsideCommercial_Oppor_Salesforce_UI_Dict['CompanyName']}
    Enter Inside Commercial Opportunity Store  ${InsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityStore']}
    Enter Inside Commercial Opportunity Written Date
    Enter Opportunity Stage  ${InsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityStage']}
    Enter Opportunity Lead Source  ${InsideCommercial_Oppor_Salesforce_UI_Dict['OpportunityLeadSource']}
    Enter Inside Commercial Opportunity JobType  ${InsideCommercial_Oppor_Salesforce_UI_Dict['JobType']}
    Click On Save To Create The New Opportunity
    Click On Details To View The Opportunity Details

Create A Company In Salesforce From UI
    [Arguments]  ${Company_Creation_Salesforce_UI_Dict}
    Click On Companies Tab
    Click On The New Company Link
    Select Business Record Type And Click Continue   ${Company_Creation_Salesforce_UI_Dict['CompanyRecordType']}
    Enter Company Name From UI   ${Company_Creation_Salesforce_UI_Dict['CompanyName']}
    Enter Company Store From UI   ${Company_Creation_Salesforce_UI_Dict['CompanyStore']}
    Click On Save To Create The New Company

Validate Company Details Created From Salesforce UI
    [Arguments]  ${Company_Details_Salesforce_UI_Dict}
    Verify Company Name From UI Matches With The Value  ${Company_Details_Salesforce_UI_Dict['CompanyName']}
    Verify Company Store From UI Matches With The Value  ${Company_Details_Salesforce_UI_Dict['CompanyStore']}

Enroll C2P In SF Through C2P Link on Contact
    Click On C2P Enroll Link
    Switch Window  New
    Sleep     5 s
    Click On Confirm2Pay CheckBox
    Click On Submit Button To Enroll Confirm To Pay
    Sleep    10 s

Validate Error Message For C2P Enrollemnt In SF For The Contact With Fraud Flag Set To True
    Click On C2P Enroll Link
    Switch Window  New
    Sleep     5 s
    Verify C2P Enrollemnt Error Message

Create A Abandoned Cart And Add A Line Item In SF
    [Arguments]  ${Abandoned_Cart_Dict}
    Click On Abandoned Carts Link
    Click On New Abandoned Cart
    Enter The Cart Id  ${Abandoned_Cart_Dict['CartId']}
    Enter The Cart Store Number  ${Abandoned_Cart_Dict['StoreNumber']}
    Click On Save Button In The Abandoned Cart Page
    Click On The New Abondoned Line Item Link
    Enter The Abandoned Line Item Name  ${Abandoned_Cart_Dict['LineItemName']}
    Click On Save Button In The Abandoned Line Item Page
    Click On The CartID Link  ${Abandoned_Cart_Dict['CartId']}
    Verify Store Number On The Abandoned Cart  ${Abandoned_Cart_Dict['StoreNumber']}

Update Commerical Sales Option On Project Opportunity Details From Salesforce UI And Validate Opportunity Details
    [Arguments]  ${Opportunity_SF_UI_Dict}
    Click On Opportunities Link On Contact Page
    Click On The Opportunity Name Link
    Click Edit On The Opportunity Details Page
    Select The Commercial Sales Assistance Option
    Click On Save Button On The Opportunity Edit Page
    Click On Details To View The Opportunity Details
    Validate Stage On Opportunity From SF UI Matches With The Value  ${Opportunity_SF_UI_Dict['StageName']}
    Validate Lead Source On Opportunity From SF UI Matches With The Value  ${Opportunity_SF_UI_Dict['LeadSource']}
    ${MyProject_Opportunity_Name} =  Get Opportunity Name From SF Opportunity Details UI
    Click On Quote From Opportunity Page SF UI
    Verify Opportunity Name On Quote From SF UI Matches With The Value  ${MyProject_Opportunity_Name}

Navigate To The Store Details Page In SF
    [Arguments]  ${Store}
    Log  Starting
    Click All Tabs On SF Home Page
    Click On Stores
    Select The Store  ${Store}

Update The Store Details In SF
    [Arguments]  ${Store_details_Dict}
    Log  Starting
    Click Edit On The Store Details Page
    Click On Publish To Website
    Enter The Store Address  ${Store_details_Dict['Address']}
    Enter The Store Phone Number  ${Store_details_Dict['PhoneNumber']}
    Enter The Store Page Title   ${Store_details_Dict['StoreTitle']}
    Enter The Store Normal Hours Open  ${Store_details_Dict['StoreHoursOpen']}
    Enter The Store Normal Hours Close  ${Store_details_Dict['StoreHoursClose']}
    Enter The Store Pickup Hours Open  ${Store_details_Dict['PickupHoursOpen']}
    Enter The Store Pickup Hours Close  ${Store_details_Dict['PickupHoursClose']}
    Enter The Store CEM  ${Store_details_Dict['CEM']}
    Click On Save To Update The Store Details


