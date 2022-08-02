*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectAPI.robot

*** Variables ***


*** Keywords ***

Intialize Post Data For Project Room Creation
    [Arguments]  ${Project_Id}  ${Created_By}

    ${Post_Body_ProjectRoom}=  Create Dictionary
                               ...    projectId          ${Project_Id}
                               ...    active             true
                               ...    type               KITCHEN
                               ...    name               Kitchen Room01
                               ...    createdBy          ${Created_By}

    Set Test Variable    ${Post_Body_ProjectRoom}
    [Return]  ${Post_Body_ProjectRoom}

Create Project Room For The Project
    [Arguments]  ${ProjectRoom_URL}  ${Post_Body_ProjectRoom}  ${Headers}

    ${Project_Room_Response}=  POST  ${ProjectRoom_URL}  json=${Post_Body_ProjectRoom}  headers=${Headers}  expected_status=201
    log  ${Project_Room_Response}
    Set Test Variable   ${Project_Room_Response}
    [Return]  ${Project_Room_Response}

Get Project Room Id From The Response
    [Documentation]  Returns the Roomid From the response object
    [Arguments]  ${Project_Room_Response}

    ${Project_RoomId}   Set Variable    ${Project_Room_Response.json()['data']['id']}
    log    ${Project_RoomId}
    Set Test Variable   ${Project_RoomId}
    [Return]  ${Project_RoomId}