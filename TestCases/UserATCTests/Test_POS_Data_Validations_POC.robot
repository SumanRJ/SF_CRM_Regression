*** Settings ***
Documentation   POC To Validate POS Sale Transactions In SF

Resource    ../../Resources/ATC/ATC_Common_Library.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot

*** Variables ***
${POS_CSV_Dir}           ./TestCases/UserATCTests


*** Test Cases ***

Validate POS Sale Tranactions From Ranorex Execution Output CSV File
    [Documentation]  Each POS Sale Transaction From The CSV File Is Validated in SF
    [Tags]  POS
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}/Part_1a_TransInfo10282024081627.csv
    #${row}=    Get Table Row    ${table}    ${row_int}
    Log  ${CSV_Table.size}
    #Log Many    ${row}
    FOR    ${counter}    IN RANGE    0    ${CSV_Table.size}
        ${POS_Sale_Row} =  Read Specific Row From CSV File  ${CSV_Table}    ${counter}
        Log  ${POS_Sale_Row}
        Log  ${POS_Sale_Row['${SPACE}Transaction #${SPACE}${SPACE}']}
        Log  ${POS_Sale_Row['Customer ID']}
        Log  ${POS_Sale_Row['Transaction Total']}
        Validate The POS Sale Transaction In Saleforce   ${POS_Sale_Row}
    END
