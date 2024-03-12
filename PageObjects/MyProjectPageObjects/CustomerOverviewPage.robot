*** Settings ***

Library     SeleniumLibrary
Library    String

*** Variables ***
${Customer_Number_Label_CustomerOverview}    //*[@id="main"]/div/ion-content/ion-grid/ion-row[1]/ion-col/div[2]/p[1]

*** Keywords ***

Get The Customer Number From MyProject
    [Documentation]     Returns The Customer Number From The MyProject Customer Overview
    Sleep    3 seconds
    ${Customer_Number} =  Get Text  ${Customer_Number_Label_CustomerOverview}
    ${Customer_Number} =  Strip String  ${Customer_Number}

    [Return]    ${Customer_Number}


Click Edit Customer
    Click Element   css=h4.customer-profile__name
    sleep  3s

Click on the Create New Project button
    Click Element    //*[@id="create-new-project-button"]/div/ion-button
    Log    Create New Project button has been clicked
    Sleep    1