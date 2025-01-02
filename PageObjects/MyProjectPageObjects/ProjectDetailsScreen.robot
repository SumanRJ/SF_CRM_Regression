*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${addNewButton}     //ion-button[@id='modal-add-new-action-button']
#${changeCustomerButton}    =    //ion-router-link[@id='change-customer-button']
${roomsAndAreasTab}     //ion-segment-button[@id='tab-button-Rooms/Areas']
${addRoomButton}    //p[contains(text(),'ADD ROOM')]
${usePreviousStakeholderModal}  //h2[contains(text(),'Use Previous Stakeholder')]


${present}=  Run Keyword And Return Status    Element Should Be Visible   //ion-button[@id='modal-add-new-action-button']

*** Keywords ***
Verify Project Details screen
    Wait Until Element Is Visible    //ion-title[contains(text(),'Project')]
    Sleep    1
    Log    User has navigated to the Project Details screen

Click Create New Quote button
    Scroll Element Into View    //ion-button[contains(text(),'Create New Quote')]
    Sleep    1
    Click Element    //ion-button[contains(text(),'Create New Quote')]
    Sleep    1

Click On More Details Button
    Click Element    id=tab-button-More Details
    Sleep    2 s
    
Click On The MyPro Card To Update
    Click Element    //*[@id="main"]/div/ion-content/ion-grid/ion-row[6]/ion-col/ion-row[2]/ion-col/ion-card
    Sleep    3 s

Click On Add Pro Link
    Click Element    id=add-pro-link
    Sleep     2 s

Click On Add People Link
    ${Add_People_Link}    Get WebElement    id=add-standard-link
    Execute Javascript    arguments[0].click();     ARGUMENTS    ${Add_People_Link}
    #Click Element    id=add-standard-link
    Sleep     2 s

Click Import Quote button
    Scroll Element Into View    //ion-button[contains(text(),'Import Quote')]
    Sleep    1
    Click Element    //ion-button[contains(text(),'Import Quote')]

Click on the More Details tab
    Click Element     //ion-segment-button[@id='tab-button-More Details']
    Sleep    2

Click on the Rooms and Areas tab
    Click Element    ${roomsAndAreasTab}
    Sleep    1

Click on the Add Room button
    Click Element    ${addRoomButton}
    Sleep    1

Click on the Add Stakeholder Link
    Scroll Element Into View     //*[@id="add-pro-link"]
    Sleep    1
    Click Element     //*[@id="add-pro-link"]
    Sleep    3

Scroll to Stakeholders section of screen
    Scroll Element Into View     //ion-router-link[@id='add-attachment']
    Sleep    4

Click on the Stakeholder card
    Click Element    //*[@id="main"]/div/ion-content/ion-grid/ion-row[6]/ion-col/ion-row[2]/ion-col/ion-card/ion-card-content
    Sleep    1

Click Add New Button
    Wait Until Element Is Visible    ${addNewButton}
    Sleep    1
    Click Element    ${addNewButton}
    Sleep    1

Click Menu Icon
    Click Element    //ion-menu-button[@id='app-menu']
    Sleep    1

Click on the Change Customer Button
    Click Element    //ion-router-link[@id='change-customer-button']
    Sleep    1

Verify Add Rooms and Areas Modal
    Wait Until Element Is Visible    //ion-img[@class='header-icon md hydrated']
    Sleep    1

Select Room from Add Rooms and Areas Modal
    Click Element    (//ion-label[@class='sc-ion-label-md-h sc-ion-label-md-s md hydrated'])[2]
    Sleep    2

Select Area from Add Rooms and Areas Modal
    Click Element    (//ion-label[@class='sc-ion-label-md-h sc-ion-label-md-s md hydrated'])[2]
    Sleep    2

Scroll for Second Add Area Button
    Scroll Element Into View    (//p[contains(text(),'ADD AREA')])[2]
    Sleep    3

Click Second Room
    Click Element    (//ion-item[@class='room-container ion-color ion-color-light item md item-lines-full ion-activatable ion-focusable hydrated item-label'])[2]
    Sleep    1

Verify Room Details Modal
    Wait Until Element Is Visible    //p[contains(text(),'Room Details')]
    Sleep    1

Click on the Remove Room Button
    Click Element    //ion-button[@id='remove-room']
    Sleep    1
#    Scroll Element Into View    //p[contains(text(),'ADD AREA')]
    Sleep    3


Check if Use Previous Stakeholder modal is visible
  TRY
      Wait Until Element Is Visible    ${usePreviousStakeholderModal}
      Click Element    ${addNewButton}
  EXCEPT
       Log    Button not visible

  END

Click On Rooms Tab
    Click Element    //*[@id="tab-button-Rooms/Areas"]

Get The Project Room Type From The Project Screen
    ${Project_RoomType} =  Get Element Attribute    //*[@id="main"]/div/ion-content/ion-grid/ion-row[4]/ion-col/div/div[2]/ion-item[1]/ion-label[2]    innerHTML
    ${Project_RoomType} =  Strip String  ${Project_RoomType}
    RETURN  ${Project_RoomType}

Get The Project Area Type From The Project Screen
    ${Project_AreType} =  Get Element Attribute    //*[@id="main"]/div/ion-content/ion-grid/ion-row[4]/ion-col/div/div[2]/ion-item[2]/ion-label[2]    innerHTML
    ${Project_AreType} =  Strip String  ${Project_AreType}
    RETURN  ${Project_AreType}
