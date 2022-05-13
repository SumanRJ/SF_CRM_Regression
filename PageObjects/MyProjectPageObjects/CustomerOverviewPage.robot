*** Settings ***

Library     SeleniumLibrary

*** Variables ***

*** Keywords ***

Get The Customer Number From MyProject
    [Documentation]     Returns The Customer Number From The MyProject Customer Overview
    Sleep    3 seconds
    ${Customer_Number} =  Get Text  //*[@id="main"]/div/ion-content/ion-grid/ion-row[2]/ion-col/div[2]/p[1]
    [Return]    ${Customer_Number}

