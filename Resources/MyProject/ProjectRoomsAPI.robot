*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectAPI.robot

*** Variables ***


*** Keywords ***

Intialize Post Data For Project Room Creation
    [Arguments]  ${Project_Id}  ${Created_By}  ${Room_Type}  ${Room_Name}

    ${Post_Body_ProjectRoom}=  Create Dictionary
                               ...    projectId          ${Project_Id}
                               ...    active             true
                               ...    type               ${Room_Type}
                               ...    name               ${Room_Name}
                               ...    createdBy          ${Created_By}

    Set Test Variable    ${Post_Body_ProjectRoom}
    [Return]  ${Post_Body_ProjectRoom}

Intialize Post Data For Project Rooms Creation
    [Arguments]  ${Project_Id}  ${Created_By}

    ${Room_1}=  Create Dictionary
                ...    projectId          ${Project_Id}
                ...    active             true
                ...    type               KITCHEN
                ...    name               Kitchen1
                ...    createdBy          ${Created_By}

    ${Room_2}=  Create Dictionary
                ...    projectId          ${Project_Id}
                ...    active             true
                ...    type               LIVING_ROOM
                ...    name               Living1
                ...    createdBy          ${Created_By}

    ${Rooms_List}=  Create List  ${Room_1}  ${Room_2}

    ${Post_Body_ProjectRooms}=  Create Dictionary
                               ...    projectId          ${Project_Id}
                               ...    createdBy          ${Created_By}
                               ...    rooms              ${Rooms_List}

    Set Test Variable    ${Post_Body_ProjectRooms}
    [Return]  ${Post_Body_ProjectRooms}

Create Project Room For The Project
    [Arguments]  ${ProjectRoom_URL}  ${Post_Body_ProjectRoom}  ${Headers}

    ${Project_Room_Response}=  POST  ${ProjectRoom_URL}  json=${Post_Body_ProjectRoom}  headers=${Headers}  expected_status=201
    log  ${Project_Room_Response}
    Set Test Variable   ${Project_Room_Response}
    [Return]  ${Project_Room_Response}

Create Project Multi Rooms For The Project
    [Arguments]  ${Project_MultiRoom_URL}  ${Post_Body_ProjectRooms}  ${Headers}

    ${Project_Rooms_Response}=  POST  ${Project_MultiRoom_URL}  json=${Post_Body_ProjectRooms}  headers=${Headers}  expected_status=201
    log  ${Project_Rooms_Response}
    Set Test Variable   ${Project_Rooms_Response}
    [Return]  ${Project_Rooms_Response}

Get Project Room Id From The Response
    [Documentation]  Returns the Roomid From the response object
    [Arguments]  ${Project_Room_Response}

    ${Project_RoomId}   Set Variable    ${Project_Room_Response.json()['data']['id']}
    log    ${Project_RoomId}
    Set Test Variable   ${Project_RoomId}
    [Return]  ${Project_RoomId}