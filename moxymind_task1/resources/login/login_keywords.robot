*** Settings ***
Library      SeleniumLibrary
Variables    ../../variables/test_data.py
Variables    ../../variables/css_locators.py

*** Keywords ***
Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text    ${CSS_USER_NAME}    ${username}
    Input Text    ${CSS_PASSWORD}     ${password}
    Click Button  ${CSS_LOGIN_BUTTON}

Login As Standard User
    Login With Credentials    ${VALID_USERNAME}    ${PASSWORD}
    Wait Until Location Contains    inventory.html
    Wait Until Element Is Visible    ${CSS_PAGE_TITLE}

Verify Inventory Page Is Open
    Location Should Contain    inventory.html
    Element Text Should Be    ${CSS_PAGE_TITLE}    Products

Verify Login Error Message
    [Arguments]    ${expected_error}
    Wait Until Element Is Visible    ${CSS_ERROR_MESSAGE}
    Element Should Contain    ${CSS_ERROR_MESSAGE}    ${expected_error}