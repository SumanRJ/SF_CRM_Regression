*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectRoomsAPI.robot
Resource   ProjectAreasAPI.robot

#Declare test data for Project creation
*** Variables ***
${expected_projectname}=   MyProject_Project_9
${expected_customernumber}=  910008174
${expected_status}=  PURCHASING
${expected_initiatingcustomer}=  automate project
${expected_store}=  102
${expected_role}=  HOMEOWNER
${expected_roomtype}=  KITCHEN
${expected_areatype}=  FLOOR
${expected_lengthFt}=  ${15}
${expected_widthFt}=  ${15}
${expected_SKU1}=  100080639


*** Keywords ***

Intialize Post Data For Project Creation
    [Arguments]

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
                                     ...    name                ${expected_projectname}
                                     ...    jobName              Auto_Project_Test
                                     ...    jobNumber            8120221005
                                     ...    note                 Project Creation Note
                                     ...    associate            ${Associate_Details}
                                     ...    initiatingCustomer   ${Initiating_Customer}
                                     ...    createdBy            ${CreatedBy_User}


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

Post query to get Quote details from SF
     ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
     log  ${headers}

     ${body3}=   Create dictionary   query  {project(id: "${project_id}"){id, name, status, store, jobName, initiatingCustomer{name, role} rooms {id type areas {type lengthFt widthFt sqFt id}}}}
     ${quotevalidation_response}=  POST  https://fdazapidev.azure-api.net/graphql-universal-project-service-qa/v1/query  json=${body3}  headers=${headers}  expected_status=200
     log  ${quotevalidation_response}
     Set Test Variable  ${quotevalidation_response}

Get The Quote Details From SF By Passing The Post Query
    [Arguments]  ${Quote_Query_URL}  ${Project_Id}  ${Headers}

    ${Quote_Query_Body} =  Create dictionary   query  {project(id: "${Project_Id}"){id, name, status, store, jobName, initiatingCustomer{name, role} rooms {id type areas {type lengthFt widthFt sqFt id}}}}
    ${Quote_Validation_Response}=  POST  ${Quote_Query_URL}  json=${Quote_Query_Body}  headers=${Headers}  expected_status=200
    Log  ${Quote_Validation_Response}
    Set Test Variable  ${Quote_Validation_Response}
    [Return]  ${Quote_Validation_Response}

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
