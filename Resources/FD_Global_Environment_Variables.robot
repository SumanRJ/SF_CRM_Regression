*** Settings ***
Documentation  All Global Varaiables For The Current Environment Are Located Here


*** Variables ***

${BROWSER}                                     Chrome
${ECOMM_URL}                                   https://storefront:floordecor2021@xdn-stg.flooranddecor.com/
${ECOMM_DEV_URL}                               https://storefront:floordecor2021@xdn-dev.flooranddecor.com/
${ECOMM_URL_WITHOUT_CREDS}                     https://xdn-stg.flooranddecor.com/
${My_Project_URL}                              https://myproject.app-dev.floordecor.com/login
${Internal_Design_Scheduler_URL}               http://fd-dcwappdev.floordecor.com:8080/design-scheduler/
${Salesforce_UI_URL_FD}                        https://flooranddecor--devint.sandbox.my.salesforce.com/
${SF_Username}                                 qaautomation@flooranddecor.com.devint
${SF_Password}                                 y<L-m5[\\08]:123123456


${IME_URL}                                     https://api-dev.flooranddecor.com/ime-customer-feed-service/v1/customer/update
${IME_Quote_URL}                               https://api-dev.flooranddecor.com/ime-quote-proxy-service/v1.0.0/ime/create-quote
${TPP_URL}                                     https://flooranddecor--devint.sandbox.my.salesforce.com/services/apexrest/v1/thirdPartyPickup
${SF_Query_URL}                                https://flooranddecor--devint.sandbox.my.salesforce.com/services/data/v50.0/query/
${SF_Common_Url}                               flooranddecor--devint.sandbox.my.salesforce.com
${New_ES_CRM_API}                              https://api-dev.flooranddecor.com/crm-elasticsearch-services/v1/es
${Ocp_Apim_Subscription_Key}                   17b3380752134c8f8fd8087fc808d15c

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
${DB_Password}                                 7mmk6cm8AaBUSvUU
${DB_Port}                                     5432
${SCHEMA_NAME}                                 sf_atc

${SF_Auth_Token_UserName}                      svc_salesfeed@flooranddecor.com.devint
${SF_Auth_Token_Password}                      eMqJS8pWgaXyg4SjC4ZEfWaLi3Z6Ow6ys5e6Nct4JBQuJ3Gy
${SF_Auth_Token_ClientId}                      3MVG9Vik22TUgUphKhs9dOlQTsopaDm8FUW.y07bU4zZz7DCLr5yC2i07qsLmuW8Cq_JyYJpb0G_itaU8MUvA
${SF_Auth_Token_ClientSecret}                  9084E2FA789E566D36AA4B06401219A6D58A2AAB7B1D0A4420B1957C2E77B10F

${My_Project_Store}                            106 Kennesaw

${SFTP_HOST}                                    sftp-dev.floordecor.com
${SFTP_PORT}                                    22
${SFTP_USERNAME}                                sfatc
${SFTP_PASSWORD}                                xomHgoiu8FXPXCklt3RZ
