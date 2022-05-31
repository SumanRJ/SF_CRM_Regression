*** Settings ***

Resource    ../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot
Resource    ../Resources/MyProject/MyProjectCommonFunctions.robot

*** Variables ***


*** Tasks ***
Task 1
    ${Bln_Available_Date_Not_Found} =  Convert To Boolean    True
    ${Current_Day} =  Evaluate    '{dt.day}'.format(dt=datetime.datetime.now())    modules=datetime
    ${Current_Day_Int} =  Convert To Integer    ${Current_Day}
    ${Next_Day_Int} =  Evaluate  ${Current_Day_Int} + 1
    WHILE  ${Bln_Available_Date_Not_Found}
        ${Available_Date_Count} =  Evaluate  'id:dsCalCellBtn' + '${Next_Day_Int}'
        IF    '${Available_Date_Count}' == 'id:dsCalCellBtn25'
            ${Bln_Available_Date_Not_Found} =  Evaluate    1 == 2
             
        END
        ${Next_Day_Int} =  Evaluate    ${Next_Day_Int} + 1
    END
    Log  ${Available_Date_Count}