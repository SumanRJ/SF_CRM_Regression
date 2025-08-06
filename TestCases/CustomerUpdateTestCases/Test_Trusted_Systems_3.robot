*** Settings ***

Documentation       Validate Different Trusted Systems To Make The Updates and Verify The Customer Data Validations

Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Library               String
Library               DateTime
Resource              ../../Resources/Ecomm/EcommLibrary.robot
Resource              ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource              ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot
Resource              ../../Resources/MyProject/MyProjectCommonFunctions.robot
Resource              ../../Resources/CRM/CRMMyProjectValidations.robot
Resource              ../../Resources/Ecomm/GuestCheckoutLibrary.robot
Resource              ../../Resources/Ecomm/DesignServicesLibrary.robot
Resource              ../../Resources/CRM/CRMDesignAppointmentValidations.robot
Resource              ../../Resources/Salesforce/SalesforceDesignAppointmentValidations.robot
Resource              ../../Resources/IME/IMEAPI_Customer_Creation.robot
Resource              ../../Resources/FD_Global_Environment_Variables.robot
Resource              ../../Resources/Salesforce/SalesforceLibrary.robot

Suite Setup           Initialize Suite Variables
Suite Teardown        Cleanup Resources

*** Variables ***

#${BROWSER}                                     Chrome
#${ECOMM_URL}                                   https://storefront:***REMOVED_ECOMM_PASSWORD***@staging-web-flooranddecor.demandware.net/s/floor-decor/account
#${My_Project_URL}                              https://myproject-qa.app-dev.floordecor.com/login
${MY_Project_Username}                         102
${MY_Project_Password}                         102
${MY_Project_Store}                            104

*** Test Cases ***

TC1: Verify Trusted System For A HO Contact Without Email From Website Catalog Form
    [Documentation]  Create a Homeowner account without email id and with phone number through myproject,then using Catalog request
    ...  form add email id for that phone number.Should update email address on existing contact in CRM/SF.
    ...  Validate First name, last name, email id, phone number, origin system and last updated system fields.
    [Tags]  test_trustedsystem_catalogform_ho
    Initialize Test Data  Test_CatalogForm_HO
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request  ${Cust_Data_Update_Dict}
    Sleep  15 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated In Ecomm Through Catalog Request  ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through Catalog Request In Ecomm In Salesforce Through API's  ${Customer_Number}  ${Cust_Data_Expected_Dict}

    #Delete The Customer From Salesforce Through API    ${Customer_Number}
    #Delete The Customer From CRM Through Through API  ${Customer_Number}

TC2: Verify Trusted System For A PRO Contact From Website Catalog Form
    [Documentation]  Create a Pro account without Phone number and address data and with email id through myproject then using catalog request form,
    ...  add phone number for that email id and change address info other than what was there on contact.
    ...  Should update phone number  on existing contact in CRM/SF.Validate First name, last name, email id, phone number, address data, origin system and last updated system fields.
    [Tags]  test_trustedsystem_catalogform_pro
    Initialize Test Data  Test_CatalogForm_Pro
    ${Customer_Number} =    Create A New Customer On MyProject With Address Data   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request  ${Cust_Data_Update_Dict}
    Sleep  15 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated In Ecomm Through Catalog Request  ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through Catalog Request In Ecomm In Salesforce Through API's  ${Customer_Number}  ${Cust_Data_Expected_Dict}

TC3: Verify Trusted System For A Contact With Valid Email and Phone From Website Catalog Form
    [Documentation]  Create a Pro account without Phone number and address data and with email id through myproject then using catalog request form,
    ...  add phone number for that email id and change address info other than what was there on contact.
    ...  Should update phone number  on existing contact in CRM/SF.Validate First name, last name, email id, phone number, address data, origin system and last updated system fields.
    [Tags]  test_trustedsystem_catalogform
    Initialize Test Data  Test_CatalogForm
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Catalog Request  ${Cust_Data_Update_Dict}
    Sleep  15 seconds
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Verify The Customer Contact Details In CRM Matches With Values Updated In Ecomm Through Catalog Request  ${Cust_Data_Expected_Dict}
    Validate The Customer Contact Details Updated Through Catalog Request In Ecomm In Salesforce Through API's  ${Customer_Number}  ${Cust_Data_Expected_Dict}

TC4: Verify Trusted System For TPP API For A Contact Without EmailId
    [Documentation]  Create a  contact without email id and with phone number through myproject,
    ...  then using TPP API add email id for that phone number.Should update email address on existing contact in CRM/SF.
    ...  Validate First name, last name, email id, phone number, origin system and last updated system fields.
    [Tags]  test_trustedsystem_tpp  QAERP
    Initialize Test Data  Test_TPP_Blank_Email
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    ${SF_Authorization_Header} =    Get The Salesforce Authorization Token
    ${Post_Response_TPP} =  Send A Post Request For Third Party Pickup  ${TPP_URL}  ${SF_Authorization_Header}  ${Post_Request_Body_TPP}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Contact Updated Through Third Party Pickup In CRM  ${Cust_Data_Expected_Dict}
    Validate The Contact Updated Through Third Party Pickup In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

TC5: Verify Trusted System For TPP API For A Contact Without PhoneNumber
    [Documentation]  Create a Pro account without Phone number and address data and with email id through myproject.
     ...  then using TPP API, add phone number for that email id.Should update phone number on existing contact in CRM/SF.
     ...  Validate First name, last name, email id, phone number,origin system and last updated system fields.
    [Tags]  test_trustedsystem_tpp_blankphone  QAERP
    Initialize Test Data  Test_TPP_Blank_Phone
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    ${SF_Authorization_Header} =    Get The Salesforce Authorization Token
    ${Post_Response_TPP} =  Send A Post Request For Third Party Pickup  ${TPP_URL}  ${SF_Authorization_Header}  ${Post_Request_Body_TPP}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Contact Updated Through Third Party Pickup In CRM  ${Cust_Data_Expected_Dict}
    Validate The Contact Updated Through Third Party Pickup In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

TC6: Verify Trusted System For TPP API For A Contact With Email And Phone Number
    [Documentation]  Create a contact with email id and phone number .
    ...  Update first name, last name, email id on existing contact number through TPP API.
    ...  validate info should not updated in CRM/SF. Validate First name, last name, email id, phone number, origin system and last updated system fields.
    [Tags]  test_trustedsystem_tpp_noblank  QAERP
    Initialize Test Data  Test_TPP_No_Blank
    ${Customer_Number} =    Create A New Customer On MyProject   ${Cust_Data_Create_Dict}
    Sleep    15 seconds
    ${SF_Authorization_Header} =    Get The Salesforce Authorization Token
    ${Post_Response_TPP} =  Send A Post Request For Third Party Pickup  ${TPP_URL}  ${SF_Authorization_Header}  ${Post_Request_Body_TPP}
    Sleep    15s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Contact Updated Through Third Party Pickup In CRM  ${Cust_Data_Expected_Dict}
    Validate The Contact Updated Through Third Party Pickup In SF  ${Customer_Number}  ${Cust_Data_Expected_Dict}

TC7: Verify Trusted System For Newsletter Signup - Scenario 1
    [Documentation]   Create a Pro account with Phone number and address data and with email id and optin as false through
    ...  myproject then using News letter signup form, update first name for that email id.Should update first name on existing
    ...  contact in CRM/SF.Validate First name, last name, email id, phone number, optin (should be false )origin system and last updated system fields.
    [Tags]  test_trusted_newssignup  CRM_Regression

    Initialize Test Data  Test_NewsSignup_1
    ${Customer_Number} =    Create A New Customer On MyProject With Address Data  ${Cust_Data_Create_Dict}
    Open The Staging Ecomm
    Register A Customer In Ecomm Through Newsletter Signup    ${Cust_Data_NewsSignUp_Dict}
    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Existing Contact Updated In Newsletter Signup In ES CRM   ${Customer_Data_Expected_Dict}
    Validate The Existing Contact Updated In Newsletter Signup In SF   ${Customer_Number}  ${Customer_Data_Expected_Dict}

TC8: Verify Trusted System For Newsletter Signup - Scenario 2
    [Documentation]   Create a contact with email id and phone number.Update first name, last name, email id  fields on
    ...  existing contact number and validate information should not  be updated in CRM/SF.
    ...  Validate First name, last name, email id, phone number,email optin, origin system and last updated system fields.
    [Tags]  test_trusted_newssignup_2  CRM_Regression

    Initialize Test Data  Test_NewsSignup_2
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict}
    Sleep    15 s

    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response

    Open The Staging Ecomm
    Register A Customer In Ecomm Through Newsletter Signup    ${Cust_Data_NewsSignUp_Dict}
    Sleep  18 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Existing Contact Updated In Newsletter Signup In ES CRM   ${Customer_Data_Expected_Dict}
    Validate The Existing Contact Updated In Newsletter Signup In SF   ${Customer_Number}  ${Customer_Data_Expected_Dict}

TC9: Verify Trusted System For Newsletter Signup - Scenario 1 C2P
    [Documentation]   Create a account with Phone number and address data and with email id and optin as false through
    ...  myproject then using News letter signup form, update first name for that email id.Should update first name on existing
    ...  contact in CRM/SF.Validate First name, last name, email id, phone number, optin (should be false )origin system and last updated system fields.
    [Tags]  test_trusted_newssignup  CRM_Regression  TC9

    Initialize Test Data  Test_NewsSignup_1
    ${Customer_Number} =    Create A New Customer On MyProject With Address Data  ${Cust_Data_Create_Dict}
    Sleep    10 s

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Register A Customer In Ecomm Through Newsletter Signup    ${Cust_Data_NewsSignUp_Dict}
    Sleep    15 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Existing Contact Updated In Newsletter Signup In ES CRM   ${Customer_Data_Expected_Dict}
    Validate The Existing Contact Updated In Newsletter Signup In SF   ${Customer_Number}  ${Customer_Data_Expected_Dict}

TC10: Verify Trusted System For Newsletter Signup - Scenario 2 C2P
    [Documentation]   Create a contact with email id and phone number.Update first name, last name, email id  fields on
    ...  existing contact number and validate information should not  be updated in CRM/SF.
    ...  Validate First name, last name, email id, phone number,email optin, origin system and last updated system fields.
    [Tags]  test_trusted_newssignup_2  CRM_Regression  TC10

    Initialize Test Data  Test_NewsSignup_2
    Create A Contact In Salesforce  ${Cust_Create_Salesforce_Dict}
    Sleep    15 s

    Make A Get Request To ES CRM API TO Get Contact Details By Email    ${Cust_Create_Salesforce_Dict['Email']}
    ${Customer_Number} =  Get The Customer Number Of The Customer From The Response

    Login TO Salesforce  ${SF_Username}   ${SF_Password}
    Search For The Contact In Salesforce   ${Cust_SF_Dict}
    Enroll C2P In SF Through C2P Link on Contact

    Open The Staging Ecomm
    Register A Customer In Ecomm Through Newsletter Signup    ${Cust_Data_NewsSignUp_Dict}
    Sleep  10 s
    Make A Get Request To The ES CRM API To Get The Customer Contact Details    ${Customer_Number}
    Validate The Existing Contact Updated In Newsletter Signup In ES CRM   ${Customer_Data_Expected_Dict}
    Validate The Existing Contact Updated In Newsletter Signup In SF   ${Customer_Number}  ${Customer_Data_Expected_Dict}

*** Keywords ***
Initialize Test Data
    [Documentation]  Create Test Data For All Customer Update Scenarios In WebSite Design Appointment
    [Arguments]     ${Scenario}

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    IF  '${Scenario}' == 'Test_CatalogForm_HO'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True
        ${Cust_Email_Id_MyProject_Updated} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com

        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  Texas
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       Update ${Cust_First_Name_MyProject}
                             ...    LastName        Update ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject_Updated}
                             ...    CustomerType    Homeowner
                             ...    CompanyName     Updated ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject_Updated}
                             ...    CustomerType     Homeowner
                             ...    CompanyName      ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber      ${Cust_PhoneNumber_MyProject}
                             ...    LastUpdatedSystem   Website - Catalog
                             ...    OriginSystem     MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_CatalogForm'
        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  True

        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  Texas
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       Update ${Cust_First_Name_MyProject}
                             ...    LastName        Update ${Cust_Last_Name_MyProject}
                             ...    Email           update${Cust_Email_Id_MyProject}
                             ...    CustomerType    Homeowner
                             ...    CompanyName     Updated ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject}
                             ...    CustomerType     Homeowner
                             ...    CompanyName      ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber      ${Cust_PhoneNumber_MyProject}
                             ...    LastUpdatedSystem   Website - Catalog
                             ...    OriginSystem     MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END


    IF  '${Scenario}' == 'Test_CatalogForm_Pro'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Address1        11700 luna rd
                             ...    City            Dallas
                             ...    State           TX
                             ...    Zipcode         75234

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Marketing_Opt_In_Updated} =  convert to boolean  False

        ${Cust_Address1_Ecomm} =    Set Variable  11900 Research Rd
        ${Cust_City_Ecomm} =  Set Variable  Frisco
        ${Cust_State_Ecomm} =  Set Variable  Texas
        ${Cust_Zipcode_Ecomm} =  Set Variable  75033

        &{Cust_Data_Update_Dict} =  Create Dictionary
                             ...    FirstName       Update ${Cust_First_Name_MyProject}
                             ...    LastName        Update ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CompanyName     Updated ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber     ${Cust_PhoneNumber_Updated}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Address1        ${Cust_Address1_Ecomm}
                             ...    City            ${Cust_City_Ecomm}
                             ...    State           ${Cust_State_Ecomm}
                             ...    Zipcode         ${Cust_Zipcode_Ecomm}

        Set Test Variable    ${Cust_Data_Update_Dict}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject}
                             ...    CustomerType     Pro
                             ...    CompanyName      ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn       ${Cust_Marketing_Opt_In_Updated}
                             ...    PhoneNumber      ${Cust_PhoneNumber_Updated}
                             ...    LastUpdatedSystem   Website - Catalog
                             ...    OriginSystem     MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

     IF  '${Scenario}' == 'Test_TPP_Blank_Email'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}
        ${Cust_Email_Id_MyProject_Updated} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com

        &{Post_Request_Body_TPP} =  Create Dictionary
                                ...     firstName=${Cust_First_Name_MyProject} Updated
                                ...     lastName=${Cust_Last_Name_MyProject} Updated
                                ...     phoneNumber=${Cust_PhoneNumber_MyProject}
                                ...     email=${Cust_Email_Id_MyProject_Updated}

        Set Test Variable    ${Post_Request_Body_TPP}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject_Updated}
                             ...    PhoneNumber      ${Cust_PhoneNumber_MyProject}
                             ...    LastUpdatedSystem   TPP API
                             ...    OriginSystem     MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
     END

    IF  '${Scenario}' == 'Test_TPP_Blank_Phone'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  True
        ${Cust_PhoneNumber_MyProject} =  Set Variable  ${EMPTY}
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    ProSubType      Property Manager
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        ${Cust_PhoneNumber_Updated} =  Generate Random String    length=10  chars=[NUMBERS]

        &{Post_Request_Body_TPP} =  Create Dictionary
                                ...     firstName=${Cust_First_Name_MyProject} Updated
                                ...     lastName=${Cust_Last_Name_MyProject} Updated
                                ...     phoneNumber=${Cust_PhoneNumber_Updated}
                                ...     email=${Cust_Email_Id_MyProject}

        Set Test Variable    ${Post_Request_Body_TPP}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject}
                             ...    PhoneNumber      ${Cust_PhoneNumber_Updated}
                             ...    LastUpdatedSystem   TPP API
                             ...    OriginSystem     MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_TPP_No_Blank'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Homeowner
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Post_Request_Body_TPP} =  Create Dictionary
                                ...     firstName=${Cust_First_Name_MyProject} Updated
                                ...     lastName=${Cust_Last_Name_MyProject} Updated
                                ...     phoneNumber=${Cust_PhoneNumber_MyProject}
                                ...     email=update${Cust_Email_Id_MyProject}

        Set Test Variable    ${Post_Request_Body_TPP}

        &{Cust_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName        ${Cust_First_Name_MyProject}
                             ...    LastName         ${Cust_Last_Name_MyProject}
                             ...    Email            ${Cust_Email_Id_MyProject}
                             ...    PhoneNumber      ${Cust_PhoneNumber_MyProject}
                             ...    LastUpdatedSystem   TPP API
                             ...    OriginSystem     MyProject - Add Customer Page

        Set Test Variable    ${Cust_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_NewsSignup_1'

        ${Cust_First_Name_MyProject} =  Catenate	SEPARATOR=	testFN
        ${Cust_Last_Name_MyProject} =  Catenate	SEPARATOR=  testLN
        ${Cust_Email_Id_MyProject} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
        ${Cust_CustType_MyProject} =  Catenate	    SEPARATOR=  Pro
        ${Cust_CompanyName_MyProject} =  Set Variable  Flooring Services Company
        ${Cust_Marketing_Opt_In_MyProject} =  convert to boolean  False
        ${Cust_PhoneNumber_MyProject} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Name_MyProject} =  Catenate	    SEPARATOR=${SPACE}  ${Cust_First_Name_MyProject}  ${Cust_Last_Name_MyProject}

        &{Cust_Data_Create_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    ProSubType      Remodeler
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      ${Cust_Marketing_Opt_In_MyProject}
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    Address1        11700 luna rd
                             ...    City            Dallas
                             ...    State           TX
                             ...    Zipcode         75234

        Set Test Variable    ${Cust_Data_Create_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${Cust_First_Name_MyProject}
                             ...    LastName                ${Cust_Last_Name_MyProject}
                             ...    Email                   ${Cust_Email_Id_MyProject}
        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_NewsSignUp_Dict} =  Create Dictionary
                             ...    FirstName       Update ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}


        Set Test Variable    ${Cust_Data_NewsSignUp_Dict}

        &{Customer_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       ${Cust_First_Name_MyProject}
                             ...    LastName        ${Cust_Last_Name_MyProject}
                             ...    Email           ${Cust_Email_Id_MyProject}
                             ...    CustomerType    ${Cust_CustType_MyProject}
                             ...    CompanyName     ${Cust_CompanyName_MyProject}
                             ...    EmailOptIn      True
                             ...    PhoneNumber     ${Cust_PhoneNumber_MyProject}
                             ...    Name            ${Cust_Name_MyProject}
                             ...    OriginSystem    MyProject - Add Customer Page
                             ...    LastUpdatedSystem   Website - Newsletter

        Set Test Variable    ${Customer_Data_Expected_Dict}
    END

    IF  '${Scenario}' == 'Test_NewsSignup_2'

        ${Cust_PhoneNumber_Sf} =  Generate Random String    length=10  chars=[NUMBERS]
        ${Cust_Marketing_Opt_In} =  convert to boolean  False

        &{Cust_Create_Salesforce_Dict} =  Create Dictionary
                             ...    firstName               ${EMPTY}
                             ...    lastName                testln
                             ...    Email                   testfnts${Timestamp}@test.com
                             ...    Phone                   ${Cust_PhoneNumber_Sf}
                             ...    Customer_Type__c        Homeowner

        Set Test Variable    ${Cust_Create_Salesforce_Dict}

        &{Cust_SF_Dict} =  Create Dictionary
                             ...    FirstName               ${EMPTY}
                             ...    LastName                testln
                             ...    Email                   testfnts${Timestamp}@test.com
        Set Test Variable    ${Cust_SF_Dict}

        &{Cust_Data_NewsSignUp_Dict} =  Create Dictionary
                             ...    FirstName       testfn
                             ...    LastName        testln
                             ...    Email           ${Cust_Create_Salesforce_Dict['Email']}
                             ...    CustomerType    Homeowner

        Set Test Variable    ${Cust_Data_NewsSignUp_Dict}

        &{Customer_Data_Expected_Dict} =  Create Dictionary
                             ...    FirstName       testfn
                             ...    LastName        testln
                             ...    Email           ${Cust_Create_Salesforce_Dict['Email']}
                             ...    CustomerType    Homeowner
                             ...    EmailOptIn      True
                             ...    PhoneNumber     ${Cust_PhoneNumber_Sf}
                             ...    OriginSystem    Salesforce
                             ...    LastUpdatedSystem   Website - Newsletter

        Set Test Variable    ${Customer_Data_Expected_Dict}
    END

Initialize Suite Variables

    ${Implicit_Wait_Time} =  Set Selenium Implicit Wait	 18 seconds
    set global variable  ${Implicit_Wait_Time}

Cleanup Resources
    Close All Browsers

Create A New Customer On MyProject
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project   ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    RETURN  ${Customer_Number_MyProject}

Create A New Customer On MyProject With Address Data
    [Documentation]  Register A New Customer As Homeowner/Pro Through MyProject
    [Arguments]  ${Cust_Data_Dict}
    Open The MyProject App
    Login Into MyProject    ${MY_Project_Username}  ${MY_Project_Password}  ${MY_Project_Store}
    Register A New Customer Through My Project With Address Data    ${Cust_Data_Dict}
    ${Customer_Number_MyProject} =  Get The Customer Number From MyProject
    RETURN  ${Customer_Number_MyProject}