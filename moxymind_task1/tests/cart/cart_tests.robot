*** Settings ***
Documentation     Cart tests for SauceDemo.
Resource          ../../resources/common/browser_keywords.robot
Resource          ../../resources/login/login_keywords.robot
Resource          ../../resources/cart/cart_keywords.robot
Variables         ../../variables/test_data.py
Variables         ../../variables/css_locators.py
Test Setup        Open Browser To Login Page
Test Teardown     Close Test Browser

*** Test Cases ***
TC03 Add Remove And Re-Add Product To Cart
    [Documentation]    Tento test je dôležitý preto, lebo práca s pridávaním produktov do košíka je jedna z hlavných častí nákupného procesu. Používateľ musí vedieť produkt pridať, odstrániť aj znovu pridať bez toho, aby sa košík správal zvláštne.
    Login As Standard User
    Add Backpack To Cart
    Verify Backpack Remove Button Is Visible
    Open Cart
    Verify Backpack Is In Cart
    Go Back
    Remove Backpack From Cart
    Verify Backpack Add Button Is Visible
    Open Cart
    Verify Cart Is Empty
    Go Back
    Add Backpack To Cart
    Verify Backpack Remove Button Is Visible
    Open Cart
    Verify Backpack Is In Cart
