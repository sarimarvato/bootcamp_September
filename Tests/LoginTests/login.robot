*** Settings ***
Documentation    Test suite for login functionality
Resource         ../../Resources/Keywords/login_keywords.robot
Test Setup      Open Browser To Login Page
Test Teardown   Close Browser

*** Test Cases ***
Valid Login
    [Documentation]    Test login with valid credentials
    [Tags]    smoke    login    positive
    Login With Valid Credentials

Invalid Username
    [Documentation]    Test login with incorrect username
    [Tags]    login    negative
    Input Username    incorrectUser
    Input Password    ${VALID_PASSWORD}
    Click Login Button
    Error Message Should Be Visible    Your username is invalid!

Invalid Password
    [Documentation]    Test login with incorrect password
    [Tags]    login    negative
    Input Username    ${VALID_USERNAME}
    Input Password    incorrectPassword
    Click Login Button
    Error Message Should Be Visible    Your password is invalid!

Empty Username
    [Documentation]    Test login with empty username
    [Tags]    login    negative
    Input Password    ${VALID_PASSWORD}
    Click Login Button
    Error Message Should Be Visible    Your username is invalid!

Empty Password
    [Documentation]    Test login with empty password
    [Tags]    login    negative
    Input Username    ${VALID_USERNAME}
    Click Login Button
    Error Message Should Be Visible    Your password is invalid!

Empty Credentials
    [Documentation]    Test login with empty credentials
    [Tags]    login    negative
    Click Login Button
    Error Message Should Be Visible    Your username is invalid!

Special Characters Username
    [Documentation]    Test login with special characters in username
    [Tags]    login    negative
    Input Username    @#$%^&*
    Input Password    ${VALID_PASSWORD}
    Click Login Button
    Error Message Should Be Visible    Your username is invalid!

SQL Injection Attempt
    [Documentation]    Test login with SQL injection attempt
    [Tags]    login    negative    security
    Input Username    ' OR '1'='1
    Input Password    ' OR '1'='1
    Click Login Button
    Error Message Should Be Visible    Your username is invalid!