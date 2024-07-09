*** Settings ***
Documentation  All Keywords Related To Validations On The Email Stats Table Are Located Here

Library    DatabaseLibrary
Library    DateTime

*** Variables ***

${DB_Host}                                     ps-fd-email-dev-2.postgres.database.azure.com
${DB_Database}                                 dev1
${DB_Username}                                 atc@ps-fd-email-dev-2
${DB_Password}                                 ***REMOVED_DB_PASSWORD***
${DB_Port}                                     5432
${SCHEMA_NAME}                                 sf_atc

*** Keywords ***

Connect To My PostgreSQL Database And Select The SF ATC Schema
    Connect To Database  psycopg2    ${DB_Database}    ${DB_Username}    ${DB_Password}    ${DB_Host}   ${DB_PORT}
    Log To Console    Selecting schema: ${SCHEMA_NAME}
    Execute Sql String    SET search_path TO ${SCHEMA_NAME}
    Log To Console    Schema ${SCHEMA_NAME} selected successfully.

    Log To Console    Running a query to verify the schema...
    ${result}=    Execute Sql String    SELECT current_schema();
    Log To Console    Current schema: ${result}

    ${result} =  Query  select * from atc_request atc where atc.email='Fernando.Trejo4@flooranddecor.com';  \  True
    Log  ${result}

Validate The User Profile Record From The ATC Request Table
    [Arguments]  ${User_ATC_Dict}
    ${result} =  Query  select * from atc_request atc where atc.email='${User_ATC_Dict['WORK_EMAIL']}' order by id desc;  \  True
    Log  ${result}
    Log Many  ${result[0]['email']}  ${result[0]['success']}  ${result[0]['profile']}  ${result[0]['atc_action']}  ${result[0]['response_code']}  ${result[0]['workday_id']}  ${result[0]['job_code']}


    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${result[0]['email']}    ${User_ATC_Dict['WORK_EMAIL']}  ignore_case=True

    Run Keyword And Continue On Failure    Should Contain    ${User_ATC_Dict['SYSTEM_PROFILE']}  ${result[0]['profile']}  ignore_case=True

    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${result[0]['response_code']}    200  ignore_case=True

    Run Keyword And Continue On Failure    Should Be Equal As Strings    ${result[0]['atc_action']}    ADD  ignore_case=True

    #Run Keyword And Continue On Failure    Should Be Equal As Strings    ${result[0]['send_success']}    True  ignore_case=True

