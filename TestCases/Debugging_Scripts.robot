*** Settings ***

Resource    ../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot
Resource    ../Resources/MyProject/MyProjectCommonFunctions.robot
Resource    ../Resources/Salesforce/SalesforceContactAPI.robot

*** Variables ***


*** Tasks ***
Task 1
    &{Cust_Update_Body_SF} =  Create Dictionary
                                  ...  Phone    9729442022


    Update The Customer Contact Details In SF  910007981  ${Cust_Update_Body_SF}