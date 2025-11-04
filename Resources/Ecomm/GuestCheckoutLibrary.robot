*** Settings ***
Documentation    All The Keywords Related To The Ecomm Guest Checkout Are Located Here

Resource        ../../PageObjects/EcommPageObjects/GuestCheckoutPage.robot
Resource        ../../PageObjects/EcommPageObjects/HomePage.robot


*** Variables ***
${SKU_Number}               100047117  #100885334  #100268952  #100047117

*** Keywords ***

Register A Customer In Ecomm Through Guest Checkout As
    [Documentation]    Creates Customer In Ecomm Through Guest Checkout
    [Arguments]    ${Customer_Type}
    Press Keys  NONE  ESC
    Enter The SKU Number In The Search To Add The Item In the Cart   ${SKU_Number}
    Click On The Sku Item
    Add The Item To The Cart
    Checkout The Item And Continue As Guest
    Enter The Purchaser Details
    Click On The Pickup Details Button
    Click Next To Enter Customer Billing Details
    Enter The Customer Details And Select Customer Type As  ${Cust_CustType_Ecomm}
    Enter The Customer Billing Details And Place The Order  ${Cust_Name_Ecomm}
    Verify Order Is Placed Successfully
    Sleep    30 s

Enter The Purchaser Details
    Enter Purchaser First Name   ${Cust_First_Name_Ecomm}
    Enter Purchaser Last Name   ${Cust_Last_Name_Ecomm}
    Enter Purchaser Email   ${Cust_Email_Id_Ecomm}
    Enter Purchaser Phone Number  ${Cust_PhoneNumber_Ecomm}

Register A Customer In Ecomm Website Through Guest Checkout
    [Documentation]    Creates Customer In Ecomm Through Guest Checkout
    [Arguments]    ${Customer_Data_Dict}
    Enter The SKU Number In The Search To Add The Item In the Cart   ${SKU_Number}
    Click On The Sku Item
    Add The Item To The Cart
    Checkout The Item And Continue As Guest
    Enter The Purchaser Details In The Checkout Page  ${Customer_Data_Dict}
    Click On The Pickup Details Button
    Click Next To Enter Customer Billing Details
    Enter The Customer Details In The Guest Checkout  ${Customer_Data_Dict}
    Enter The Customer Billing Details And Place The Order  ${Customer_Data_Dict['FirstName']}
    Verify Order Is Placed Successfully
    Sleep  45 seconds

Enter The Purchaser Details In The Checkout Page
    [Arguments]  ${Customer_Data_Dict}
    Enter Purchaser First Name   ${Customer_Data_Dict['FirstName']}
    Enter Purchaser Last Name   ${Customer_Data_Dict['LastName']}
    Enter Purchaser Email   ${Customer_Data_Dict['Email']}
    Enter Purchaser Phone Number  ${Customer_Data_Dict['PhoneNumber']}

Place The Order From The Checkout Page
    [Arguments]  ${Customer_Data_Dict}
    Checkout The Item And Continue As Guest
    Click Next To Enter Customer Billing Details
    Enter The Customer Details In The Guest Checkout  ${Customer_Data_Dict}
    Enter The Customer Billing Details And Place The Order  ${Customer_Data_Dict['FirstName']}
    Verify Order Is Placed Successfully
    Sleep  45 seconds

Place The Shipping Order From The Checkout Page
    [Arguments]  ${Customer_Data_Dict}
    Checkout The Item And Continue As Guest
    Enter The Customer Shipping Details In The Guest Checkout  ${Customer_Data_Dict}
    Click Next To Confirm Shipping Details And Enter Customer Billing Details
    Enter The Customer Billing Details And Place The Order  ${Customer_Data_Dict['FirstName']}
    Verify Order Is Placed Successfully
    Sleep  45 seconds

Register A Customer In Ecomm Website Through Guest Checkout Along With Third Party Pickup Details
    [Arguments]  ${Customer_Data_Dict}  ${TPP_Data_Dict}
    Enter The SKU Number In The Search To Add The Item In the Cart   ${SKU_Number}
    Click On The Sku Item
    Add The Item To The Cart
    Checkout The Item And Continue As Guest
    Enter The Purchaser Details In The Checkout Page  ${Customer_Data_Dict}
    Click On The Pickup Details Button
    Enter The Third Party Pickup Details  ${TPP_Data_Dict}
    Click Next To Enter Customer Billing Details
    Enter The Customer Details In The Guest Checkout  ${Customer_Data_Dict}
    Enter The Customer Billing Details And Place The Order  ${Customer_Data_Dict['FirstName']}
    Verify Order Is Placed Successfully
    Sleep  45 seconds

Enter The Third Party Pickup Details
    [Arguments]  ${Third_Party_Pickup_Dict}
    Click On Someone Else
    Enter Third Party FirstName  ${Third_Party_Pickup_Dict['FirstName']}
    Enter Third Party LastName  ${Third_Party_Pickup_Dict['LastName']}
    Enter Third Party Email  ${Third_Party_Pickup_Dict['Email']}
    Enter Third Party Phone  ${Third_Party_Pickup_Dict['PhoneNumber']}
    Click ADD Button For TPP Pickup

Enter The Customer Details And Select Customer Type As
    [Documentation]   Enter The Customer Details In The Checkout Page
    [Arguments]    ${Customer_Type}
    
    GuestCheckoutPage.Enter Customer FirstName  ${Cust_First_Name_Ecomm}
    GuestCheckoutPage.Enter Customer LastName  ${Cust_Last_Name_Ecomm}
    Enter Customer Address
    TRY
        GuestCheckoutPage.Enter Customer PhoneNumber  ${Cust_PhoneNumber_Ecomm}
        GuestCheckoutPage.Enter Customer Email  ${Cust_Email_Id_Ecomm}
    EXCEPT
        Log  Phone Number And Email Not Required AS its Already Entered
    END
    #GuestCheckoutPage.Enter Customer PhoneNumber  ${Cust_PhoneNumber_Ecomm}
    #GuestCheckoutPage.Enter Customer Email  ${Cust_Email_Id_Ecomm}
    #GuestCheckoutPage.Suscribe To Email OptIn
    Run Keyword If  '${Cust_Marketing_Opt_In_Ecomm}' == 'False'
                    ...  GuestCheckoutPage.Unsuscribe From Email OptIn 
    
    Run Keyword If  '${Cust_Marketing_Opt_In_Ecomm}' == 'True'
                    ...  GuestCheckoutPage.Suscribe To Email OptIn 
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Homeowner'
                    ...  GuestCheckoutPage.Select Customer Type As Homeowner  
    
    Run Keyword If  '${Cust_CustType_Ecomm}' == 'Pro'
                    ...  GuestCheckoutPage.Select Customer Type As Pro 

Enter The Customer Shipping Details In The Guest Checkout
    [Arguments]  ${Customer_Data_Dict}
    GuestCheckoutPage.Enter Shipping Customer FirstName  ${Customer_Data_Dict['FirstName']}
    GuestCheckoutPage.Enter Shipping Customer LastName  ${Customer_Data_Dict['LastName']}

    GuestCheckoutPage.Enter Shipping Customer Address1  ${Customer_Data_Dict['Address1']}
    GuestCheckoutPage.Enter Shipping Customer City  ${Customer_Data_Dict['City']}
    GuestCheckoutPage.Enter Shipping Customer State  ${Customer_Data_Dict['State']}
    GuestCheckoutPage.Enter Shipping Customer Zipcode  ${Customer_Data_Dict['Zipcode']}
    TRY
        GuestCheckoutPage.Enter Shipping Customer PhoneNumber  ${Customer_Data_Dict['PhoneNumber']}
    EXCEPT
        Log  Email and Phone Already Enetered
    END
    #GuestCheckoutPage.Suscribe To Email OptIn

Enter The Customer Details In The Guest Checkout
    [Arguments]  ${Customer_Data_Dict}
    GuestCheckoutPage.Enter Customer FirstName  ${Customer_Data_Dict['FirstName']}
    GuestCheckoutPage.Enter Customer LastName  ${Customer_Data_Dict['LastName']}

    GuestCheckoutPage.Enter Customer Address1  ${Customer_Data_Dict['Address1']}
    GuestCheckoutPage.Enter Customer City  ${Customer_Data_Dict['City']}
    GuestCheckoutPage.Enter Customer State  ${Customer_Data_Dict['State']}
    GuestCheckoutPage.Enter Customer Zipcode  ${Customer_Data_Dict['Zipcode']}
    TRY
        GuestCheckoutPage.Enter Customer PhoneNumber  ${Customer_Data_Dict['PhoneNumber']}
        GuestCheckoutPage.Enter Customer Email  ${Customer_Data_Dict['Email']}
    EXCEPT
        Log  Email and Phone Already Enetered
    END
    #GuestCheckoutPage.Suscribe To Email OptIn
    Run Keyword If  '${Customer_Data_Dict['EmailOptIn']}' == 'False'
                    ...  GuestCheckoutPage.Unsuscribe From Email OptIn

    Run Keyword If  '${Customer_Data_Dict['EmailOptIn']}' == 'True'
                    ...  GuestCheckoutPage.Suscribe To Email OptIn

    TRY
        Run Keyword If  '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
                    ...  GuestCheckoutPage.Select Customer Type As Homeowner

    EXCEPT
        Log   Customer Type Not Required
    END

    TRY
        Run Keyword If  '${Customer_Data_Dict['CustomerType']}' == 'Pro'
                    ...  GuestCheckoutPage.Select Customer Type As Pro

    EXCEPT
        Log  Customer Type Not Required
    END


Enter Customer Address
    GuestCheckoutPage.Enter Customer Address1  ${Cust_Address1_Ecomm}
    GuestCheckoutPage.Enter Customer City  ${Cust_City_Ecomm}
    GuestCheckoutPage.Enter Customer State  ${Cust_State_Ecomm}
    GuestCheckoutPage.Enter Customer Zipcode  ${Cust_Zipcode_Ecomm}

Enter The Customer Billing Details And Place The Order
    [Arguments]  ${Customer_Name}
    GuestCheckoutPage.Enter Credit Card Number
    GuestCheckoutPage.Enter Name On The Card  ${Customer_Name}
    GuestCheckoutPage.Enter Expiration Date For The Card
    GuestCheckoutPage.Enter Security Code For The Card
    GuestCheckoutPage.Click On Place Order
    
Update The Customer On Ecomm Through Billing Checkout Page
    [Arguments]  ${Customer_Data_Dict}
    Enter The SKU Number In The Search To Add The Item In the Cart   ${SKU_Number}
    Click On The Sku Item
    Add The Item To The Cart
    Checkout The Item
    Click Next To Enter Customer Billing Details
    TRY
       Add Or Update The Customer Details In The Billing Page  ${Customer_Data_Dict}
    EXCEPT
       Log  Customer Details Already added
    END
    Enter The Customer Billing Details And Place The Order  ${Customer_Data_Dict['Name']}
    Verify Order Is Placed Successfully
    Sleep    30s

Update The Pro Customer On Ecomm Through Billing Checkout Page
    [Arguments]  ${Customer_Data_Dict}
    Enter The SKU Number In The Search To Add The Item In the Cart   ${SKU_Number}
    Click On The Sku Item
    Add The Item To The Cart
    Checkout The Item
    Click Next To Enter Customer Billing Details
    Click On Edit And Update The Customer Details From The Billing Page  ${Customer_Data_Dict}
    Sleep    30s

Add Or Update The Customer Details In The Billing Page
    [Arguments]  ${Customer_Data_Dict}
    GuestCheckoutPage.Enter Customer FirstName  ${Customer_Data_Dict['FirstName']}
    GuestCheckoutPage.Enter Customer LastName  ${Customer_Data_Dict['LastName']}
    GuestCheckoutPage.Enter Customer Address1  ${Customer_Data_Dict['Address1']}
    GuestCheckoutPage.Enter Customer City  ${Customer_Data_Dict['City']}
    GuestCheckoutPage.Enter Customer State  ${Customer_Data_Dict['State']}
    GuestCheckoutPage.Enter Customer Zipcode  ${Customer_Data_Dict['Zipcode']}
    TRY
        GuestCheckoutPage.Enter Customer PhoneNumber  ${Customer_Data_Dict['PhoneNumber']}
        GuestCheckoutPage.Enter Customer Email  ${Customer_Data_Dict['Email']}
    EXCEPT
        Log  Already Entered Phone and Email
    END
    #GuestCheckoutPage.Suscribe To Email OptIn
    Run Keyword If  '${Customer_Data_Dict['EmailOptIn']}' == 'False'
                    ...  GuestCheckoutPage.Unsuscribe From Email OptIn

    Run Keyword If  '${Customer_Data_Dict['EmailOptIn']}' == 'True'
                    ...  GuestCheckoutPage.Suscribe To Email OptIn

    TRY
        IF    '${Customer_Data_Dict['CustomerType']}' == 'Homeowner'
            GuestCheckoutPage.Select Customer Type As Homeowner
        ELSE
            GuestCheckoutPage.Select Customer Type As Pro
        END
    EXCEPT
        Log  Customer Type Not Needed
    END

Click On Edit And Update The Customer Details From The Billing Page
    [Arguments]  ${Customer_Data_Dict}
    Sleep    5 s
    Click On Edit Purchaser Details Link
    Add Or Update The Purchaser Details  ${Customer_Data_Dict}
    Click On The Pickup Details Button
    Click On The Pickup Details Button
    Click Next To Enter Customer Billing Details
    Enter The Customer Billing Details On The Checkout Page And Place The Order  ${Customer_Data_Dict}
    Verify Order Is Placed Successfully

Add Or Update The Purchaser Details
    [Arguments]  ${Customer_Data_Dict}
    Enter Purchaser First Name   ${Customer_Data_Dict['FirstName']}
    Enter Purchaser Last Name   ${Customer_Data_Dict['LastName']}
    Enter Purchaser Email   ${Customer_Data_Dict['Email']}
    Enter Purchaser Phone Number  ${Customer_Data_Dict['PhoneNumber']}

Enter The Customer Billing Details On The Checkout Page And Place The Order
    [Arguments]  ${Customer_Data_Dict}
    GuestCheckoutPage.Enter Credit Card Number
    GuestCheckoutPage.Enter Name On The Card  ${Customer_Data_Dict['FirstName']}
    GuestCheckoutPage.Enter Expiration Date For The Card
    GuestCheckoutPage.Enter Security Code For The Card
    Run Keyword If  '${Customer_Data_Dict['EmailOptIn']}' == 'True'
                    ...  GuestCheckoutPage.Suscribe To Email OptIn
    GuestCheckoutPage.Click On Place Order

