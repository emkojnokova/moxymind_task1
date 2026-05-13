*** Settings ***
Documentation     Login tests for SauceDemo.
Resource          ../../resources/common/browser_keywords.robot
Resource          ../../resources/login/login_keywords.robot
Variables         ../../variables/test_data.py
Variables         ../../variables/css_locators.py
Test Setup        Open Browser To Login Page
Test Teardown     Close Test Browser

*** Test Cases ***
TC01 Valid Login
    [Documentation]    Tento test je dôležitý preto, lebo prihlásenie je vstupnou bránou do celej aplikácie. Ak sa používateľ nevie prihlásiť so správnymi údajmi, nevie sa dostať k produktom ani pokračovať v nákupe.
    Login As Standard User
    Verify Inventory Page Is Open

TC02 Invalid Login Shows Error Message
    [Documentation]    Tento test je dôležitý preto, lebo aplikácia musí používateľovi jasne povedať, že zadal nesprávne údaje. Je to podstatné nielen kvôli bezpečnosti, ale aj kvôli tomu, aby používateľ rozumel, prečo sa nevie prihlásiť, tzv. error hláška musí byť user friendly.
    Login With Credentials    ${INVALID_USERNAME}    ${PASSWORD}
    Verify Login Error Message    ${ERROR_INVALID_LOGIN}
