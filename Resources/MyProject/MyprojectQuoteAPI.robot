*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectAPI.robot
Resource   ProjectAreasAPI.robot

*** Variables ***


*** Keywords ***

Intialize Post Data For Quote Creation
    [Arguments]  ${Project_ID}  ${ProjectArea_ID}  ${Created_By}

    ${Associate}=   Create Dictionary
                    ...  id         102
                    ...  name       quote one

    ${Project_Quote_Post_Body}=  Create Dictionary
                                 ...    projectId          ${Project_ID}
                                 ...    active             true
                                 ...    associateId        102
                                 ...    store              104
                                 ...    name               My Quote
                                 ...    status             DRAFT
                                 ...    subTotalPrice      100
                                 ...    sqFt               200
                                 ...    associate         ${Associate}
                                 ...    quote area        ${ProjectArea_ID}
                                 ...    createdBy         ${Created_By}
                                 ...    note              quote notes

    log  ${Project_Quote_Post_Body}
    Set Test Variable    ${Project_Quote_Post_Body}
    [Return]  ${Project_Quote_Post_Body}

Create The Quote For The Project
    [Arguments]  ${Project_Quote_URL}  ${Project_Quote_Body}  ${Headers}
    ${Project_Quote_Response}=  POST  ${Project_Quote_URL}  json=${Project_Quote_Body}  headers=${Headers}  expected_status=201
    log  ${Project_Quote_Response}
    Set Test Variable   ${Project_Quote_Response}
    [Return]  ${Project_Quote_Response}

Get Quote Id From The Response
    [Arguments]  ${Project_Quote_Response}
    ${Quote_Id}   Set variable    ${Project_Quote_Response.json()['data']['id']}
    log    ${Quote_Id}
    Set Test Variable   ${Quote_Id}
    [Return]  ${Quote_Id}



