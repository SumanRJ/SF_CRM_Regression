*** Settings ***

Resource    ../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot
Resource    ../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../Resources/Salesforce/SalesforceContactAPI.robot
Resource    ../Resources/MyProject/ProjectAPI.robot

*** Variables ***
${Project_Query_URL}        https://fdazapidev.azure-api.net/graphql-universal-project-service-qa/v1/query

*** Tasks ***
Task 1

    ${Authorization_Header_MyProject}=  Create Dictionary  Ocp-Apim-Subscription-Key  ***REMOVED_SUBSCRIPTION_KEY***
    Set Test Variable    ${Authorization_Header_MyProject}

    ${Project_Id} =  Set Variable  62e96be623fca1675f38aa36
    Get The Quote Fulfillments Details From SF By Passing The Post Query  ${Project_Query_URL}  ${Project_Id}  ${Authorization_Header_MyProject}

    #${Project_Validation_Response} =  Get The Project Details From SF By Passing The Post Query  ${Project_Query_URL}  ${Project_Id}  ${Authorization_Header_MyProject}
