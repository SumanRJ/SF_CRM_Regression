*** Settings ***
Library    DatabaseLibrary
Library    SSHLibrary

*** Variables ***
${IP_DATABASE}    ps-fd-email-dev-2.postgres.database.azure.com
${PORT_DB}    1818
${DB_NAME}    dev1
${USER_DB}    fd_email@ps-fd-email-dev-2
${PASSWORD_DB}    cru6ruJevajEW?p+
${IP_SSH_JUMPHOST}=   fd-dcwebcon1-dev.floordecor.com
${DB_PORT}=  5432
${ssh_user} =  root
${ssh_pwd} =  L0ck0ut
*** Test Cases ***

Verify Postgres DB Connection
    [Tags]  TC1
    Connect To DB Via SSH

*** Keywords ***

Connect To DB Via SSH

    DatabaseLibrary.Connect To Database    psycopg2    ${DB_NAME}    ${USER_DB}    ${PASSWORD_DB}    ${IP_DATABASE}   ${DB_PORT}