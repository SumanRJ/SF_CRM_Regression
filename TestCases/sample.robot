*** Settings ***
Documentation     Simple example using SeleniumLibrary.
Library           SeleniumLibrary
Resource          objects.robot
Resource          keywords.robot
Suite Setup       Initialize Tests
Suite Teardown    End Tests
# Test Teardown     End Tests

*** Variables ***


*** Test Cases ***
MERC-374 My Projects landing page for empty state
    Login    username=emptyprojects@gmail.com   password=password
    Navigate to my projects page
    Verify my projects page displayed for empty state
    
MERC-374 My Projects landing page for favorites only state
    Logout
    Login    username=favonly@gmail.com   password=password
    Navigate to my projects page
    Verify my projects page displayed for favorites only state
    
MERC-374 My Projects landing page for populated state
    Logout
    Login    username=populatedstate@gmail.com   password=password
    Navigate to my projects page
    Verify my projects page displayed for favorites only state


*** Keywords ***  

           