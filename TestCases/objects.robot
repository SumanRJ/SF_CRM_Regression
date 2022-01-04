*** Settings ***
Documentation     A resource file with variables.
...
...               The system specific keywords created here form our own
...               domain specific language. They utilize keywords provided
...               by the imported SeleniumLibrary.

*** Variables ***
# Common Objects
${ACCEPT_COOKIES}                   //button[contains(@class, "accept-cookies-button")]
${PROJECTS_LINK}                    //a[@title = "Projects"]
${MY_ACCOUNT_BUTTON}                //div[@class = "l-header-account"]
${LOGOUT_BUTTON}                    //a//span[text()='Log Out']
${LOGIN_BUTTON}                    //a//span[text()='Login']

# Login Page
${LOGIN_USERNAME_TEXTBOX}      //input[contains(@id, "login_email")]
${LOGIN_PASSWORD_TEXTBOX}      //input[contains(@id, "login_password")]
${LOGIN_LOGIN_BUTTON}          sendBtn

# My Projects - Landing Page
${LANDING_HEADER}           //h1//span[contains(text(), "My Projects")]
${LANDING_HEADER_CREATE_NEW}       //div[contains(@class, 'project_header')]//a[contains(text(), 'CREATE NEW')]
${LANDING_PINNED_HEADER}    //div[contains(@class, 'project_list') and contains(text(), 'PINNED')]
${LANDING_PINNED_MY_FAVORITES_HEADER}     //div[contains(@class, 'pinned_heading') and contains(text(), 'My Favorites')]
${LANDING_PINNED_MY_FAVORITES_SUB_HEADER}     //div[contains(@class, 'pinned_sub-heading') and contains(text(), 'LIST')]
${LANDING_NO_FAVORITES}          //*[contains(text(), 'No Favorites?')]
${LANDING_NO_FAVORITES_SHOP_NOW}      //a[contains(text(), 'Shop Now')]
${LANDING_ALL_HEADER}    //div[contains(@class, 'project_list') and contains(text(), 'ALL')]
${LANDING_FAVORITES_ITEM}     //div[contains(@class, 'pinned_heading') and contains(text(), 'My Favorites')]//ancestor::div[@class='b-project_list-content_pinned']/following-sibling::div[@class='b-project_list-content_container']//span[@class='b-project_product-images_image']
