*** Settings ***
Documentation   Validate POS Sale Transactions Sceanrios In SF. Author: Suman J
Force Tags      Regression

Resource    ../../Resources/ATC/ATC_Common_Library.robot
Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../../Resources/Salesforce/SalesforceOpportunityAPI.robot
Resource    ../../Resources/Salesforce/SalesforceLibrary.robot
Resource    ../../Resources/Salesforce/SalesforceSaleResponseAPI.robot
#Library    OperatingSystem
#Library    Process
Library   SSHLibrary

Suite Setup     Intialize Setup
Suite Teardown  Close All Browsers

*** Variables ***
${POS_CSV_Dir}           C:\\AutomationTestReport\\Reports_from_2025\\April\\ConnectedCustomerQA
${POS_CSV_File}          CC_TransInfo04302025101806.csv
${POS_COMPUTER_NAME}    FD-DSPOS-106
${POS_USERNAME}         FLOORDECOR\\posadmin
${POS_PASSWORD}         eO87Q2K9F6@TI:GNc_E?E2Qt
${MY_Project_Username}              102
${MY_Project_Password}              102
${MY_Project_Store}                 106
*** Test Cases ***

Automate Validation of sale transaction in SF with POS(Renorex) sale transaction data
    [Documentation]  Automate Validation of sale transaction in SF with POS(Renorex) sale transaction data
    [Tags]  SaleAbove200    ERP  TC-11092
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
    [Documentation]  Automate Validation of sale transaction for sample SKU greater than $200 in SF from POS - SKU Type is SM
    [Tags]  SaleSampleAbove200  CCERP-93  ERP   CCERP-1113   ERP_Bert   TC-11200   SC
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}/${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_Sample_Above_200} =  Read Specific Row From CSV File  ${CSV_Table}    2
    Log  ${POS_Sale_Row_Sample_Above_200}
    Log  ${POS_Sale_Row_Sample_Above_200['Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_Row_Sample_Above_200['Customer ID']}
    Log  ${POS_Sale_Row_Sample_Above_200['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_Sample_Above_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_Sample_Above_200}

Automate Validation of sale transaction for sample SKU with specific SKU number in SF from POS
    [Documentation]  Automate Validation of sale transaction for sample SKU with specific SKU number in SF from POS
    [Tags]   ERP   CCERP-1114   ERP_Bert   TC-11201   SC
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}/${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_Sample_Specific_SKU} =  Read Specific Row From CSV File  ${CSV_Table}    10
    Log  ${POS_Sale_Row_Sample_Specific_SKU}
    Log  ${POS_Sale_Row_Sample_Specific_SKU['Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_Row_Sample_Specific_SKU['Customer ID']}
    Log  ${POS_Sale_Row_Sample_Specific_SKU['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_Sample_Specific_SKU}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_Sample_Specific_SKU}

Automate Validation of sale transaction less than $200 in SF from POS
    [Documentation]  Reach out to POS Automation team, to create a non sample sale transaction with amount less than $200 for a customer.
    [Tags]  SaleNonSampleLess200  CCERP-94  ERP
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
    [Tags]  POS_Project_Sale  CCERP-342  ERP
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    Search For The Customer On MyProject    910060611
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_NonSample_GreaterThan_200} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${POS_Sale_Row_Sample_Less_200} =  Read Specific Row From CSV File  ${CSV_Table}    1
    ${POS_Sale_Id} =  Set Variable  ${POS_Sale_Row_NonSample_GreaterThan_200['${SPACE}Transaction #${SPACE}${SPACE}']}
    ${POS_Sale_Id} =  Strip String    ${POS_Sale_Id}
    Validate Opportunity Details For The MyProject Customer With A Sale Created From POS  910060611   ${POS_Sale_Id}  ${Oppor_Details_Expected_NonSampleGreaterThan200_Dict}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_Sample_Less_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_NonSample_GreaterThan_200}
    Validate The POS Sale Transaction Sample Line Item Details In Saleforce   ${POS_Sale_Row_Sample_Less_200}

Automate POS Sale transaction validation with non sample SKU less than $200 and sample greater than $200 in SF
    [Documentation]   Automate POS Sale transaction validation with non sample SKU less than $200 and sample greater than $200 in SF
    [Tags]  POS_Project_Sale_Sample  CCERP-343  ERP  TC-10646
    Initialize Test Data    MyProject_Quote_Opportunity
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}    ${MY_Project_Password}    ${MY_Project_Store}
    #Register A New Customer Through My Project  ${Cust_Data_Create_Dict}
    #Create New Project For The Customer
    Search For The Customer On MyProject    910061369
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_NonSample_LessThan_200} =  Read Specific Row From CSV File  ${CSV_Table}    1
    ${POS_Sale_Row_Sample_GreaterThan_200} =  Read Specific Row From CSV File  ${CSV_Table}    2
    ${POS_Sale_Id} =  Set Variable  ${POS_Sale_Row_NonSample_LessThan_200['Transaction #${SPACE}${SPACE}']}
    ${POS_Sale_Id} =  Strip String    ${POS_Sale_Id}
    Validate Opportunity Details For The MyProject Customer With A Sale Created From POS  910061369   ${POS_Sale_Id}  ${Oppor_Details_Expected_SampleGreaterThan200_Dict}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_Sample_GreaterThan_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_NonSample_LessThan_200}
    Validate The POS Sale Transaction Sample Line Item Details In Saleforce   ${POS_Sale_Row_Sample_GreaterThan_200}

Automate point events validation for PRO PPR contact in SF based on POS sale transaction
    [Documentation]  Automate point events for PRO PPR contact in SF based on POS sale transaction
    [Tags]  POS_SALE_PPR  CCERP-597  ERP  TC-9257
    Initialize Test Data    POS_SALE_PPREnroll_SF
    #Login TO Salesforce  qaautomation@flooranddecor.com.devint   ***REMOVED_SF_PASSWORD***
    #Search For The Contact In Salesforce   ${Cust_SF_Dict}
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_PPR_Row_NonSample_GreaterThan_200} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${POS_Sale_Id} =  Set Variable  ${POS_Sale_PPR_Row_NonSample_GreaterThan_200['Transaction #${SPACE}${SPACE}']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}
    Validate Point Event Details IN SF For The POS SALE PPR Contact   ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}

Automate POS Sale transaction validation with non sample SKU for PRO PPR contact in SF
    [Documentation]  Automate POS Sale transaction validation with non sample SKU for PRO PPR contact in SF
    [Tags]  POS_SALE_PPR  CCERP-1203  ERP  ERP_Bert  TC-11244  NR
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_PPR_Row_NonSample_SKU} =  Read Specific Row From CSV File  ${CSV_Table}    11
    Log  ${POS_Sale_PPR_Row_NonSample_SKU}
    Log  ${POS_Sale_PPR_Row_NonSample_SKU['Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_PPR_Row_NonSample_SKU['Customer ID']}
    Log  ${POS_Sale_PPR_Row_NonSample_SKU['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_PPR_Row_NonSample_SKU}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_PPR_Row_NonSample_SKU}


Automate Validation of sale transaction with non sample SKU greater than $200 and sample less than $200 in SF from POS for Pro
    [Documentation]  Automate Validation of sale transaction with non sample SKU greater than $200 and sample less than $200 in SF from POS for Pro
    [Tags]  ERP  CCERP-332
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_Row_NonSample_GreaterThan_200} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${POS_Sale_Row_Sample_Less_200} =  Read Specific Row From CSV File  ${CSV_Table}    1
    ${POS_Sale_Id} =  Set Variable  ${POS_Sale_Row_NonSample_GreaterThan_200['Transaction #${SPACE}${SPACE}']}
    ${POS_Sale_Id} =  Strip String    ${POS_Sale_Id}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_Row_Sample_Less_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_Row_NonSample_GreaterThan_200}
    Validate The POS Sale Transaction Sample Line Item Details In Saleforce   ${POS_Sale_Row_Sample_Less_200}

Automate POS Sale transaction validation when order is submitted through POS for HO contact in SF
    [Documentation]  Automate POS Sale transaction validation when order is submitted through POS for HO contact in SF
    [Tags]   CCERP-1209  ERP  ERP_Bert  TC-11245  SS
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_HO_Row_Sample_SKU} =  Read Specific Row From CSV File  ${CSV_Table}    0
    Log  ${POS_Sale_HO_Row_Sample_SKU}
    Log  ${POS_Sale_HO_Row_Sample_SKU['Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_HO_Row_Sample_SKU['Customer ID']}
    Log  ${POS_Sale_HO_Row_Sample_SKU['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_HO_Row_Sample_SKU}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_HO_Row_Sample_SKU}

Automate validation of sample SKU flag in Salesforce when order is submitted through POS using regular SKU
    [Documentation]  Automate validation of sample SKU flag in Salesforce when order is submitted through POS using regular SKU
    [Tags]   CCERP-1116  ERP  ERP_Bert  TC-11203  SS
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_PPR_Row_Sample_SKU} =  Read Specific Row From CSV File  ${CSV_Table}    0
    Log  ${POS_Sale_PPR_Row_Sample_SKU}
    Log  ${POS_Sale_PPR_Row_Sample_SKU['Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_PPR_Row_Sample_SKU['Customer ID']}
    Log  ${POS_Sale_PPR_Row_Sample_SKU['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_PPR_Row_Sample_SKU}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_PPR_Row_Sample_SKU}

Automate validation of sample SKU flag in Salesforce when order is submitted through POS using sample SKU based on combination of Dept, Qty and Sqft
    [Documentation]  Automate validation of sample SKU flag in Salesforce when order is submitted through POS using sample SKU based on combination of Dept, Qty and Sqft
    [Tags]  CCERP-1115  ERP  ERP_Bert  TC-11202  SS
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_HO_Row_Sample_SKU} =  Read Specific Row From CSV File  ${CSV_Table}    11
    Log  ${POS_Sale_HO_Row_Sample_SKU}
    Log  ${POS_Sale_HO_Row_Sample_SKU['Transaction #${SPACE}${SPACE}']}
    Log  ${POS_Sale_HO_Row_Sample_SKU['Customer ID']}
    Log  ${POS_Sale_HO_Row_Sample_SKU['${SPACE}Transaction Total']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_HO_Row_Sample_SKU}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_HO_Row_Sample_SKU}

Automate Point Events Validation For PRO PPR Contact In SF Based On POS Return Transaction
    [Documentation]  Automate point events validation for PRO PPR contact in SF based on POS return transaction
    [Tags]  CCERP-1272  ERP  TC-11281
    Initialize Test Data    POS_SALE_PPREnroll_SF
    #Login TO Salesforce  qaautomation@flooranddecor.com.devint   ***REMOVED_SF_PASSWORD***
    #Search For The Contact In Salesforce   ${Cust_SF_Dict}
    ${CSV_Table} =  Get The CSV Table From The CSV File  ${POS_CSV_Dir}\\${POS_CSV_File}
    Log  ${CSV_Table}
    ${POS_Sale_PPR_Row_NonSample_GreaterThan_200} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${POS_Sale_Id} =  Set Variable  ${POS_Sale_PPR_Row_NonSample_GreaterThan_200['Transaction #${SPACE}${SPACE}']}
    Validate The POS Sale Transaction Header Details In Saleforce   ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}
    Validate The POS Sale Transaction Line Item Details In Saleforce   ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}
    Validate Point Event Details IN SF For The POS SALE PPR Contact   ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}
    ${Point_Event_Details_Dict} =  Get The Point Event Details In SF For The POS SALE PPR Contact  ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}
    ${POS_Sale_Return_Body} =  Initialize Sale Data To Be Posted Through Sale API   ${POS_Sale_PPR_Row_NonSample_GreaterThan_200}
    ${SF_Authorization_Header} =  Get The Salesforce Authorization Token
    Post The Sale Through API  ${POS_Sale_Return_Body}  ${SF_Authorization_Header}
    Validate Point Event Details IN SF For The POS Return SALE   ${POS_Sale_Return_Body}  ${Point_Event_Details_Dict}
    Validate The Sale Line Item For POS Return Transaction  ${POS_Sale_Return_Body}  ${POS_Sale_Id}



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

            &{Oppor_Details_Expected_NonSampleGreaterThan200_Dict} =  Create Dictionary
                                 ...    StageName           Installation
                                 ...    ConvertedFlag       True
                                 ...    OpportunityStore    106 - Kennesaw


            Set Test Variable    ${Oppor_Details_Expected_NonSampleGreaterThan200_Dict}

            &{Oppor_Details_Expected_SampleGreaterThan200_Dict} =  Create Dictionary
                                 ...    StageName           Shopping
                                 ...    ConvertedFlag       False
                                 ...    OpportunityStore    106 - Kennesaw


            Set Test Variable    ${Oppor_Details_Expected_SampleGreaterThan200_Dict}
    END

    IF    '${Scenario}' == 'POS_SALE_PPREnroll_SF'
            &{Cust_SF_Dict} =  Create Dictionary
                                 ...    Email           testppr3192172025@test.com
                                 ...    FirstName       tespropprfn
                                 ...    LastName        tespropprln


            Set Test Variable    ${Cust_SF_Dict}
    END


