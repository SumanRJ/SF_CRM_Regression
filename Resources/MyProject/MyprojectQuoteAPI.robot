*** Settings ***
Library    BuiltIn
Library    RequestsLibrary
Resource   ProjectAPI.robot
Resource   ProjectAreasAPI.robot

*** Variables ***


*** Keywords ***

Creating Quote for a project through API

    ${createdBy}=   Create Dictionary
                    ...   name        Automation
                    ...   id          102
                    ...   type        ASSOCIATE
                    ...   system      MY_PROJECT
    ${associate}=   Create Dictionary
                    ...  id         102
                    ...  name       quote one
    ${body4}=  Create Dictionary

                    ...    projectId          ${project_id}
                    ...    active             true
                    ...    associateId        102
                    ...    store              104
                    ...    name               My Quote
                    ...    status             DRAFT
                    ...    subTotalPrice      100
                    ...    sqFt               200
                    ...    associate         ${associate}
                    ...    quote area        ${project_areaid}
                    ...    createdBy         ${createdBy}
                    ...    note              quote notes

    log  ${body4}
    ${headers}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
    log  ${headers}
    ${Quoteid_response}=  POST  https://fdazapidev.azure-api.net/universal-project-service-qa/v1/create-project-quote  json=${body4}  headers=${headers}  expected_status=201
    log  ${Quoteid_response}
    Set Test Variable   ${Quoteid_response}

Get Quote id From The Response of API
    ${quote_id}   Set variable    ${Quoteid_response.json()['data']['id']}
    log    ${quote_id}
    Set Test Variable   ${quote_id}



