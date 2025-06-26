*** Settings ***

Resource    ../../Resources/PostgresSQLDatabase/ATCRequestsTable.robot
Resource    ../../Resources/Salesforce/SalesforceUserProfileAPI.robot
Resource    ../../Resources/ATC/ATC_Common_Library.robot
Resource    ../../Resources/FD_Global_Environment_Variables.robot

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


Validate Automate ATC process ADD And Term Process
    [Documentation]    POC to automate ATC process through Robot framework
    [Tags]  POC

    Open The SFTP Server  ${SFTP_HOST}  ${SFTP_PORT}  ${SFTP_USERNAME}   ${SFTP_PASSWORD}
    Validate If The Input Directory Exists On The Remote Server  ${SFTP_Remote_Input_File}
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    ${CSV_Table} =  Get The CSV Table From The CSV File  ./TestCases/UserATCTests/${Renamed_File_CSV}
    Update CSV Row For Action Column  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  ADD
    Update CSV Row For Federation ID Worker Username and Email  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}
    ${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0
    Upload File To SFTP Server  ./TestCases/UserATCTests/${Renamed_File_CSV}   /in/${Renamed_File_CSV}
    #Close Connection On The SFTP Server
    Sleep    10 s
    ${User_Permission_Set} =  Get The Permission Sets For The User Job Code   ${User_Profile_Dict['JOB_CODE']}
    Validate The User Profile Created In SF   ${User_Profile_Dict}   ${User_Permission_Set}
    Connect To My PostgreSQL Database And Select The SF ATC Schema
    Validate The User Profile Record From The ATC Request Table   ${User_Profile_Dict}

    Update CSV Row For Action Column  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  TERM
    ${User_Profile_Dict_Term} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    Upload File To SFTP Server  ./TestCases/UserATCTests/${Renamed_File_CSV}   /in/${Renamed_File_CSV}
    Sleep    10 s
    Connect To My PostgreSQL Database And Select The SF ATC Schema
    Validate The User Profile Terminated In SF  ${User_Profile_Dict_Term}

Validate Automate ATC Update Process
    [Documentation]  Validate ATC update process
    [Tags]  ATC_Update

    Open The SFTP Server  ${HOST}  ${PORT}  ${USERNAME}   ${PASSWORD}
    Validate If The Input Directory Exists On The Remote Server  ${SFTP_Remote_Input_File}
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    ${CSV_Table} =  Get The CSV Table From The CSV File  ./TestCases/UserATCTests/${Renamed_File_CSV}

    Log   Add a User Profile

    Update CSV Row For Action Column  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  ADD
    Update CSV Row For System Profile And Job Code  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  Pro Team|Store User - Read Only   STR052R
    Update CSV Row For Federation ID Worker Username and Email   ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}
    ${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${User_Permission_Set} =  Get The Permission Sets For The User Job Code   ${User_Profile_Dict['JOB_CODE']}
    Upload File To SFTP Server  ./TestCases/UserATCTests/${Renamed_File_CSV}   /in/${Renamed_File_CSV}
    #Close Connection On The SFTP Server
    Sleep    15 s
    Validate The User Profile Created In SF   ${User_Profile_Dict}   ${User_Permission_Set}
    Connect To My PostgreSQL Database And Select The SF ATC Schema
    Validate The User Profile Record From The ATC Request Table   ${User_Profile_Dict}

    Log   Update The User Profile


    Update CSV Row For Action Column  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  CHANGE
    Update CSV Row For System Profile And Job Code    ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  Design Team|Designer  STR030R
    ${User_Profile_Dict_Update} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    Upload File To SFTP Server  ./TestCases/UserATCTests/${Renamed_File_CSV}   /in/${Renamed_File_CSV}
    Sleep    10 s
    ${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0
    ${User_Permission_Set} =  Get The Permission Sets For The User Job Code   ${User_Profile_Dict['JOB_CODE']}

    Validate The User Profile Updated In SF   ${User_Profile_Dict_Update}  ${User_Permission_Set}

Automate ATC update process for PCM
    [Documentation]  Automate ATC update process for PCM
    [Tags]  CCERP-1221  ERP

    Initialize Test Data
    Open The SFTP Server  ${HOST}  ${PORT}  ${USERNAME}   ${PASSWORD}
    Validate If The Input Directory Exists On The Remote Server  ${SFTP_Remote_Input_File}
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    ${CSV_Table} =  Get The CSV Table From The CSV File  ./TestCases/UserATCTests/${Renamed_File_CSV}

    Log   Change a User Profile

    Update CSV Row For Action Column  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  ADD
    Update ATC CSV Row For The User Profile  ${CSV_Table}  0  ./TestCases/UserATCTests/${Renamed_File_CSV}  ${ATC_Update_Dict}

    ${User_Profile_Dict_Update} =  Read Specific Row From CSV File  ${CSV_Table}    0
    Upload File To SFTP Server  ./TestCases/UserATCTests/${Renamed_File_CSV}   /in/${Renamed_File_CSV}
    Sleep    25 s

    Validate PSM Details For The Store After The ATC Update   ${User_Profile_Dict_Update}

TEST Debug
    [Tags]  Debug
    ${Renamed_File_CSV} =  Rename File With CSV Extension In Current Folder
    ${CSV_Table} =  Get The CSV Table From The CSV File  ./TestCases/${Renamed_File_CSV}
    ${User_Profile_Dict} =  Read Specific Row From CSV File  ${CSV_Table}    0

*** Keywords ***

Initialize Test Data
    &{ATC_Update_Dict} =  Create Dictionary
                                             ...   LAST_NAME                   Testman118
                                             ...   FIRST_NAME                  Charliex8
                                             ...   EMAIL                       Charlie4Test8@flooranddecor.com
                                             ...   ID                          ZA29442
                                             ...   WORKDAY_USERNAME            ZA29442
                                             ...   WORK_EMAIL                  Charlie4Test8@flooranddecor.com
                                             ...   JOB_TITLE                   Senior Designer20
    Set Test Variable    ${ATC_Update_Dict}