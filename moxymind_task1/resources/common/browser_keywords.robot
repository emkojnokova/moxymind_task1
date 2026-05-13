*** Settings ***
Library      SeleniumLibrary
Variables    ../../variables/test_data.py
Variables    ../../variables/css_locators.py

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    5 seconds
    Wait Until Element Is Visible    ${CSS_USER_NAME}

Close Test Browser
    Close Browser