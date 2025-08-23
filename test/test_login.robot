Documentation    This suite tests the login functionality
...               for the Swag Labs website. Includes valid and invalid login scenarios.

*** Settings ***
Resource    ../resources/common_keywords.robot
Resource    variables.robot



*** Test Cases ***
TC1 Login Successful
    [Documentation]    Test successful login using valid credentials
    Open Webpage
    Enter Credentials And Login    ${PASSWORD}
    #Close Change Password PopUp
    Verify Products Page Is Loaded After Login
    [Teardown]    Close Browser

TC2 Unsuccessful Login
    [Documentation]    Test case to verify login is failed for invalid credentials
    Open Webpage
    Enter Credentials And Login    ${INVALID_PASSWORD}
    Verify Login Error Is Shown
    [Teardown]    Close Browser

