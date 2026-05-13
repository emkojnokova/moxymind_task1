# Moxymind Technical Task #1 - Frontend Test Automation
This repository contains an automated UI test solution for SauceDemo. It's built with Robot Framework and SeleniumLibrary.

## System Under Test
- https://www.saucedemo.com/

## Tech Stack
- Robot Framework
- SeleniumLibrary
- Python

## Framework Structure
The framework is organized to separate test data, locators and reusable business actions:

moxymind_task1/
├── requirements.txt
├── README.md
├── variables/
│   ├── test_data.py
│   └── css_locators.py
├── resources/
│   └── keywords/
│       ├── common/
│       │   └── browser_keywords.robot
│       ├── login/
│       │   └── login_keywords.robot
│       ├── cart/
│       │   └── cart_keywords.robot
│       └── checkout/
│           └── checkout_keywords.robot
├── tests/
│   ├── login/
│   │   └── login_tests.robot
│   ├── cart/
│   │   └── cart_tests.robot
│   └── checkout/
│       └── checkout_tests.robot
└── results/


## Implemented Test Cases

### 1. TC01 Valid Login
**Why it is essential:** Login is the entry point to the application. If a valid user cannot sign in, the core functionality of the system becomes inaccessible.

### 2. TC02 Invalid Login Shows Error Message
**Why it is essential:** The application must reject invalid credentials and provide understandable and user friendly feedback to the user. This test validates access control and error handling.

### 3. TC03 Add Remove And Re-Add Product To Cart
**Why it is essential:** Cart management is a core e-commerce feature. The user must be able to add a product, remove it, verify the empty cart state and add it again successfully.

### 4. TC04 Complete Checkout
**Why it is essential:** Checkout is the main end-to-end business flow. It verifies that a user can successfully complete a purchase.

## Installation requirments
1. Create and activate a virtual environment:

### for macOS / Linux
python3 -m venv venv
source venv/bin/activate

### for Windows
python -m venv venv
venv\Scripts\activate

2. Install dependencies:
pip install -r requirements.txt

3. Make sure Chrome browser is installed.

## Run Tests

Run all tests:
robot -d results tests/      

Run login tests only:
robot -d results tests/login/

Run one test case:
robot -d results -t "TC03 Add Remove And Re-Add Product To Cart" tests/cart/cart_tests.robot