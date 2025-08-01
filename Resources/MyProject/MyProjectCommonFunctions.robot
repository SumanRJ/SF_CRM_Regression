*** Settings ***
Documentation   All The Common Reusable Functions Related To The MyProject App Are Located Here
Library    SeleniumLibrary
Library    String
Resource    ../../PageObjects/MyProjectPageObjects/LoginPage.robot
Resource    ../../PageObjects/MyProjectPageObjects/DashboardPage.robot
Resource    ../../PageObjects/MyProjectPageObjects/AddNewCustomerPage.robot
Resource    ../../PageObjects/MyProjectPageObjects/CustomersSearchScreenPage.robot
Resource    ../../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot
Resource    ../../PageObjects/MyProjectPageObjects/CreateNewProjectScreen.robot
Resource    ../../PageObjects/MyProjectPageObjects/ProjectDetailsScreen.robot
Resource    ../../PageObjects/MyProjectPageObjects/CreateNewQuoteScreen.robot
Resource    ../../PageObjects/MyProjectPageObjects/QuoteScreen.robot
Resource    ../../PageObjects/MyProjectPageObjects/BrowseProductsScreen.robot
Resource    ../../PageObjects/MyProjectPageObjects/CalculateQuantityScreen.robot
Resource    ../../PageObjects/MyProjectPageObjects/FulfillmentScreen.robot
Resource    ../../PageObjects/MyProjectPageObjects/StakeHoldersScreen.robot
Resource    ../../Resources/FD_Global_Environment_Variables.robot

*** Variables ***

${ROBOT_CI}                     False
${MY_Project_Username}          102
${MY_Project_Password}          102
*** Keywords ***

Open The MyProject App
    IF    '${ROBOT_CI}' == 'True'
        OPEN BROWSER  ${My_Project_URL}  ${BROWSER}    options=add_argument("--headless"); add_argument("--disable-gpu"); add_argument("window-size=1920,1080"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_experimental_option('excludeSwitches', ['enable-logging'])
    ELSE
        OPEN BROWSER  ${My_Project_URL}  ${BROWSER}    options=add_argument("--disable-gpu"); add_argument("--no-sandbox"); add_argument('--disable-dev-shm-usage'); add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_argument("--allow-running-insecure-content"); add_argument("--disable-features=InsecureDownloadWarnings"); add_argument("--disable-web-security"); add_experimental_option('excludeSwitches', ['enable-logging'])
        MAXIMIZE BROWSER WINDOW
    END

Close The MyProject App
    Close All Browsers

Login Into MyProject
    [Arguments]     ${Username}     ${Password}   ${Store}
    Verify MyProject Login Page Is Displayed
    Enter MyProject UserName    ${Username}
    Enter MyProject Password    ${Password}
    Enter MyProject Store       ${Store}
    Sleep    3 seconds
    Click MyProject Login Button


Register A New Customer Through My Project As
    [Arguments]  ${Customer_Type}
    Verify MyProject Welcome Screen
    Click on the Search Customers, Quotes, Projects button
    Click Create New Customer Button
    Input First Name    ${Cust_First_Name_MyProject}
    Input Last Name    ${Cust_Last_Name_MyProject}
    Input Phone Number    ${Cust_PhoneNumber_MyProject}
    Input Email Address    ${Cust_Email_Id_MyProject}
    IF    '${Cust_Marketing_Opt_In_MyProject}' == 'True'
        Select Email Opt In
    ELSE
        UnSelect Email Opt In
    END
    IF    '${Cust_CustType__MyProject}' == 'Homeowner'
         Click Customer Type Drop Down
         Click Custmer Type Homeowner
         Input Company Name     ${Cust_CompanyName_MyProject}
    END
    IF    '${Cust_CustType__MyProject}' == 'Pro'
         Click Customer Type Drop Down
         Click Customer Type Pro
         Select Customer Pro SubType   ${Cust_Pro_SubType_MyProject}
         Input Company Name     ${Cust_CompanyName_MyProject}
    END
    Click Create Customer On The Add New Customer
    Sleep    5 seconds

Register A New Customer Through My Project
    [Arguments]  ${Customer_Data_Dict}
    Verify MyProject Welcome Screen
    Click on the Search Customers, Quotes, Projects button
    Click Create New Customer Button
    Input First Name    ${Customer_Data_Dict['FirstName']}
    Input Last Name    ${Customer_Data_Dict['LastName']}
    Input Phone Number    ${Customer_Data_Dict['PhoneNumber']}
    Input Email Address    ${Customer_Data_Dict['Email']}
    IF    '${Customer_Data_Dict['EmailOptIn']}' == 'True'
        Select Email Opt In
    ELSE
        UnSelect Email Opt In
    END
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
         Click Customer Type Drop Down
         Click Custmer Type Homeowner
         Input Company Name     ${Customer_Data_Dict['CompanyName']}
    END
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
         Click Customer Type Drop Down
         Click Customer Type Pro
         Select Customer Pro SubType   ${Customer_Data_Dict['ProSubType']}
         Input Company Name     ${Customer_Data_Dict['CompanyName']}
    END
    Capture Page Screenshot     MyProject_Customer_Details.png

    Click Create Customer On The Add New Customer
    Sleep    5 seconds

Register A New Customer Through My Project With Address Data
    [Arguments]  ${Customer_Data_Dict}
    Verify MyProject Welcome Screen
    Click on the Search Customers, Quotes, Projects button
    Click Create New Customer Button
    Input First Name    ${Customer_Data_Dict['FirstName']}
    Input Last Name    ${Customer_Data_Dict['LastName']}
    Input Phone Number    ${Customer_Data_Dict['PhoneNumber']}
    Input Email Address    ${Customer_Data_Dict['Email']}
    IF    '${Customer_Data_Dict['EmailOptIn']}' == 'True'
        Select Email Opt In
    ELSE
        UnSelect Email Opt In
    END
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
         Click Customer Type Drop Down
         Click Custmer Type Homeowner
         Input Company Name     ${Customer_Data_Dict['CompanyName']}
    END
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
         Click Customer Type Drop Down
         Click Customer Type Pro
         Select Customer Pro SubType   ${Customer_Data_Dict['ProSubType']}
         Input Company Name     ${Customer_Data_Dict['CompanyName']}
    END
    Capture Page Screenshot     MyProject_Customer_Details.png
    Click On The Additional Information To Enter Address Data
    Enter MyProject Customer Address Line 1 Info  ${Customer_Data_Dict['Address1']}
    Enter MyProject Customer City  ${Customer_Data_Dict['City']}
    Enter MyProject Customer State  ${Customer_Data_Dict['State']}
    Enter MyProject Customer Zipcode  ${Customer_Data_Dict['Zipcode']}
    Click Create Customer On The Add New Customer
    Sleep    5 seconds

Search For The Customer On MyProject
    [Arguments]  ${Customer_Number}
    Verify MyProject Welcome Screen
    Click on the Search Customers, Quotes, Projects button
    Input Customer into Search Bar  ${Customer_Number}
    Click on Search Result

Update The Customer On MyProject
    [Arguments]  ${Customer_Number}  ${Customer_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Verify MyProject Welcome Screen
    Click on the Search Customers, Quotes, Projects button
    Input Customer into Search Bar  ${Customer_Number}
    Click on Search Result
    Click Edit Customer
    Input First Name    ${Customer_Data_Dict['FirstName']}
    Input Last Name    ${Customer_Data_Dict['LastName']}
    TRY
       Input Phone Number    ${Customer_Data_Dict['PhoneNumber']}
       Input Email Address    ${Customer_Data_Dict['Email']}
    EXCEPT
       Log  Customer Enrolled In C2P and Cant Update EMail And Phone
    END
    IF    '${Customer_Data_Dict['EmailOptIn']}' == 'True'
        Select Email Opt In
    ELSE
        UnSelect Email Opt In
    END
    ${Customer_Type} =  Get The Customer Type Value For The Customer
    ${Customer_Type_Lower} =    Convert To Lower Case   ${Customer_Type}
    ${Customer_Type_Data_Dict_Lower} =  Convert To Lower Case    ${Customer_Data_Dict['CustomerType']}
    IF    '${Customer_Type_Lower}' == '${Customer_Type_Data_Dict_Lower}'
        Log  The Customer Type Is Already Selected As ${Customer_Type_Data_Dict_Lower}
    ELSE
        Select Customer Type On Customer Edit Page   ${Customer_Data_Dict['CustomerType']}
    END
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
         Input Company Name     ${Customer_Data_Dict['CompanyName']}
    END
    IF    '${Customer_Data_Dict['CustomerType']}' == 'Pro'
         Select Customer Pro SubType   ${Customer_Data_Dict['ProSubType']}
         Input Company Name     ${Customer_Data_Dict['CompanyName']}
    END
    Capture Page Screenshot     MyProject_Customer_Details.png
    Click Save And Submit Button

Create New Project For The Customer
    Click on the Create New Project button
    CreateNewProjectScreen.Verify Create New Project Screen
    CreateNewProjectScreen.Click Add Rooms and Areas button
    CreateNewProjectScreen.Click the Kitchen Room
    CreateNewProjectScreen.Click the Floor Area
    CreateNewProjectScreen.Click Save New Project
    ProjectDetailsScreen.Verify Project Details screen

Create A New Stakeholder Contact For The Project
    [Arguments]  ${Stakeholder_Dict}
    ProjectDetailsScreen.Click On More Details Button
    IF    '${Stakeholder_Dict['CustomerType']}' == 'Pro'
        ProjectDetailsScreen.Click On Add Pro Link
    ELSE
        ProjectDetailsScreen.Click On Add People Link
    END
    StakeHoldersScreen.Enter Stakeholder First Name  ${Stakeholder_Dict['FirstName']}
    StakeHoldersScreen.Enter Stakeholder Last Name  ${Stakeholder_Dict['LastName']}
    StakeHoldersScreen.Enter Stakeholder Email  ${Stakeholder_Dict['Email']}
    StakeHoldersScreen.Enter Stakeholder Phone Number  ${Stakeholder_Dict['PhoneNumber']}
    StakeHoldersScreen.Click Submit Button To Register The Stakeholder

Update The Stakeholder Contact PhoneNumber For The Project
    [Arguments]  ${Stakeholder_Dict}
    ProjectDetailsScreen.Click On The MyPro Card To Update
    StakeHoldersScreen.Enter Stakeholder Phone Number  ${Stakeholder_Dict['PhoneNumber']}
    StakeHoldersScreen.Click Submit Button To Register The Stakeholder

Delete The Stakeholder Contact For The Project
    ProjectDetailsScreen.Click On The MyPro Card To Update
    StakeHoldersScreen.Click Remove Pro Button To Delete The Stakeholder

Create New Quote For The Customer
    ProjectDetailsScreen.Click Create New Quote button
    CreateNewQuoteScreen.Verify Create New Quote screen
    CreateNewQuoteScreen.Click on the Create Quote button
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Add Product button
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Search for a product
    BrowseProductsScreen.Click Search Result
    CalculateQuantityScreen.Verify Calculate Quantity screen
    CalculateQuantityScreen.Input eaches
    CalculateQuantityScreen.Click Add to Quote button
    QuoteScreen.Verify Quote Screen

Create A Remote Buy Quote For The Customer
    [Arguments]  ${RemoteBuy_Store_Zipcode}    ${RemoteBuy_Store_Num}
    ProjectDetailsScreen.Click Create New Quote button
    CreateNewQuoteScreen.Verify Create New Quote screen
    CreateNewQuoteScreen.Click on the Create Quote button
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Add Product button
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Search for a product With SKU  100655299
    BrowseProductsScreen.Click Search Result
    CalculateQuantityScreen.Verify Calculate Quantity screen
    CalculateQuantityScreen.Input eaches
    CalculateQuantityScreen.Select Fulfillment Type As Remote Buy And Select A Different Store  ${RemoteBuy_Store_Zipcode}  ${RemoteBuy_Store_Num}
    CalculateQuantityScreen.Click Add to Quote button
    QuoteScreen.Verify Quote Screen
    Sleep    5 s
    QuoteScreen.Click Estimate Total And Taxes

Create A New Quote For The Customer
    [Arguments]  ${Quote_Type}
    ProjectDetailsScreen.Click Create New Quote button
    CreateNewQuoteScreen.Verify Create New Quote screen
    CreateNewQuoteScreen.Click on the Create Quote button
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Add Product button
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Search for a product With SKU  100655299
    BrowseProductsScreen.Click Search Result
    CalculateQuantityScreen.Verify Calculate Quantity screen
    CalculateQuantityScreen.Input eaches
    IF    '${Quote_Type}' == 'Remote Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Remote Buy And Select A Different Store  30144  106
    END
    IF    '${Quote_Type}' == 'Storage Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Storage Buy
    END
    IF    '${Quote_Type}' == 'Take With'
        CalculateQuantityScreen.Select Fulfillment Type As Take With
    END

    CalculateQuantityScreen.Click Add to Quote button
    QuoteScreen.Verify Quote Screen
    Sleep    5 s
    QuoteScreen.Click Estimate Total And Taxes

Create A Quick Quote From MyProject App
    QuoteScreen.Click On Quotes Tab
    CreateNewQuoteScreen.Click On The Create New Quote Button
    Sleep    3 s
    Capture Page Screenshot   Quote_Details_MyProject.png
    ${MyProject_OrderID} =  Get The OrderId From The Quote Screen
    RETURN  ${MyProject_OrderID}

Override The Price For SKU On The Quote
     Click On The Quote SKU To Update
     Sleep    10 s
     ${SKU_Each_Price} =  Get The SKU Each Price From The Quote Page
     ${SKU_Each_Price} =  Convert To Number    ${SKU_Each_Price}
     ${SKU_Each_Price_Overide} =  Evaluate    ${SKU_Each_Price} + 1.00
     Input SKU Override Price  ${SKU_Each_Price_Overide}
     CalculateQuantityScreen.Click Save And Update button
     QuoteScreen.Verify Quote Screen
     Sleep    5 s
     QuoteScreen.Click Estimate Total And Taxes
     RETURN  ${SKU_Each_Price_Overide}

Update The Quote For The Customer
    [Arguments]  ${Quote_Type}
    Click On The Quote SKU To Update
    CalculateQuantityScreen.Input Quantity  15
    IF    '${Quote_Type}' == 'Remote Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Remote Buy And Select A Different Store    $Zipcode    $Store_Number
    END
    IF    '${Quote_Type}' == 'Storage Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Storage Buy
    END
    CalculateQuantityScreen.Click Save And Update button
    QuoteScreen.Verify Quote Screen
    Sleep    5 s
    QuoteScreen.Click Estimate Total And Taxes

Add Another Product To The Existing Quote
    [Arguments]  ${Quote_Type}  ${SKU_Number2}
    QuoteScreen.Click Add Product button
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Search for a product With SKU  ${SKU_Number2}
    BrowseProductsScreen.Click Search Result
    CalculateQuantityScreen.Verify Calculate Quantity screen
    CalculateQuantityScreen.Input eaches
    IF    '${Quote_Type}' == 'Remote Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Remote Buy And Select A Different Store
    END
    IF    '${Quote_Type}' == 'Storage Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Storage Buy
    END
    CalculateQuantityScreen.Click Add to Quote button
    QuoteScreen.Verify Quote Screen
    Sleep    5 s
    QuoteScreen.Click Estimate Total And Taxes

Create A New Quote With A SKU And Fullfillment Type For The Customer
    [Arguments]  ${Quote_Type}  ${SKU_Number}  ${Shipping_Data_Dict}
    ProjectDetailsScreen.Click Create New Quote button
    CreateNewQuoteScreen.Verify Create New Quote screen
    CreateNewQuoteScreen.Click on the Create Quote button
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Add Product button
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Search for a product With SKU  ${SKU_Number}
    BrowseProductsScreen.Click Search Result
    CalculateQuantityScreen.Verify Calculate Quantity screen
    CalculateQuantityScreen.Input eaches
    IF    '${Quote_Type}' == 'Remote Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Remote Buy And Select A Different Store  30144  106
    END
    IF    '${Quote_Type}' == 'Storage Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Storage Buy
    END
     IF    '${Quote_Type}' == 'Shipping'
        CalculateQuantityScreen.Select Fulfillment Type As Shipping And Enter The Shipping Address  ${Shipping_Data_Dict}
    END
    CalculateQuantityScreen.Click Add to Quote button
    QuoteScreen.Verify Quote Screen
    Sleep    5 s
    QuoteScreen.Click Estimate Total And Taxes

Create A New Quote With Multi SKU For The Customer
    [Arguments]  ${Quote_Type}  ${SKU_Number1}  ${SKU_Number2}
    ProjectDetailsScreen.Click Create New Quote button
    CreateNewQuoteScreen.Verify Create New Quote screen
    CreateNewQuoteScreen.Click on the Create Quote button
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Add Product button
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Search for a product With SKU  ${SKU_Number1}
    BrowseProductsScreen.Click Search Result
    CalculateQuantityScreen.Verify Calculate Quantity screen
    CalculateQuantityScreen.Input eaches
    IF    '${Quote_Type}' == 'Remote Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Remote Buy And Select A Different Store  30144  106
    END
    IF    '${Quote_Type}' == 'Storage Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Storage Buy
    END
    CalculateQuantityScreen.Click Add to Quote button
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Add Product button
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Verify Browse Products screen
    BrowseProductsScreen.Search for a product With SKU  ${SKU_Number2}
    BrowseProductsScreen.Click Search Result
    CalculateQuantityScreen.Verify Calculate Quantity screen
    CalculateQuantityScreen.Input eaches
    IF    '${Quote_Type}' == 'Remote Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Remote Buy And Select A Different Store  30144  106
    END
    IF    '${Quote_Type}' == 'Storage Buy'
        CalculateQuantityScreen.Select Fulfillment Type As Storage Buy
    END
    CalculateQuantityScreen.Click Add to Quote button
    QuoteScreen.Verify Quote Screen
    Sleep    5 s
    QuoteScreen.Click Estimate Total And Taxes

Create SB Fulfillment Type For The Quote
    QuoteScreen.Click Edit Fulfillment button
    FulfillmentScreen.Verify Fulfillment Screen
    FulfillmentScreen.Click Select All link
    FulfillmentScreen.Click Choose Fulfillment for Selected Items dropdown
    FulfillmentScreen.Click Storage Buy Fulfillment type
    FulfillmentScreen.Click Save and Update
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Estimate Total And Taxes

Create TakeWith Fulfillment Type For The Quote
    QuoteScreen.Click Edit Fulfillment button
    FulfillmentScreen.Verify Fulfillment Screen
    FulfillmentScreen.Click Select All link
    FulfillmentScreen.Click Choose Fulfillment for Selected Items dropdown
    FulfillmentScreen.Click Take With Fulfillment type
    FulfillmentScreen.Click Save and Update
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Estimate Total And Taxes

Create Remote Buy Fulfillment Type For The Quote
    QuoteScreen.Click Edit Fulfillment button
    FulfillmentScreen.Verify Fulfillment Screen
    FulfillmentScreen.Click Select All link
    FulfillmentScreen.Click Choose Fulfillment for Selected Items dropdown
    FulfillmentScreen.Click Remote Buy Fulfillment type
    FulfillmentScreen.Click Save and Update
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Click Estimate Total And Taxes

Create Shipping Fulfillment Type For The Quote
    [Arguments]  ${Shipping_Data_Dict}
    QuoteScreen.Click Edit Fulfillment button
    FulfillmentScreen.Verify Fulfillment Screen
    FulfillmentScreen.Click Select All link
    FulfillmentScreen.Click Choose Fulfillment for Selected Items dropdown
    FulfillmentScreen.Click Shipping Fulfillment Type
    FulfillmentScreen.Click Save and Update
    QuoteScreen.Verify Quote Screen
    QuoteScreen.Add Shipping Address For The Quote  ${Shipping_Data_Dict}
    QuoteScreen.Click Estimate Shipping And Taxes


Get The Quote Details From MyProject APP
    Capture Page Screenshot   Quote_Details_MyProject.png
    ${MyProject_OrderID} =  Get The OrderId From The Quote Screen
    ${SKU_Number} =  Get The SKU Number From The Quote Screen
    ${SKU_Description} =  Get The SKU Desc From The Quote Screen
    ${SKU_Total_Price} =  Get The Total Price For The SKU On The Quote
    ${SKU_Each_Price} =  Get The SKU Price On One Each
    ${SKU_Qty} =  Get The SKU Qty For The Line Item
    ${Quote_SubTotal} =  Get The SubTotal On The Order For the Quote
    ${Quote_Tax} =  Get The Tax On The Order For the Quote
    ${Quote_Total_With_Tax} =  Get The Total Price With Tax For The Quote
    ${Quote_Creation_Date} =  Get The Creation Date For the Quote
    ${Quote_Fullfillment_Store_Num} =  Get The Fulfillment Store For The Quote

    &{Quote_Details_Dict} =  Create Dictionary
                                 ...    QuoteId                 ${MyProject_OrderID}
                                 ...    AssociateName           System Administrator
                                 ...    CreatedBySystem         MY_Project
                                 ...    AssociateId             102
                                 ...    QuoteCreationDate       ${Quote_Creation_Date}
                                 ...    QuoteSubTotal           ${Quote_SubTotal}
                                 ...    QuoteTax                ${Quote_Tax}
                                 ...    QuoteTotalPrice         ${Quote_SubTotal}
                                 ...    QuoteGrandTotal         ${Quote_Total_With_Tax}
                                 ...    QuoteFullfillmentStore  ${Quote_Fullfillment_Store_Num}
                                 ...    SKUNumber               ${SKU_Number}
                                 ...    SKUDescription          ${SKU_Description}
                                 ...    SKUQuantity             ${SKU_Qty}
                                 ...    SKUTotalPrice           ${SKU_Total_Price}
                                 ...    SKUEachPrice            ${SKU_Each_Price}

    RETURN  ${Quote_Details_Dict}

Get The Multi SKU Quote Details From MyProject APP
    Capture Page Screenshot   Quote_Details_MyProject.png
    ${MyProject_OrderID} =  Get The OrderId From The Quote Screen

    ${SKU_Number} =  Get The SKU Number From The Quote Screen
    ${SKU_Description} =  Get The SKU Desc From The Quote Screen
    ${SKU_Total_Price} =  Get The Total Price For The SKU On The Quote
    ${SKU_Each_Price} =  Get The SKU Price On One Each
    ${SKU_Qty} =  Get The SKU Qty For The Line Item

    ${SKU_Number2} =  Get The Second SKU Number From The Quote Screen
    ${SKU_Description2} =  Get The Second SKU Desc From The Quote Screen
    ${SKU_Total_Price2} =  Get The Total Price For The Second SKU On The Quote
    ${SKU_Each_Price2} =  Get The Second SKU Price On One Each

    ${Quote_SubTotal} =  Get The SubTotal On The Order For the Quote
    ${Quote_Tax} =  Get The Tax On The Order For the Quote
    ${Quote_Total_With_Tax} =  Get The Total Price With Tax For The Quote
    ${Quote_Creation_Date} =  Get The Creation Date For the Quote
    ${Quote_Fullfillment_Store_Num} =  Get The Fulfillment Store For The Quote

    &{Quote_Details_Dict} =  Create Dictionary
                                 ...    QuoteId                 ${MyProject_OrderID}
                                 ...    AssociateName           System Administrator
                                 ...    CreatedBySystem         MY_Project
                                 ...    AssociateId             102
                                 ...    QuoteCreationDate       ${Quote_Creation_Date}
                                 ...    QuoteSubTotal           ${Quote_SubTotal}
                                 ...    QuoteTax                ${Quote_Tax}
                                 ...    QuoteTotalPrice         ${Quote_SubTotal}
                                 ...    QuoteGrandTotal         ${Quote_Total_With_Tax}
                                 ...    QuoteFullfillmentStore  ${Quote_Fullfillment_Store_Num}
                                 ...    SKUNumber               ${SKU_Number}
                                 ...    SKUDescription          ${SKU_Description}
                                 ...    SKUQuantity             ${SKU_Qty}
                                 ...    SKUTotalPrice           ${SKU_Total_Price}
                                 ...    SKUEachPrice            ${SKU_Each_Price}
                                 ...    SKUNumber2              ${SKU_Number2}
                                 ...    SKUDescription2         ${SKU_Description2}
                                 ...    SKUQuantity2            10
                                 ...    SKUTotalPrice2          ${SKU_Total_Price2}
                                 ...    SKUEachPrice2           ${SKU_Each_Price2}

    RETURN  ${Quote_Details_Dict}

Get The Shipping Quote Details From MyProject APP
    Capture Page Screenshot   Quote_Details_MyProject.png
    ${MyProject_OrderID} =  Get The OrderId From The Quote Screen
    ${SKU_Number} =  Get The SKU Number From The Quote Screen
    ${SKU_Description} =  Get The SKU Desc From The Quote Screen
    ${SKU_Total_Price} =  Get The Total Price For The SKU On The Quote
    ${SKU_Each_Price} =  Get The SKU Price On One Each

    ${Quote_SubTotal} =  Get The SubTotal On The Order For the Quote
    ${Quote_Tax} =  Get The Tax On The Order For the Quote
    ${Quote_Total_With_Tax} =  Get The Total Price With Tax For The Quote
    ${Quote_Creation_Date} =  Get The Creation Date For the Quote
    ${Quote_Fullfillment_Store_Num} =  Get The Fulfillment Store For The Quote
    ${Shipping_Carrier} =  Get The Shipping Carrier Type For The Quote
    ${Shipping_Address1} =  Get The Shipping Address1 For The Quote
    ${Shipping_Zipcode} =  Get The Shipping Zipcode For The Quote
    ${Fulfillment_Store_Num} =  Get The Shipping Fullfillment Store
    ${Quote_Shipping_Tax} =  Get The Shipping Tax For The Quote

    &{Quote_Details_Dict} =  Create Dictionary
                                 ...    QuoteId                 ${MyProject_OrderID}
                                 ...    AssociateName           System Administrator
                                 ...    CreatedBySystem         MY_Project
                                 ...    AssociateId             102
                                 ...    QuoteCreationDate       ${Quote_Creation_Date}
                                 ...    QuoteSubTotal           ${Quote_SubTotal}
                                 ...    QuoteTax                ${Quote_Tax}
                                 ...    QuoteShippingTax        ${Quote_Shipping_Tax}
                                 ...    QuoteTotalPrice         ${Quote_SubTotal}
                                 ...    QuoteGrandTotal         ${Quote_Total_With_Tax}
                                 ...    QuoteFullfillmentStore  ${Fulfillment_Store_Num}
                                 ...    SKUNumber               ${SKU_Number}
                                 ...    SKUDescription          ${SKU_Description}
                                 ...    SKUQuantity             10
                                 ...    SKUTotalPrice           ${SKU_Total_Price}
                                 ...    SKUEachPrice            ${SKU_Each_Price}
                                 ...    ShippingCarrier         ${Shipping_Carrier}
                                 ...    ShippingAddress1        ${Shipping_Address1}
                                 ...    ShippingZipcode         ${Shipping_Zipcode}
                                 ...    FulfillmentDeliveryType  Shipping

    RETURN  ${Quote_Details_Dict}

Get The Project Details From The Overview Page

    ${MyProject_ReferenceID} =  Get The ProjectReferenceId From The Quote Screen
    Click On Rooms Tab
    ${Project_RoomType} =  Get The Project Room Type From The Project Screen
    ${Project_AreaType} =  Get The Project Area Type From The Project Screen

    &{Project_Details_Dict} =  Create Dictionary
                                 ...    ProjectReferenceId      ${MyProject_ReferenceID}
                                 ...    ProjectRoomType         ${Project_RoomType}
                                 ...    ProjectRoomAreaType         ${Project_AreaType}


    RETURN  ${Project_Details_Dict}

Add New Room And Area To The Project
    CreateNewProjectScreen.Click Add Room Link
    CreateNewProjectScreen.Click the Living Room
    CreateNewProjectScreen.Click the Second Floor Area

