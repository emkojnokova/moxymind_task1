*** Settings ***
Documentation     Checkout tests for SauceDemo.
Resource          ../../resources/common/browser_keywords.robot
Resource          ../../resources/login/login_keywords.robot
Resource          ../../resources/cart/cart_keywords.robot
Resource          ../../resources/checkout/checkout_keywords.robot
Variables         ../../variables/test_data.py
Variables         ../../variables/css_locators.py
Test Setup        Open Browser To Login Page
Test Teardown     Close Test Browser

*** Test Cases ***
TC04 Complete Checkout
    [Documentation]    Tento test je dôležitý preto, lebo checkout je najdôležitejšia časť celého nákupného flow. Ak používateľ nevie dokončiť objednávku, aplikácia síce vyzerá funkčne, ale z pohľadu biznisu neplní svoj hlavný účel.
    Login As Standard User
    Add Backpack To Cart
    Open Cart
    Verify Backpack Is In Cart
    Start Checkout
    Fill Checkout Information
    Finish Checkout
    Verify Checkout Completed Successfully
