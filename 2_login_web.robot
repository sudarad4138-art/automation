*** Settings ***    
Library    SeleniumLibrary
*** Variables ***
${website}    http://the-internet.herokuapp.com/login
${username}    tomsmith
${username_invalid}    tomholland
${password}    SuperSecretPassword!
${password_invalid}    Password!

*** Test Cases ***
Login success
    [Setup]    Open Browser To Login Page
    Input Text    id=username    ${username}
    Input Text    id=password    ${password}
    Click Button    Login
    Wait Until Element Contains    id=flash    You logged into a secure area!

    Click Link    Logout
    Wait Until Element Contains    id=flash    You logged out of the secure area!
    
    [Teardown]    Close Browser

Login failed - Password incorrect
    [Setup]    Open Browser To Login Page
    Input Text    id=username    ${username}
    Input Text    id=password    ${password_invalid}
    Click Button    Login
    Wait Until Element Contains    id=flash-messages     Your password is invalid!
    Sleep    5
    [Teardown]    Close Browser

Login failed - Username not found
    [Setup]    Open Browser To Login Page
    Input Text    id=username    ${username_invalid}
    Input Text    id=password    ${password_invalid}
    Click Button    Login
    Wait Until Element Contains    id=flash-messages     Your username is invalid!
    Sleep    5
    [Teardown]    Close Browser

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${website}    chrome