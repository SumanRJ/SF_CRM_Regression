*** Settings ***
Documentation   POC To Validate POS Sale Transactions In SF

Resource    ../../Resources/ATC/ATC_Common_Library.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
#Library    OperatingSystem
#Library    Process
Library   SSHLibrary

Suite Setup     Intialize Setup
Suite Teardown  Close All Browsers

*** Variables ***
${POS_CSV_Dir}           C:\\AutomationTestReport\\Reports_from_2025\\February\\ConnectedCustomerQA
${POS_CSV_File}          CC_TransInfo02032025061950.csv
${POS_COMPUTER_NAME}    FD-DSPOS-106
${POS_USERNAME}         FLOORDECOR\\posadmin
${POS_PASSWORD}         eO87Q2K9F6@TI:GNc_E?E2Qt
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 106
*** Test Cases ***

Automate Validation of sale transaction in SF with POS(Renorex) sale transaction data
    [Documentation]  Automate Validation of sale transaction in SF with POS(Renorex) sale transaction data
    [Tags]  SaleAbove200
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    #${row}=    Get Table Row    ${table}    ${row_int}
    Log  ${CSV_Table.size}
    #Log Many    ${row}
    FOR    ${counter}    IN RANGE    1    ${CSV_Table.size}
        ${POS_Sale_Row} =  Read Specific Row From CSV File  ${CSV_Table}    ${counter}
        Log  ${POS_Sale_Row}
        Log  ${POS_Sale_Row['${SPACE}Transaction #${SPACE}${SPACE}']}
        Log  ${POS_Sale_Row['Customer ID']}
        Log  ${POS_Sale_Row['${SPACE}Transaction Total']}
        Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row}
        Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row}

    END

Automate Validation of sale transaction for sample SKU greater than $200 in SF from POS
    [Documentation]  Automate Validation of sale transaction for sample SKU greater than $200 in SF from POS
    [Tags]  SaleSampleAbove200
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_Sample_Above_200} =  Read Specific Row From CSV File  ${CSV_Table}    2
    Log  ${POS_Sale_Row_Sample_Above_200}
    Log  ${POS_Sale_Row_Sample_Above_200['${SPACE}Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_Row_Sample_Above_200['Customer ID']}
    Log  ${POS_Sale_Row_Sample_Above_200['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_Sample_Above_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_Sample_Above_200}

Automate Validation of sale transaction less than $200 in SF from POS
    [Documentation]  Reach out to POS Automation team, to create a non sample sale transaction with amount less than $200 for a customer.
    [Tags]  SaleNonSampleLess200
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_NonSample_Less_200} =  Read Specific Row From CSV File  ${CSV_Table}    3
    Log  ${POS_Sale_Row_NonSample_Less_200}
    Log  ${POS_Sale_Row_NonSample_Less_200['${SPACE}Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_Row_NonSample_Less_200['Customer ID']}
    Log  ${POS_Sale_Row_NonSample_Less_200['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_NonSample_Less_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_NonSample_Less_200}


Automate POS Sale Transaction Validation With Non Sample SKU Greater Than $200 And Sample Less Than $200 In SF
    [Documentation]  Automate POS Sale transaction validation with non sample SKU greater than $200 and sample less than $200 in SF
    [Tags]  POS_Project_Sale
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    #Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    Search For The Customer On MyProject    910060611
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_NonSample_GreaterThan_200} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${POS_Sale_Row_Sample_Less_200} =  Read Specific Row From CSV File  ${CSV_Table}    1
    ${POS_Sale_Id} =  Set Variable  ${POS_Sale_Row_NonSample_GreaterThan_200['${SPACE}Transaction #${SPACE}${SPACE}']}
    ${POS_Sale_Id} =  Strip String    ${POS_Sale_Id}
    Validate Opportunity Details For The MyProject Customer With A Sale Created From POS  910060611   ${POS_Sale_Id}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_Sample_Less_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_NonSample_GreaterThan_200}
    Validate The POS Sale Transaction Sample Line Item Details In Saleforce   ${POS_Sale_Row_Sample_Less_200}

*** Keywords ***

Intialize Setup
    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait  15 seconds
    set suite variable  ${Implicit_Wait_Time}

Initialize Test Data
    [Arguments]  ${Scenario}

    IF    '${Scenario}' == 'MyProject_Quote_Opportunity'
            ${Authorization_Header_MyProject}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
            Set Test Variable    ${Authorization_Header_MyProject}


            ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
            log  ${Timestamp}

            ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
            ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
            ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
            ${Cust_Password} =  Catenate	    SEPARATOR=  TestAutomation123!
            ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
            ${Cust_Marketing_Opt_In} =  convert to boolean  True
            ${Cust_PhoneNumber} =  Generate Random String    length=9  chars=[NUMBERS]


            &{Cust_Data_Create_Dict} =  Create Dictionary
                                 ...    FirstName       ${Cust_First_Name}
                                 ...    LastName        ${Cust_Last_Name}
                                 ...    Email           ${Cust_Email_Id}
                                 ...    Password        ${Cust_Password}
                                 ...    CustomerType    ${Cust_CustType}
                                 ...    EmailOptIn      ${Cust_Marketing_Opt_In}
                                 ...    PhoneNumber     9${Cust_PhoneNumber}
                                 ...    CompanyName     Flooring
                                 ...    Address1        590 Cobb Ave NW
                                 ...    City            Kennesaw
                                 ...    State           GA
                                 ...    Zipcode         30144

            Set Test Variable    ${Cust_Data_Create_Dict}
    END


