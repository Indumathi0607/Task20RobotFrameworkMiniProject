Documentation    This suite is to validate cart and checkout screens in the Swag Labs website.

*** Settings ***
Resource    ../resources/common_keywords.robot
Resource    variables.robot


*** Test Cases ***

TC3 Add Product To Cart
    [Documentation]    Testcase to validate the product details in Cart
    Open Webpage
    Enter Credentials And Login    ${PASSWORD}
    #Close Change Password PopUp
    Verify Products Page Is Loaded After Login
    Add Product To The Cart    ${SINGLE_PRODUCT}
    Validate The Product Count In The Cart Icon    ${SINGLE_PRODUCT}
    Verify The Product Added To The Cart    ${SINGLE_PRODUCT}
    [Teardown]    Close Browser

TC4 Verify The Product Details In The Checkout Overview
    [Documentation]    Testcase to validate the product details in the Checkout screen
    Open Webpage
    Enter Credentials And Login    ${PASSWORD}
    #Close Change Password PopUp
    Verify Products Page Is Loaded After Login
    Add Product To The Cart    ${EMPTY}    @{MULTIPLE_PRODUCTS}
    Validate The Product Count In The Cart Icon    ${EMPTY}    @{MULTIPLE_PRODUCTS}
    Verify The Product Added To The Cart    ${EMPTY}    @{MULTIPLE_PRODUCTS}
    Enter Your Information And Proceed With Checkout
    Verify Product Quantity and Description In Checkout Overview    1
    [Teardown]    Close Browser





