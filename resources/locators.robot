[Documentation]    This robot file is to store all the locators as variables in single file

*** Settings ***
Library    SeleniumLibrary
Resource    variables.robot


*** Variables ***

#Locators of home page
${HOME_SCREEN_TITLE}    class=login_logo
${USERNAME_INPUT}    id=user-name
${PASSWORD_INPUT}    id=password
${LOGIN_BUTTON}    name=login-button
${ERROR_MESSAGE}    xpath=//div[@class='error-message-container error']

#Locators of Products page
${BURGER_MENU}    id=react-burger-menu-btn
${PRODUCTS_TITLE}    xpath=//span[@class='title' and text() = 'Products']
${Add_TO_CART}    id=add-to-cart
${BACK_TO_PRODUCTS}    id=back-to-products
${CART_BADGE_COUNT}    class=shopping_cart_badge
${GOTO_CART}    class=shopping_cart_link
${YOUR_CART_TITLE}    //span[@class= 'title' and text()='Your Cart']
${CHECKOUT_BUTTON}    id=checkout

#Locators in Your Information screen
${YOUR_INFORMATION_TITLE}    xpath=//span[text()='Checkout: Your Information']
${FIRST_NAME_TEXTBOX}    id=first-name
${LAST_NAME_TEXTBOX}    id=last-name
${POSTAL_CODE_TEXTBOX}    id=postal-code
${CONTINUE_BUTTON}    id=continue


#Locators in Checkout Overview screen
${CHECKOUT_OVERVIEW_TITLE}    xpath=//span[text()='Checkout: Overview']

*** Keywords ***
Click On Given Element
    [Documentation]    Clicking on given product
    [Arguments]    ${PRODUCT_NAME}
    Click Element  xpath=//div[text()='${PRODUCT_NAME}']

Verify Product In Cart
    [Documentation]    Verifying the given product is displayed or not
    [Arguments]    ${PRODUCT_NAME}
    Element Should Be Visible    xpath=//div[text()='${PRODUCT_NAME}']


Verify The Quantity Of Given Product
    [Documentation]    To validate the quantity of each product
    [Arguments]    ${PRODUCT_NAME}    ${QUANTITY}
    Element Text Should Be    xpath=//div[@class='inventory_item_name' and text()='${PRODUCT_NAME}']/ancestor::div[@class='cart_item']//div[@class='cart_quantity']    1

