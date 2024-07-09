*** Settings ***
Library    SSHLibrary
Library    OperatingSystem
Library    Collections
Library    String
Library    RPA.Tables
Resource    ../Resources/Salesforce/SalesforceUserProfileAPI.robot
Resource    ../Resources/PostgresSQLDatabase/ATCRequestsTable.robot

*** Variables ***
${HOST}                 sftp-dev.floordecor.com
${PORT}                 22
${USERNAME}             sfatc
${PASSWORD}             ***REMOVED_SFTP_PASSWORD***
${SFTP_Remote_Input_File}           /in/
${local_path_to_sf_atc_file}
${remote_path_to_sf_atc_file}

*** Test Cases ***
DB Connect Postgres
    [Tags]  DB_Test
    Connect To My PostgreSQL Database And Select The SF ATC Schema


POC To Automate ATC process Through Robot Framework
    [Documentation]    POC to automate ATC process through Robot framework
    [Tags]  POC

    Open The SFTP Server  ${HOST}  ${PORT}  ${USERNAME}   ${PASSWORD}
    Validate If The Input Directory Exists On The Remote Server  ${SFTP_Remote_Input_File}
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    ${CSV_Table} =  Get The CSV Table From The CSV File  ./TestCases/${Renamed_File_CSV}
    Update CSV Row For Federation ID Worker Username and Email  ${CSV_Table}  0  ./TestCases/${Renamed_File_CSV}
    ${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0
    Upload File To SFTP Server  ./TestCases/${Renamed_File_CSV}   /in/${Renamed_File_CSV}
    Close Connection
    Sleep    10 s
    ${User_Permission_Set} =  Get The Permission Sets For The User Job Code   ${User_Profile_Dict['JOB_CODE']}
    Validate The User Profile Created In SF   ${User_Profile_Dict}   ${User_Permission_Set}
    Connect To My PostgreSQL Database And Select The SF ATC Schema
    Validate The User Profile Record From The ATC Request Table   ${User_Profile_Dict}

TEST Debug
    [Tags]  Debug
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    ${CSV_Table} =  Get The CSV Table From The CSV File  ./TestCases/${Renamed_File_CSV}
    ${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0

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
    Read Specific Column From CSV File  ${CSV_Table}    ID
    ${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0
    RETURN  ${CSV_Table}

Upload File To SFTP Server
    [Arguments]  ${source}   ${destination}
    SSHLibrary.Put File    ${source}    ${destination}

Rename File With CSV Extension In Current Folder
    ${Timestamp} =  Evaluate    '{dt.month}{dt.day}{dt.year}{dt.hour}{dt.minute}{dt.second}'.format(dt=datetime.datetime.now())    modules=datetime

    ${files}=    OperatingSystem.List Files In Directory    ./TestCases/   pattern=*.csv
    Should Not Be Empty    ${files}
    ${old_file}=    Get From List    ${files}    0
    ${file_name_split}=    Split String    ${old_file}    demo_
    ${New_File_CSV} =  Set Variable   ${file_name_split}[0]demo_${Timestamp}.csv
    Move File    ./TestCases/${old_file}    ./TestCases/${New_File_CSV}
    Sleep    10 s
    ${files}=    OperatingSystem.List Files In Directory    ./TestCases/
    OperatingSystem.File Should Exist    ./TestCases/${New_File_CSV}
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
    Set Table Cell    ${table}    ${Row_Int}    ID    FT089689
    Set Table Cell    ${table}    ${Row_Int}    WORKDAY_USERNAME     FT089689
    Set Table Cell    ${table}    ${Row_Int}    WORK_EMAIL     Fernando.Trejo10@flooranddecor.com


    Log To Console    Saving the updated table back to CSV...
    Write Table To CSV    ${table}    ${CSV_FILE}
    Log To Console    Updated CSV file saved successfully.

