*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Library    String
Resource   ProjectRoomsAPI.robot
Resource   ProjectAreasAPI.robot

#Declare test data for Project creation
*** Variables ***

*** Keywords ***

Intialize Post Data For Project Creation
    [Arguments]  ${expected_customernumber}

    ${Associate_Details}=    Create Dictionary
                             ...  id         102

    ${CreatedBy_User}=       Create Dictionary
                             ...   name        System Administrator
                             ...   id          102
                             ...   type        ASSOCIATE
                             ...   system      MY_PROJECT

    ${Initiating_Customer}=  Create Dictionary
                             ...   customerNumber   ${expected_customernumber}
                             ...   name             TestFn TestLn
                             ...   role             HOMEOWNER

    ${Last_Modified_By}=     Create Dictionary
                             ...   name        System Administrator
                             ...   id          102
                             ...   timestamp   102020-11-16T14:09:34.064
                             ...   type        ASSOCIATE
                             ...   system      MY_PROJECT


    ${Post_Body_ProjectCreation}=    Create Dictionary
                                     ...    name                 ${expected_projectname}
                                     ...    jobName              Auto_Project_Test
                                     ...    jobNumber            8120221005
                                     ...    note                 Project Creation Note
                                     ...    associate            ${Associate_Details}
                                     ...    initiatingCustomer   ${Initiating_Customer}
                                     ...    createdBy            ${CreatedBy_User}
                                     ...    store                104

    Set Test Variable    ${Post_Body_ProjectCreation}
    [Return]    ${Post_Body_ProjectCreation}

Intialize Post Data For Remote Buy Project Creation
    [Arguments]  ${CreatedBy_User}
    ${Associate_Details}=    Create Dictionary
                             ...  id         102

    ${Initiating_Customer}=  Create Dictionary
                             ...   customerNumber   ${expected_customernumber}
                             ...   name             TestFn TestLn
                             ...   role             HOMEOWNER

    ${Last_Modified_By}=     Create Dictionary
                             ...   name        System Administrator
                             ...   id          102
                             ...   timestamp   102020-11-16T14:09:34.064
                             ...   type        ASSOCIATE
                             ...   system      MY_PROJECT


    ${Post_Body_ProjectCreation}=    Create Dictionary
                                     ...    name                 ${expected_rb_projectname}
                                     ...    jobName              Auto_Project_Test
                                     ...    jobNumber            8120221005
                                     ...    note                 Project Creation Note
                                     ...    associate            ${Associate_Details}
                                     ...    initiatingCustomer   ${Initiating_Customer}
                                     ...    createdBy            ${CreatedBy_User}
                                     ...    store                104

    Set Test Variable    ${Post_Body_ProjectCreation}
    [Return]    ${Post_Body_ProjectCreation}

Create A Project Through API
    [Documentation]  Creates A Project And Returns The Response Object If The Project Is Successfully Created
    [Arguments]  ${URL}  ${Body}  ${Headers}
    ${Project_Post_Response}=  POST  ${URL}  json=${Post_Body_ProjectCreation}  headers=${Headers}  expected_status=201
    Log  ${Project_Post_Response}
    Set Test Variable  ${Project_Post_Response}
    [Return]  ${Project_Post_Response}

Get Project Id From The Response
    [Documentation]  Returns The ProjectId From The Response Object
    [Arguments]  ${Project_Response}
    ${Project_Id}   Set variable   ${Project_Response.json()['data']['id']}
    log    ${Project_Id}
    Set Test Variable  ${Project_Id}
    [Return]  ${Project_Id}

Update Project With Stakeholder Info Through API
    [Arguments]  ${URL}  ${Stakeholder_Info_Dict}  ${Headers}

    ${Project_Stakeholder_Post_Response}=  POST  ${URL}  json=${Stakeholder_Info_Dict}  headers=${Headers}  expected_status=200
    Log  ${Project_Stakeholder_Post_Response}
    Set Test Variable  ${Project_Stakeholder_Post_Response}
    [Return]  ${Project_Stakeholder_Post_Response}

Post query to get Quote details from SF
     ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
     log  ${headers}

     ${body3}=   Create dictionary   query  {project(id: "${project_id}"){id, name, status, store, jobName, initiatingCustomer{name, role} rooms {id type areas {type lengthFt widthFt sqFt id}}}}
     ${quotevalidation_response}=  POST  https://fdazapidev.azure-api.net/graphql-universal-project-service-qa/v1/query  json=${body3}  headers=${headers}  expected_status=200
     log  ${quotevalidation_response}
     Set Test Variable  ${quotevalidation_response}

Get The Project Details From SF By Passing The Post Query
    [Arguments]  ${Project_Query_URL}  ${Project_Id}  ${Headers}

    ${Project_Query_Body} =  Create dictionary   query  {project(id: "${Project_Id}"){id, name, status, store, jobName, initiatingCustomer{name, role} rooms {id type areas {type lengthFt widthFt sqFt id}}}}
    ${Project_Validation_Response}=  POST  ${Project_Query_URL}  json=${Project_Query_Body}  headers=${Headers}  expected_status=200
    Log  ${Project_Validation_Response}
    Set Test Variable  ${Project_Validation_Response}
    [Return]  ${Project_Validation_Response}

Validate The Project Details In SF
    [Arguments]  ${Project_Expected_Dict}  ${Project_Room_Id}  ${Project_Area_ID}

    Validate Project Status In SF Matches With The Value    ${Project_Expected_Dict['Expected_Project_Status']}
    Validate Actual Store In SF Matches With The Value      ${Project_Expected_Dict['Expected_Store']}
    Validate Project Name In SF Matches With The Value      ${Project_Expected_Dict['Expected_Project_Name']}
    Validate Initiating Customer Name In SF Matches With The Value     ${Project_Expected_Dict['Initiating_Customer']}
    Validate Initiating Customer Role In SF Matches With The Value     ${Project_Expected_Dict['Customer_Role']}
    Validate Actual Room Id In SF Matches With The Value    ${Project_Room_Id}
    Validate Actual Room Type In SF Matches With The Value  ${Project_Expected_Dict['Expected_RoomType']}
    Validate Actual Area Id In SF Matches With The Value    ${Project_Area_ID}
    Validate Actual Area Type In SF Matches With The Value  ${Project_Expected_Dict['Expected_AreaType']}
    Validate Actual Length In SF Matches With The Value     ${Project_Expected_Dict['Expected_AreaLength']}
    Validate Actual Width In SF Matches With The Value      ${Project_Expected_Dict['Expected_AreaWidth']}

Validate MyprojectQuote response from SF with expected values
    Validate Quote status in SF is matching with expected quote status value
    Validate actual store in SF is matching with expected actual store value
    Validate projectname in SF is matching with expected projectname value
    Validate customer in SF is matching with expected customer
    Validate role in SF is matching with expected role
    Validate actual room id in SF is matching with expected room id
    Validate actual room type in SF is matching with expected room type
    Validate actual area id in SF is matching with expected area id
    Validate actual area type in SF is matching with expected area type
    Validate actual length in SF is matching with expected length
    Validate actual width in SF is matching with expected width


Validate Project Status In SF Matches With The Value
    [Arguments]  ${Expected_Status}
    ${Actual_Status}  Set variable   ${Project_Validation_Response.json()['data']['project']['status']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Status}  ${Expected_Status}

Validate Actual Store In SF Matches With The Value
    [Arguments]  ${Expected_Store}
    ${Actual_Store}  Set variable   ${Project_Validation_Response.json()['data']['project']['store']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Store}  ${Expected_Store}

Validate Project Name In SF Matches With The Value
    [Arguments]  ${Expected_Project_Name}
    ${Actual_Project_Name}  Set variable   ${Project_Validation_Response.json()['data']['project']['name']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Project_Name}  ${Expected_Project_Name}

Validate Initiating Customer Name In SF Matches With The Value
    [Arguments]  ${Expected_Name}
    ${Actual_Initiating_CustomerName}  Set variable   ${Project_Validation_Response.json()['data']['project']['initiatingCustomer']['name']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Initiating_CustomerName}  ${Expected_Name}

Validate Initiating Customer Role In SF Matches With The Value
    [Arguments]  ${Expected_Role}
    ${Actual_Role_SF}  Set variable   ${Project_Validation_Response.json()['data']['project']['initiatingCustomer']['role']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_Role_SF}  ${Expected_Role}

Validate Actual Room Id In SF Matches With The Value
    [Arguments]  ${Expected_RoomID}
    ${Actual_RoomId}  Set variable   ${Project_Validation_Response.json()['data']['project']['rooms'][0]['id']}
    Run Keyword And Continue On Failure   Should be equal   ${Actual_RoomId}  ${Expected_RoomID}

Validate Actual Room Type In SF Matches With The Value
    [Arguments]  ${Expected_RoomType}
    ${Actual_RoomType}  Set variable   ${Project_Validation_Response.json()['data']['project']['rooms'][0]['type']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_RoomType}  ${Expected_RoomType}

Validate Actual Area Id In SF Matches With The Value
    [Arguments]  ${Expected_AreaID}
    ${Actual_AreaId}  Set variable   ${Project_Validation_Response.json()['data']['project']['rooms'][0]['areas'][0]['id']}
    Run Keyword And Continue On Failure  Should be equal  ${Actual_AreaId}  ${Expected_AreaID}

Validate Actual Area Type In SF Matches With The Value
    [Arguments]  ${Expected_AreaType}
    ${Actual_AreaType}  Set variable   ${Project_Validation_Response.json()['data']['project']['rooms'][0]['areas'][0]['type']}
    Run Keyword And Continue On Failure  Should be equal   ${Actual_AreaType}  ${Expected_AreaType}

Validate Actual Length In SF Matches With The Value
    [Arguments]  ${Expected_AreaLength}
    ${Actual_LengthFt}  Set variable   ${Project_Validation_Response.json()['data']['project']['rooms'][0]['areas'][0]['lengthFt']}
    Run Keyword And Continue On Failure  Should be equal   ${Actual_LengthFt}  ${Expected_AreaLength}

Validate Actual Width In SF Matches With The Value
    [Arguments]  ${Expected_AreaWidth}
    ${Actual_WidthFt}  Set variable   ${Project_Validation_Response.json()['data']['project']['rooms'][0]['areas'][0]['widthFt']}
    Run Keyword And Continue On Failure  Should be equal   ${Actual_WidthFt}  ${Expected_AreaWidth}


Validate Quote status in SF is matching with expected quote status value
    ${actual_status}  Set variable   ${quotevalidation_response.json()['data']['project']['status']}
    Should be equal  ${expected_status}  ${actual_status}

Validate actual store in SF is matching with expected actual store value
    ${actual_store}  Set variable   ${quotevalidation_response.json()['data']['project']['store']}
    Should be equal  ${expected_store}  ${actual_store}

Validate projectname in SF is matching with expected projectname value
    ${actual_projectname}  Set variable   ${quotevalidation_response.json()['data']['project']['name']}
    Should be equal  ${expected_projectname}  ${actual_projectname}

Validate customer in SF is matching with expected customer
    ${actual_initiatingcustomer}  Set variable   ${quotevalidation_response.json()['data']['project']['initiatingCustomer']['name']}
    Should be equal  ${expected_initiatingcustomer}  ${actual_initiatingcustomer}

Validate role in SF is matching with expected role
    ${actual_role}  Set variable   ${quotevalidation_response.json()['data']['project']['initiatingCustomer']['role']}
    Should be equal  ${expected_role}  ${actual_role}

Validate actual room id in SF is matching with expected room id
    ${actual_roomid}  Set variable   ${quotevalidation_response.json()['data']['project']['rooms'][0]['id']}
    Run Keyword And Continue On Failure   Should be equal   ${project_roomid}  ${actual_roomid}

Validate actual room type in SF is matching with expected room type
    ${actual_roomtype}  Set variable   ${quotevalidation_response.json()['data']['project']['rooms'][0]['type']}
    Run Keyword And Continue On Failure  Should be equal  ${expected_roomtype}  ${actual_roomtype}

Validate actual area id in SF is matching with expected area id
     ${actual_areaid}  Set variable   ${quotevalidation_response.json()['data']['project']['rooms'][0]['areas'][0]['id']}
    Run Keyword And Continue On Failure  Should be equal  ${project_areaid}  ${actual_areaid}

Validate actual area type in SF is matching with expected area type
    ${actual_areatype}  Set variable   ${quotevalidation_response.json()['data']['project']['rooms'][0]['areas'][0]['type']}
    Run Keyword And Continue On Failure  Should be equal   ${expected_areatype}  ${actual_areatype}

Validate actual length in SF is matching with expected length
    ${actual_lengthFt}  Set variable   ${quotevalidation_response.json()['data']['project']['rooms'][0]['areas'][0]['lengthFt']}
    Run Keyword And Continue On Failure  Should be equal   ${expected_lengthFt}  ${actual_lengthFt}

Validate actual width in SF is matching with expected width
    ${actual_widthFt}  Set variable   ${quotevalidation_response.json()['data']['project']['rooms'][0]['areas'][0]['widthFt']}
    Run Keyword And Continue On Failure  Should be equal   ${expected_widthFt}  ${actual_widthFt}
