*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectAPI.robot

*** Variables ***


*** Keywords ***

Creating project room for a project through API

    ${createdBy}=   Create Dictionary
                    ...   name        Automation
                    ...   id          102
                    ...   type        ASSOCIATE
                    ...   system      MY_PROJECT
   ${body1}=  Create Dictionary

                    ...    projectId          ${project_id}
                    ...    active             true
                    ...    type               KITCHEN
                    ...    name               Kitchen Room01
                    ...    lengthFt           15ft
                    ...    widthFt            20ft
                    ...    sqFt               200
                    ...    createdBy        ${createdBy}

   log  ${body1}
   ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
   log  ${headers}
   ${Project_room_response}=  POST  https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-project-room  json=${body1}  headers=${headers}  expected_status=201
   log  ${Project_room_response}
   Set Test Variable   ${Project_room_response}

Get Project Room id From The Response of API

   ${project_roomid}   Set variable    ${Project_room_response.json()['data']['id']}
   log    ${project_roomid}
   Set Test Variable   ${project_roomid}