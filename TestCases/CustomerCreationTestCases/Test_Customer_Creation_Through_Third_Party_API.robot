*** Settings ***

Documentation    Verify Customer Created Through Third Party Pickup Is Validated In CRM And SF

Resource    ../../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../../Resources/CRM/CRMAPILibrary.robot
Resource    ../../Resources/Salesforce/SalesforceDeleteCustomerAPI.robot


*** Variables ***
${TPP_URL}          https://flooranddecor--devint.sandbox.my.salesforce.com/services/apexrest/v1/thirdPartyPickup

*** Test Cases ***

Verify Customer Creation Through Third Party PickUp
    [Documentation]  Verify A Customer Is Created Through Third Party Pickup API And Validated In CRM And SF
    [Tags]  Regression_Customer_Creation  Smoke_Suite  Regression_Update  CRM_Regression

    Initialize Post Data For Third Party Pickup
    ${SF_Authorization_Header} =    Get The Salesforce Authorization Token
    ${Post_Response_TPP} =  Send A Post Request For Third Party Pickup  ${TPP_URL}  ${SF_Authorization_Header}  ${Post_Request_Body_TPP}
    Sleep    15s
    Make A Get Request To ES CRM API TO Get Contact Details By Email  ${Post_Request_Body_TPP['email']}
    Validate The Contact Created Through Third Party Pickup In CRM   ${Post_Request_Body_TPP}
    Validate The Contact Created Through Third Party Pickup In SF   ${Customer_Number_CRM}  ${Post_Request_Body_TPP}
    #Delete The Customer From CRM Through Through API    ${Customer_Number_CRM}
    #Delete The Customer From Salesforce Through API  ${Customer_Number_CRM}


*** Keywords ***

Initialize Post Data For Third Party Pickup

    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    ${Cust_First_Name} =  Catenate	SEPARATOR=	testFN
    ${Cust_Last_Name} =  Catenate	SEPARATOR=  testLN
    ${Cust_Email_Id} =  Catenate	    SEPARATOR=@  testfnts${Timestamp}  test.com
    ${Cust_CustType} =  Catenate	    SEPARATOR=  Homeowner
    ${Cust_Marketing_Opt_In} =  convert to boolean  False
    ${Cust_PhoneNumber} =  Generate Random String    length=10  chars=[NUMBERS]
    ${Cust_Origin_System} =  Set Variable  TPP API

    &{Post_Request_Body_TPP} =  Create Dictionary
                                ...     firstName=${Cust_First_Name}
                                ...     lastName=${Cust_Last_Name}
                                ...     phoneNumber=${Cust_PhoneNumber}
                                ...     email=${Cust_Email_Id}

    Set Test Variable    ${Post_Request_Body_TPP}
    Set Test Variable    ${Cust_CustType}
    Set Test Variable    ${Cust_Marketing_Opt_In}
    Set Test Variable    ${Cust_Origin_System}
