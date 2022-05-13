*** Settings ***

Resource    ../PageObjects/MyProjectPageObjects/CustomerOverviewPage.robot
Resource    ../Resources/MyProject/MyProjectCommonFunctions.robot

*** Variables ***


*** Tasks ***
Task 1
  Open Browser  https://myproject-qa.app-dev.floordecor.com/customer/910006969/overview  browser=Chrome  alias=My_Chrome    options=add_argument("--disable-popup-blocking"); add_argument("--disable-notifications"); add_argument("--disable-infobars"); add_argument("--disable-geolocation"); add_argument("--ignore-certificate-errors"); add_experimental_option('excludeSwitches', ['enable-logging'])
  Login Into MyProject  102  102  104
  Open Browser  https://myproject-qa.app-dev.floordecor.com/customer/910006969/overview  alias=My_Chrome
  ${Customer_Number_MyProject} =  Get The Customer Number From MyProject