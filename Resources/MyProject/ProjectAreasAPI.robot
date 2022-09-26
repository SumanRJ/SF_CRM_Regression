*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectRoomsAPI.robot

*** Variables ***


*** Keywords ***

Intialize Post Data For Project Area Creation
    [Arguments]  ${Room_Id}  ${Created_By}

    ${active_flag}=  Convert To Boolean    True
    ${lengthFt}=     Convert To Integer    15
    ${widthFt}=      Convert To Integer    15
    ${sqFt}=         Convert To Integer    100

    ${ProjectArea_Body}=  Create Dictionary
                         ...    roomId          ${Room_Id}
                         ...    active          ${active_flag}
                         ...    type            FLOOR
                         ...    name            Floor Room01
                         ...    lengthFt        ${lengthFt}
                         ...    widthFt         ${widthFt}
                         ...    sqFt            ${sqFt}
                         ...    createdBy       ${Created_By}

    log  ${ProjectArea_Body}
    Set Test Variable   ${ProjectArea_Body}
    [Return]  ${ProjectArea_Body}

Create Project Area For The Project
    [Arguments]  ${ProjectArea_URL}  ${ProjectArea_Body}  ${Headers}

    ${ProjectArea_Response}=  POST  ${ProjectArea_URL}  json=${ProjectArea_Body}  headers=${Headers}  expected_status=201
    log  ${ProjectArea_Response}
    Set Test Variable  ${ProjectArea_Response}
    [Return]  ${ProjectArea_Response}

Get Project Area Id From The Response
    [Arguments]  ${ProjectArea_Response}

    ${Project_AreaId}   Set variable    ${ProjectArea_Response.json()['data']['id']}
    log    ${Project_AreaId}
    Set Test Variable   ${Project_AreaId}
    [Return]  ${Project_AreaId}