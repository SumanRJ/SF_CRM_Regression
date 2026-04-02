*** Settings ***
Documentation  All Global Varaiables For The Current Environment Are Located Here
Variables      secrets.py


*** Variables ***

${BROWSER}                                     Chrome
${ECOMM_URL_WITHOUT_CREDS}                     https://xdn-stg.flooranddecor.com/
${My_Project_URL}                              https://myproject.app-dev.floordecor.com/login
${Internal_Design_Scheduler_URL}               http://fd-dcwappdev.floordecor.com:8080/design-scheduler/
${Salesforce_UI_URL_FD}                        https://flooranddecor--devint.sandbox.my.salesforce.com/


${IME_URL}                                     https://api-dev.flooranddecor.com/ime-customer-feed-service/v1/customer/update
${IME_Quote_URL}                               https://api-dev.flooranddecor.com/ime-quote-proxy-service/v1.0.0/ime/create-quote
${TPP_URL}                                     https://flooranddecor--devint.sandbox.my.salesforce.com/services/apexrest/v1/thirdPartyPickup
${SF_Query_URL}                                https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/
${SF_Common_Url}                               flooranddecor--devint.sandbox.my.salesforce.com
${New_ES_CRM_API}                              https://api-dev.flooranddecor.com/crm-elasticsearch-services/v1/es

${Project_Create_API}                           https://api-dev.flooranddecor.com/universal-project-service/v1/create-project
${Project_CreateRoom_API}                       https://api-dev.flooranddecor.com/universal-project-service/v1/create-project-room
${Project_CreateArea_API}                       https://api-dev.flooranddecor.com/universal-project-service/v1/create-project-area
${Project_CreateQuote_API}                      https://api-dev.flooranddecor.com/universal-project-service/v1/create-project-quote
${Project_CreateFulfillment_API}                https://api-dev.flooranddecor.com/universal-project-service/v1/create-quote-fulfillments
${Project_CreateLineItems_API}                  https://api-dev.flooranddecor.com/universal-project-service/v1/create-quote-line-items
${Project_Query_URL}                            https://api-dev.flooranddecor.com/graphql-universal-project-service/v1/query
${Project_MultiRooms_API}                       https://api-dev.flooranddecor.com/universal-project-service/v1/create-project-multi-rooms
${Project_StakeholderCreate_API}                https://api-dev.flooranddecor.com/universal-project-service/v1/upsert-project-stakeholder

${DB_Host}                                     ps-fd-email-dev-2.postgres.database.azure.com
${DB_Database}                                 dev1
${DB_Username}                                 atc@ps-fd-email-dev-2
${DB_Port}                                     5432
${SCHEMA_NAME}                                 sf_atc

${My_Project_Store}                            106 Kennesaw

${SFTP_HOST}                                    sftp-dev.floordecor.com
${SFTP_PORT}                                    22
${SFTP_USERNAME}                                sfatc
