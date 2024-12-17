*** Settings ***
Documentation   POC To Validate POS Sale Transactions In SF

Resource    ../../Resources/ATC/ATC_Common_Library.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
#Library    OperatingSystem
#Library    Process
Library   SSHLibrary
*** Variables ***
${POS_CSV_Dir}            \\corp-server1\\public\\AutomationTestReport\\Reports_from_2024\\December\\ConnectedCustomerQA
${POS_CSV_File}          CC_TransInfo12062024035551.csv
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

Automate Validation of sale transaction in SF with POS(Renorex) sale transaction data
    [Documentation]  Automate Validation of sale transaction in SF with POS(Renorex) sale transaction data
    [Tags]  SaleAbove2001
    Connect To The Remote POS Desktop

*** Keywords ***

Connect To The Remote POS Desktop
    Open Connection    ${POS_COMPUTER_NAME}    port=22
    Login   ${POS_USERNAME}   ${POS_PASSWORD}
    Sleep    5 s
    Close Connection
