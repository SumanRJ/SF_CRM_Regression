*** Settings ***
Documentation   POC To Validate POS Sale Transactions In SF

Resource    ../../Resources/ATC/ATC_Common_Library.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
#Library    OperatingSystem
#Library    Process
Library   SSHLibrary
*** Variables ***
${POS_CSV_Dir}           C:\\AutomationTestReport\\Reports_from_2025\\January\\ConnectedCustomerQA
${POS_CSV_File}          CC_TransInfo01172025025424.csv
${POS_COMPUTER_NAME}    FD-DSPOS-106
${POS_USERNAME}         FLOORDECOR\\posadmin
${POS_PASSWORD}         eO87Q2K9F6@TI:GNc_E?E2Qt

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


*** Keywords ***

