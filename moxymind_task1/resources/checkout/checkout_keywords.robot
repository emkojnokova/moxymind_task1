*** Settings ***
Library      SeleniumLibrary
Variables    ../../variables/test_data.py
Variables    ../../variables/css_locators.py

*** Keywords ***
Start Checkout
    Click Button    ${CSS_CHECKOUT_BUTTON}
    Wait Until Location Contains    checkout-step-one.html

Fill Checkout Information
    Input Text    ${CSS_FIRST_NAME}    ${FIRST_NAME}
    Input Text    ${CSS_LAST_NAME}     ${LAST_NAME}
    Input Text    ${CSS_POSTAL_CODE}   ${POSTAL_CODE}
    Click Button  ${CSS_CONTINUE_BUTTON}
    Wait Until Location Contains    checkout-step-two.html

Finish Checkout
    Click Button    ${CSS_FINISH_BUTTON}
    Wait Until Location Contains    checkout-complete.html

Verify Checkout Completed Successfully
    Wait Until Element Is Visible    ${CSS_CHECKOUT_COMPLETE_HEADER}
    Element Text Should Be    ${CSS_CHECKOUT_COMPLETE_HEADER}    ${CHECKOUT_SUCCESS_TEXT}
 