*** Settings ***
Documentation  All The ATC Custom Keywords Are Defined Here
Library    SSHLibrary
Library    OperatingSystem
Library    Collections
Library    String
Library    RPA.Tables

*** Variables ***

*** Keywords ***

Get The Permission Sets For The User Job Code
    [Arguments]  ${JOB_CODE}

    &{Job_Codes_Permission_Sets_Dict} =  Create Dictionary
                             ...    STR052R         PPR Enrollment
                             ...    STR055R         PPR Enrollment
                             ...    STR125R         PPR Enrollment
                             ...    SSC024P         PPR Enrollment
                             ...    STR034R         Design Store Manager
                             ...    STR119R         Design Store Manager
                             ...    STR006R         Design Store Manager
                             ...    STR030R         Design Studio Manager
                             ...    STR031R         Design Studio Manager
                             ...    STR109R         Design Studio Manager
                             ...    STR118R         Design Services Senior Associates

    RETURN   ${Job_Codes_Permission_Sets_Dict['${JOB_CODE}']}

Open The SFTP Server
    [Arguments]  ${HOST}  ${PORT}  ${USERNAME}   ${PASSWORD}
    Open Connection    ${HOST}    port=${PORT}
    Login   ${USERNAME}   ${PASSWORD}

Validate If The Input Directory Exists On The Remote Server
    [Arguments]  ${SFTP_Remote_Input_File}
    SSHLibrary.Directory Should Exist	${SFTP_Remote_Input_File}

Get The CSV Table From The CSV File
    [Arguments]  ${Path_To_CSV_File}
    ${CSV_Table} =  Read CSV File  ${Path_To_CSV_File}
    #Read Specific Column From CSV File  ${CSV_Table}    ID
    #${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0
    RETURN  ${CSV_Table}

Upload File To SFTP Server
    [Arguments]  ${source}   ${destination}
    SSHLibrary.Put File    ${source}    ${destination}

Rename File With CSV Extension In Current Folder
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime

    ${files}=    OperatingSystem.List Files In Directory    ./TestCases/UserATCTests/   pattern=*.csv
    Should Not Be Empty    ${files}
    ${old_file}=    Get From List    ${files}    0
    ${file_name_split}=    Split String    ${old_file}    demo_
    ${New_File_CSV} =  Set Variable   ${file_name_split}[0]demo_${Timestamp}.csv
    Move File    ./TestCases/UserATCTests/${old_file}    ./TestCases/UserATCTests/${New_File_CSV}
    Sleep    10 s
    ${files}=    OperatingSystem.List Files In Directory    ./TestCases/UserATCTests/
    OperatingSystem.File Should Exist    ./TestCases/UserATCTests/${New_File_CSV}
    RETURN  ${New_File_CSV}
    #File Should Not Exist    ${old_file}

Read CSV File
    [Documentation]    Read a CSV file and log its contents
    [Arguments]  ${CSV_FILE_PATH}
    ${table}=    Read table from CSV    ${CSV_FILE_PATH}
    Log Many    ${table}
    RETURN   ${table}

Read Specific Column From CSV File
    [Documentation]    Read a specific column from a CSV file and log its values
    [Arguments]   ${table}  ${ColumnName}
    ${column}=    Get Table Column    ${table}    ${ColumnName}
    Log Many    ${column}

Read Specific Row From CSV File
    [Documentation]    Read a specific row from a CSV file and log its values
    [Arguments]  ${table}   ${row}
    ${row_int} =  Convert To Integer    ${row}
    ${row}=    Get Table Row    ${table}    ${row_int}
    Log  ${table.size}
    Log Many    ${row}
    RETURN  ${row}

Update CSV Row For Federation ID Worker Username and Email
    [Documentation]    Updates a specific row in the CSV file based on the ID
    [Arguments]  ${Table}   ${row_index}   ${CSV_FILE}

    Log To Console    Finding the row to update...
    ${Row_Int}=    Convert To Integer    ${row_index}


    Log To Console    Updating the row...
    Set Table Cell    ${table}    ${Row_Int}    ID    KG099833
    Set Table Cell    ${table}    ${Row_Int}    WORKDAY_USERNAME     KG099833
    Set Table Cell    ${table}    ${Row_Int}    WORK_EMAIL     Kalen.Gilbreath13@flooranddecor.com


    Log To Console    Saving the updated table back to CSV...
    Write Table To CSV    ${table}    ${CSV_FILE}
    Log To Console    Updated CSV file saved successfully.

Update CSV Row For System Profile And Job Code
    [Documentation]    Updates a specific row in the CSV file based on the ID
    [Arguments]  ${Table}   ${row_index}   ${CSV_FILE}  ${SYSTEM_PROFILE}  ${Job_Code}

    Log To Console    Finding the row to update...
    ${Row_Int}=    Convert To Integer    ${row_index}


    Log To Console    Updating the row...
    Set Table Cell    ${table}    ${Row_Int}    SYSTEM_PROFILE   ${SYSTEM_PROFILE}
    Set Table Cell    ${table}    ${Row_Int}    JOB_CODE   ${Job_Code}


    Log To Console    Saving the updated table back to CSV...
    Write Table To CSV    ${table}    ${CSV_FILE}
    Log To Console    Updated CSV file saved successfully.

Update CSV Row For Action Column
    [Arguments]  ${Table}   ${row_index}   ${CSV_FILE}  ${ACTION}

    Log To Console    Finding the row to update...
    ${Row_Int}=    Convert To Integer    ${row_index}

    Log To Console    Updating the row...
    Set Table Cell    ${table}    ${Row_Int}    ACTION    ${ACTION}

    Log To Console    Saving the updated table back to CSV...
    Write Table To CSV    ${table}    ${CSV_FILE}
    Log To Console    Updated CSV file saved successfully.

Update ATC CSV Row For The User Profile
    [Arguments]  ${Table}   ${row_index}   ${CSV_FILE}  ${ATC_Update_Dict}

    Log To Console    Finding the row to update...
    ${Row_Int}=    Convert To Integer    ${row_index}

    Log To Console    Updating the row...
    FOR    ${key}    IN    @{ATC_Update_Dict.keys()}
        Log  ${key}
        ${value}=    Set Variable    ${ATC_Update_Dict['${key}']}
        Log    ${key}: ${value}
        Set Table Cell    ${table}    ${Row_Int}    ${key}    ${value}
    END

    Log To Console    Saving the updated table back to CSV...
    Write Table To CSV    ${table}    ${CSV_FILE}
    Log To Console    Updated CSV file saved successfully.

Close Connection On The SFTP Server
    Close Connection