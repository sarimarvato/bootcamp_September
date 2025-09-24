*** Settings ***
Library    Browser
Resource    ../Variables/login_variables.robot
Resource    ../Locators/login_locators.robot

*** Keywords ***
Open Browser To Login Page
    New Browser    browser=${BROWSER}    headless=false
    New Page    ${URL}
    
Input Username
    [Arguments]    ${username}
    Fill Text    ${USERNAME_FIELD}    ${username}

Input Password
    [Arguments]    ${password}
    Fill Text    ${PASSWORD_FIELD}    ${password}

Click Login Button
    Click    ${LOGIN_BUTTON}

Login Should Be Successful
    Get Text    h1    ==    Logged In Successfully

Error Message Should Be Visible
    [Arguments]    ${expected_message}
    Get Text    ${ERROR_MESSAGE}    ==    ${expected_message}

Login With Valid Credentials
    Input Username    ${VALID_USERNAME}
    Input Password    ${VALID_PASSWORD}
    Click Login Button
    Login Should Be Successful