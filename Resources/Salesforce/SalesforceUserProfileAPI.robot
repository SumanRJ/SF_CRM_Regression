*** Settings ***
Documentation    All The Keywords Related To The Saleforce User Profile API Are In Here
Library               RequestsLibrary
Library               BuiltIn

Resource    SalesforceContactAPI.robot

*** Variables ***

${SF_Query_URL}             https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/


*** Keywords ***

Validate The User Profile Created In SF
    [Arguments]  ${User_ATC_Dict}  ${User_Permission_Set}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce USER Profile API For The User And Verify The Response    ${User_ATC_Dict['WORK_EMAIL']}
    Verify User Federation ID From SF Matches With The ID From ATC   ${User_ATC_Dict['ID']}
    Verify User Active Flag From SF Matches With The Value   True
    Verify User Store Number From SF Matches With The Store Number From ATC   ${User_ATC_Dict['STORE']}

    Verify User Email From SF Matches With The Worker Email From ATC   ${User_ATC_Dict['WORK_EMAIL']}
    Verify User UserName From SF Matches With The Worker Email From ATC   ${User_ATC_Dict['WORK_EMAIL']}

    Verify User Associate ID From SF Matches With The Federation ID From ATC   ${User_ATC_Dict['ID']}
    Verify User Profile Name From SF Matches With The System Profile From ATC   ${User_ATC_Dict['SYSTEM_PROFILE']}
    Verify User Role Name From SF Matches With The System Profile From ATC   ${User_ATC_Dict['SYSTEM_PROFILE']}

    ${USER_ID} =  Get The User ID From SF For The User
    Validate The User Permission Set Matches With The Value   ${User_Permission_Set}  ${USER_ID}

Validate The User Profile Terminated In SF
    [Arguments]  ${User_ATC_Dict}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce USER Profile API For The User And Verify The Response    ${User_ATC_Dict['WORK_EMAIL']}
    Verify User Active Flag From SF Matches With The Value   False
    Verify User UserName From SF Matches Contains A Timestamp and Inactive

Validate The User Profile Updated In SF
    [Arguments]  ${User_ATC_Dict}  ${User_Permission_Set}
    Get The Salesforce Authorization Token
    Make A Get Request To The Salesforce USER Profile API For The User And Verify The Response    ${User_ATC_Dict['WORK_EMAIL']}
    Verify User Federation ID From SF Matches With The ID From ATC   ${User_ATC_Dict['ID']}
    Verify User Active Flag From SF Matches With The Value   True
    Verify User Store Number From SF Matches With The Store Number From ATC   ${User_ATC_Dict['STORE']}

    Verify User Email From SF Matches With The Worker Email From ATC   ${User_ATC_Dict['WORK_EMAIL']}
    Verify User UserName From SF Matches With The Worker Email From ATC   ${User_ATC_Dict['WORK_EMAIL']}

    Verify User Associate ID From SF Matches With The Federation ID From ATC   ${User_ATC_Dict['ID']}
    Verify User Profile Name From SF Matches With The System Profile From ATC   ${User_ATC_Dict['SYSTEM_PROFILE']}
    Verify User Role Name From SF Matches With The System Profile From ATC   ${User_ATC_Dict['SYSTEM_PROFILE']}

    ${USER_ID} =  Get The User ID From SF For The User
    Validate The User Permission Set Matches With The Value   ${User_Permission_Set}  ${USER_ID}


Verify User Federation ID From SF Matches With The ID From ATC
    [Arguments]  ${User_ATC_ID}
    ${User_Fed_ID_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["FederationIdentifier"]}
    log  ${User_Fed_ID_SF}
    run keyword and continue on failure  Should Contain  ${User_Fed_ID_SF}  ${User_ATC_ID}  msg=The Expected User FedId From SF Should Be ${User_ATC_ID} But The Value Is ${User_Fed_ID_SF}  ignore_case=True

Make A Get Request To The Salesforce USER Profile API For The User And Verify The Response
    [Arguments]  ${User_ATC_Email}
    ${SF_User_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Email,  Casesafeid__c,  FederationIdentifier,  UserRole.Name,  EmployeeNumber,  IsActive,  StoreNo__c,  Username,  Profile.Name,  Associate_ID__c  FROM  User  WHERE  Email='${User_ATC_Email}'
    ${GET_SF_User_Response} =  Get  url=${SF_Query_URL}  params=${SF_User_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_User_Response}
    set suite variable  ${GET_SF_User_Response}

Verify User Email From SF Matches With The Worker Email From ATC
    [Arguments]  ${User_ATC_WORK_EMAIL}
    ${User_Email_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["Email"]}
    log  ${User_Email_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${User_Email_SF}  ${User_ATC_WORK_EMAIL}  msg=The Expected User Email From SF Should Be ${User_ATC_WORK_EMAIL} But The Value Is ${User_Email_SF}  ignore_case=True

Verify User UserName From SF Matches With The Worker Email From ATC
    [Arguments]  ${User_ATC_WORK_EMAIL}
    ${User_UserName_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["Username"]}
    log  ${User_UserName_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${User_UserName_SF}  ${User_ATC_WORK_EMAIL}  msg=The Expected User Username From SF Should Be ${User_ATC_WORK_EMAIL} But The Value Is ${User_UserName_SF}  ignore_case=True

Verify User UserName From SF Matches Contains A Timestamp and Inactive
    ${User_UserName_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["Username"]}
    log  ${User_UserName_SF}

    ${Timestamp} =  Evaluate    '{dt.year}{dt.month}{dt.day}'.format(dt=datetime.datetime.now())    modules=datetime
    log  ${Timestamp}

    Run Keyword And Continue On Failure    Should Contain  ${User_UserName_SF}  inactive   ignore_case=True
    #Run Keyword And Continue On Failure    Should Contain  ${User_UserName_SF}  ${Timestamp}   ignore_case=True

Verify User Store Number From SF Matches With The Store Number From ATC
    [Arguments]  ${User_ATC_STORE}
    ${User_Store_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["StoreNo__c"]}
    log  ${User_Store_SF}
    ${User_ATC_STORE_Number} =  Convert To Number    ${User_ATC_STORE}
    Run Keyword And Continue On Failure    Should Be Equal As Numbers    ${User_Store_SF}    ${User_ATC_STORE_Number}

Verify User Active Flag From SF Matches With The Value
    [Arguments]  ${IsActive_Flag}
    ${User_ActiveFlag_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["IsActive"]}
    log  ${User_ActiveFlag_SF}
    run keyword and continue on failure  Should Be Equal As Strings  ${User_ActiveFlag_SF}  ${IsActive_Flag}  msg=The Expected User Active Flag From SF Should Be ${IsActive_Flag} But The Value Is ${User_ActiveFlag_SF}  ignore_case=True

Verify User Associate ID From SF Matches With The Federation ID From ATC
    [Arguments]  ${User_ATC_Federation_Id}
    ${User_Associate_ID_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["Associate_ID__c"]}
    log  ${User_Associate_ID_SF}

    ${User_ATC_Federation_Id_Number} =	Get Substring	${User_ATC_Federation_Id}	 -5
    run keyword and continue on failure  Should Be Equal As Strings  ${User_Associate_ID_SF}  ${User_ATC_Federation_Id_Number}  msg=The Expected User Associate ID From SF Should Be ${User_Associate_ID_SF} But The Value Is ${User_ATC_Federation_Id_Number}  ignore_case=True

Verify User Profile Name From SF Matches With The System Profile From ATC
    [Arguments]  ${User_ATC_SYSTEM_PROFILE}

    ${User_Profile_Name_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["Profile"]["Name"]}
    log  ${User_Profile_Name_SF}

    run keyword and continue on failure  Should Contain   ${User_ATC_SYSTEM_PROFILE}  ${User_Profile_Name_SF}

Verify User Role Name From SF Matches With The System Profile From ATC
    [Arguments]  ${User_ATC_SYSTEM_PROFILE}

    ${User_Role_Name_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["UserRole"]["Name"]}
    log  ${User_Role_Name_SF}

     ${User_Role_Name_ATC} =  Split String    ${User_ATC_SYSTEM_PROFILE}   separator=|
     ${User_Role_Name_ATC} =  Set Variable   ${User_Role_Name_ATC}[0]
     run keyword and continue on failure  Should Contain   ${User_Role_Name_SF}  ${User_Role_Name_ATC}

Get The User ID From SF For The User
    ${User_ID_SF} =  set variable  ${GET_SF_User_Response.json()['records'][0]["Casesafeid__c"]}
    RETURN  ${User_ID_SF}

Validate The User Permission Set Matches With The Value
    [Arguments]  ${User_Permission_Set_Expected}  ${USER_ID}
    Get The Salesforce Authorization Token
    ${USER_Permission_Set_SF} =  Get The User Permission Set From SF For The User  ${USER_ID}
    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${USER_Permission_Set_SF}    ${User_Permission_Set_Expected}

Get The User Permission Set From SF For The User
    [Arguments]  ${USER_ID}
    ${SF_User_ID_Query} =  CATENATE  SEPARATOR=+  q=SELECT  Id,  (  SELECT  PermissionSet.Label  FROM  PermissionSetAssignments  )  FROM  User  WHERE  Id='${USER_ID}'
    ${GET_SF_User_ID_Response} =  Get  url=${SF_Query_URL}  params=${SF_User_ID_Query}  headers=${SF_Authorization_Header}  expected_status=any
    Status Should Be    200    ${GET_SF_User_ID_Response}
    ${USER_Permission_Set_SF_1} =  Set Variable  ${GET_SF_User_ID_Response.json()['records'][0]["PermissionSetAssignments"]["records"][0]["PermissionSet"]["Label"]}
    ${USER_Permission_Set_SF_2} =  Set Variable  ${GET_SF_User_ID_Response.json()['records'][0]["PermissionSetAssignments"]["records"][1]["PermissionSet"]["Label"]}

    ${Str_USER_Permission_Set_SF_1} =	Replace String	${USER_Permission_Set_SF_1} 	${SPACE}	${EMPTY}
    ${Str_USER_Permission_Set_SF_2} =	Replace String	${USER_Permission_Set_SF_2} 	${SPACE}	${EMPTY}

    ${USER_Permission_Set_SF_1_Flag} =  Evaluate    '${Str_USER_Permission_Set_SF_1}'.isalpha()
    Log  ${USER_Permission_Set_SF_1_Flag}
    IF    ${USER_Permission_Set_SF_1_Flag}
         RETURN  ${USER_Permission_Set_SF_1}
    END

    RETURN  ${USER_Permission_Set_SF_2}
