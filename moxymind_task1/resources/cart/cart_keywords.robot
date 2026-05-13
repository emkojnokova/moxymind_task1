*** Settings ***
Library      SeleniumLibrary
Variables    ../../variables/test_data.py
Variables    ../../variables/css_locators.py

*** Keywords ***
Add Backpack To Cart
    Wait Until Element Is Visible    ${CSS_ADD_BACKPACK}
    Click Button    ${CSS_ADD_BACKPACK}

Remove Backpack From Cart
    Wait Until Element Is Visible    ${CSS_REMOVE_BACKPACK}
    Click Button    ${CSS_REMOVE_BACKPACK}

Verify Backpack Remove Button Is Visible
    Element Should Be Visible    ${CSS_REMOVE_BACKPACK}

Verify Backpack Add Button Is Visible
    Element Should Be Visible    ${CSS_ADD_BACKPACK}

Open Cart
    Click Element    ${CSS_CART_LINK}
    Wait Until Location Contains    cart.html

Verify Backpack Is In Cart
    Wait Until Element Is Visible    ${CSS_CART_ITEM_NAME}
    Element Should Contain    ${CSS_CART_ITEM_NAME}    ${BACKPACK_NAME}

Verify Cart Is Empty
    Page Should Not Contain Element    ${CSS_CART_ITEM}
