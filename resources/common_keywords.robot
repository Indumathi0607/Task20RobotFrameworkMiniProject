*** Settings ***
Library    SeleniumLibrary
Resource    variables.robot
Resource    locators.robot

*** Keywords ***
Open Webpage
    [Documentation]    Launches the SauceDemo Webpage in Chrome Browser
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Enter Credentials And Login
    [Documentation]    Enters the username, password and clicking on Login button
    [Arguments]    ${PASSWORD}
    Element Should Be Visible    ${HOME_SCREEN_TITLE}
    Input Text    ${USERNAME_INPUT}    ${USERNAME}
    Input Password    ${PASSWORD_INPUT}    ${PASSWORD}
    Click Button    ${LOGIN_BUTTON}
    Capture Page Screenshot


Verify Products Page Is Loaded After Login
    [Documentation]    Verify the login is success and products are loaded
    Wait Until Element Is Visible    ${BURGER_MENU}
    Element Should Be Visible    ${BURGER_MENU}
    Element Text Should Be    ${PRODUCTS_TITLE}    Products    Products page is loaded
    Capture Page Screenshot


Verify Login Error Is Shown
    [Documentation]    Verifies error message is shown for login with invalid credentials
    Wait Until Element Is Visible    ${ERROR_MESSAGE}
    Element Should Contain    ${ERROR_MESSAGE}    ${ERROR_MESSAGE_CONTENT}    Error message is shown
    Capture Page Screenshot


Add Product To The Cart
    [Documentation]    Select the given product/products
    [Arguments]    ${SINGLE_PRODUCT}    @{PRODUCT_DETAIL}
    IF    '${SINGLE_PRODUCT}' != '${EMPTY}'
         Click On Given Element    ${SINGLE_PRODUCT}
         Click Element    ${Add_TO_CART}
         Click Element    ${BACK_TO_PRODUCTS}

    ELSE
        FOR    ${PRODUCT}    IN    @{PRODUCT_DETAIL}
            Wait Until Element Is Visible    ${PRODUCTS_TITLE}
            Click On Given Element    ${PRODUCT}
            Click Element    ${Add_TO_CART}
            Click Element    ${BACK_TO_PRODUCTS}
        END
    END
    Capture Page Screenshot

Validate The Product Count In The Cart Icon
    [Documentation]    Validates the product count in the cart symbol
    [Arguments]    ${SINGLE_PRODUCT}='${EMPTY}'    @{PRODUCT_DETAIL}
    Wait Until Element Is Visible    ${CART_BADGE_COUNT}
    IF    '${SINGLE_PRODUCT}'!='${EMPTY}'
        Element Text Should Be    ${CART_BADGE_COUNT}    1
    ELSE
        ${COUNT}=    Get Length    ${PRODUCT_DETAIL}
        Element Text Should Be    ${CART_BADGE_COUNT}    ${COUNT}
    END
        Capture Page Screenshot

Verify The Product Added To The Cart
    [Documentation]    Validate the navigation to the cart and then the product deatils in the cart
    [Arguments]    ${SINGLE_PRODUCT}='${EMPTY}'    @{PRODUCT_DETAIL}
    Click Element    ${GOTO_CART}
    Wait Until Element Is Visible    ${YOUR_CART_TITLE}
    IF    '${SINGLE_PRODUCT}'!='${EMPTY}'
        Verify Product In Cart    ${SINGLE_PRODUCT}
    ELSE
        FOR    ${PRODUCT}    IN    @{PRODUCT_DETAIL}
            Verify Product In Cart    ${PRODUCT}
        END
    END
    Capture Page Screenshot

Enter Your Information And Proceed With Checkout
    [Documentation]    Navigate to Checkout screen by filling in the personal details
    Click Button    ${CHECKOUT_BUTTON}
    Wait Until Element Is Visible    ${YOUR_INFORMATION_TITLE}
    Input Text    ${FIRST_NAME_TEXTBOX}    ${FIRST_NAME}
    Input Text    ${LAST_NAME_TEXTBOX}    ${LAST_NAME}
    Input Text    ${POSTAL_CODE_TEXTBOX}    ${POSTAL_CODE}
    Click Button    ${CONTINUE_BUTTON}

Verify Product Quantity and Description In Checkout Overview
    [Documentation]    Verifying the product name and quantity in the Checkout Overview screen
    [Arguments]    ${QUANTITY}
    Wait Until Element Is Visible    ${CHECKOUT_OVERVIEW_TITLE}
    FOR    ${PRODUCT}    IN    @{MULTIPLE_PRODUCTS}
        Verify Product In Cart    ${PRODUCT}
        Verify The Quantity Of Given Product    ${PRODUCT}    ${QUANTITY}
    END
    Capture Page Screenshot

Close Change Password PopUp
    [Documentation]    Closes the change password pop up if displayes
    Wait Until Element Is Visible    //button[text()="OK"]
    ${Alert_present}=    Run Keyword And Return Status    Page Should Contain Element    //button[text()="OK"]
    IF   ${Alert_present}
         Log    Change password alert is present
         Click Button    //button[text()="OK"]
    ELSE
         Log    No alert present
    END
