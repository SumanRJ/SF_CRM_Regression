*** Settings ***

Library               RequestsLibrary
Library               Collections
Library               SeleniumLibrary
Library               BuiltIn
Resource             ../Resources/MyProject/ProjectAPI.robot
Resource             ../Resources/MyProject/ProjectAreasAPI.robot
Resource             ../Resources/MyProject/ProjectRoomsAPI.robot
Resource             ../Resources/MyProject/MyprojectQuoteAPI.robot
Resource             ../Resources/MyProject/QuoteLineItemsAPI.robot
Resource             ../Resources/MyProject/ProjectFulfillmentAPI.robot


*** Variables ***

*** Test Cases ***
Creation of Myproject SB Quote

    [Documentation]  Myproject SB Quoute creation and validation in SF
    [Tags]    Myproject_SB_Quote creation and validation

    Project creation through API
    Get Project id From The Response of API
    Creating project room for a project through API
    Get Project Room id From The Response of API
    Creating project Area for a project through API
    Get Project Area id From The Response of API
    Creating Quote for a project through API
    Get Quote id From The Response of API
    Fulfillment creation through API
    Get fulfillment id From The Response of API
    Creating Quote line items for a quote through API
    Get Quote line id From The Response of API
    Sleep  1m
    Post query to get Quote details from SF
    Validate MyprojectQuote response from SF with expected values






