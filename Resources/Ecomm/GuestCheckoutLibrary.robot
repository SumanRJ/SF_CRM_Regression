*** Settings ***
Documentation    All The Keywords Related To The Ecomm Guest Checkout Are Located Here

Resource        ../../PageObjects/EcommPageObjects/GuestCheckoutPage.robot
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot


*** Variables ***
${SKU_Number}            100047117

*** Keywords ***
Register A Customer In Ecomm Through Guest Checkout As
    [Documentation]    Creates Customer In Ecomm Through Guest Checkout
    [Arguments]    ${Customer_Type}
    Enter The SKU Number In The Search To Add The Item In the Cart   ${SKU_Number}
    Click On The Sku Item
    Add The Item To The Cart
    Checkout The Item And Continue As Guest
    Click Next To Enter Customer Billing Details
    Enter The Customer Details And Select Customer Type As  ${Cust_CustType_Ecomm}
    Enter The Customer Billing Details And Place The Order
    Verify Order Is Placed Successfully
    Sleep    60s

    
Enter The Customer Details And Select Customer Type As
    [Documentation]   Enter The Customer Details In The Checkout Page
    [Arguments]    ${Customer_Type}
    
    GuestCheckoutPage.Enter Customer FirstName
    GuestCheckoutPage.Enter Customer LastName
    Enter Customer Address
    GuestCheckoutPage.Enter Customer PhoneNumber
    GuestCheckoutPage.Enter Customer Email
    #GuestCheckoutPage.Suscribe To Email OptIn
    Run Keyword If  '${Cust_Marketing_Opt_In_Ecomm}' == 'False'
                    ...  GuestCheckoutPage.Unsuscribe From Email OptIn 
    
    Run Keyword If  '${Cust_Marketing_Opt_In_Ecomm}' == 'True'
                    ...  GuestCheckoutPage.Suscribe To Email OptIn 
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  GuestCheckoutPage.Select Customer Type As Homeowner  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  GuestCheckoutPage.Select Customer Type As Pro 
    

Enter Customer Address
    GuestCheckoutPage.Enter Customer Address1
    GuestCheckoutPage.Enter Customer City
    GuestCheckoutPage.Enter Customer State
    GuestCheckoutPage.Enter Customer Zipcode

Enter The Customer Billing Details And Place The Order
    GuestCheckoutPage.Enter Credit Card Number
    GuestCheckoutPage.Enter Name On The Card
    GuestCheckoutPage.Enter Expiration Date For The Card
    GuestCheckoutPage.Enter Security Code For The Card
    GuestCheckoutPage.Click On Place Order
    
    