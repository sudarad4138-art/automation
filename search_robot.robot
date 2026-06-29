*** Settings ***
Library    SeleniumLibrary
*** Keywords ***

*** Test Cases ***
Search Google Successfully

    ### Open Browser    https://www.google.com    chrome
    Input Text      aria-label="ค้นหา"    Robot Framework
    Press Keys      aria-label="ค้นหา"    ENTER
    Title Should Contain    Robot Framework
    [Teardown]      Close Browser
    ###