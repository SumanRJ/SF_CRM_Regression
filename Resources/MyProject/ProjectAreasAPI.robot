*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectRoomsAPI.robot

*** Variables ***


*** Keywords ***

Creating project Area for a project through API

   ${createdBy}=   Create Dictionary
            ...   name        Automation
            ...   id          102
            ...   type        ASSOCIATE
            ...   system      MY_PROJECT

   ${active_flag}=  Convert To Boolean    True
   ${lengthFt}=  Convert To Integer    15
   ${widthFt}=  Convert To Integer    15
   ${sqFt}=  Convert To Integer    100
   ${projectarea_body}=  Create Dictionary

            ...    roomId          ${project_roomid}
            ...    active           ${active_flag}
            ...    type               FLOOR
            ...    name               Floor Room01
            ...    lengthFt           ${lengthFt}
            ...    widthFt            ${widthFt}
            ...    sqFt               ${sqFt}
            ...    createdBy        ${createdBy}

   log  ${projectarea_body}
   Set Test Variable   ${projectarea_body}
   ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
   log  ${headers}
   ${Project_arearesponse}=  POST  https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-project-area  json=${projectarea_body}  headers=${headers}  expected_status=201
   log  ${Project_arearesponse}
   Set Test Variable  ${Project_arearesponse}

Get Project Area id From The Response of API

    ${project_areaid}   Set variable    ${Project_arearesponse.json()['data']['id']}
    log    ${project_areaid}
    Set Test Variable   ${project_areaid}