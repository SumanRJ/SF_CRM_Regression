*** Settings ***
Documentation    All The Keywords Related To The CRM API Are Located Here
Library          String
Library          RequestsLibrary
Resource         CRMAPIResponseValidate.robot
Resource         ../../Resources/FD_Global_Environment_Variables.robot

*** Variables ***


*** Keywords ***

Make A Get Request To ES CRM API TO Get Contact Details By Email for Internal DS
    [Documentation]  Sends A Get Request To The ES CRM Search Email API And Verifies Response Returned Is Successfull.
    [Arguments]     ${Customer_Email}

    ${Customer_Email_Parsed} =	Replace String	${Customer_Email}	@	%40
    ${Customer_Param} =  convert to string  email=${Customer_Email_Parsed}
    ${Authorization_Header_ESCRM}=  Create Dictionary  Ocp-Apim-Subscription-Key  ${Ocp_Apim_Subscription_Key}
    ${Customer_Response} =  GET   ${New_ES_CRM_API}/search-email  params=${Customer_Param}  headers=${Authorization_Header_ESCRM}
    should be true  ${Customer_Response.status_code} == 200
    set suite variable  ${Customer_Response}
    
Verify The Customer Contact Details In CRM Matches With Values Created Through Internal Design Services
    [Documentation]  The Customer Details Created Through Internal Design ServicesAre Verified In CRM For The Customer Email Passed
    
    Verify FirstName LastName From The Response Matches With The Values    ${Cust_First_Name_InternalDS}    ${Cust_Last_Name_InternalDS}
    Verify Email From The Response Matches With The Value    ${Cust_Email_Id_InternalDS}
    Verify CustomerType From The Response Matches With The Value    ${Cust_CustType_InternalDS}
    Verify IsPro Value From The Response Matches With The Value    ${Cust_Is_Pro_InternalDS}
    Verify Customer EmailMarketingOptIn Value From The Response Matches With The Value    ${Cust_Marketing_Opt_In_InternalDS}
    Verify Customer OriginSystem Value From The Response Matches With The value  ${Cust_OriginSystem_InternalDS}

    Run Keyword If  '${Cust_CustType_InternalDS}' == 'Homeowner'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType_HO_CRM_Expected}  
    
    Run Keyword If  '${Cust_CustType_InternalDS}' == 'Pro'
                    ...  Verify Customer ProSubType Value From The Response Matches With The Value    ${Cust_Pro_SubType}
    
#    Get EcommID Of The Customer In CRM
    Get The Customer Number Of The Customer From The Response

Delete The Customer From CRM Through Through API Internal DS
    [Documentation]    Deletes The Customer Number From CRM
    [Arguments]    ${Customer_Number}
    
    ${customer_param} =  convert to string  customerNumber=${Customer_Number}
    ${Authorization_Header_ESCRM}=  Create Dictionary  Ocp-Apim-Subscription-Key  ${Ocp_Apim_Subscription_Key}
    ${Customer_Response} =  DELETE   ${New_ES_CRM_API}/delete-customer  params=${Customer_Param}  headers=${Authorization_Header_ESCRM}
    should be true  ${Customer_Response.status_code} == 200

