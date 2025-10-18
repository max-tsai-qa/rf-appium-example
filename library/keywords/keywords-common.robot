*** Settings ***
Resource    ../../init.robot

*** Keywords ***
#---------- Element ----------


#---------- Keywords ----------
Click Page Element
    [Documentation]    Click element when page contains element
    [Arguments]    ${element}    ${timeout}=10s
    Wait Until Page Contains Element    ${element}    ${timeout}
    Click Element    ${element}

Input Text Into Element
    [Documentation]    Input text into element when page contains element
    [Arguments]    ${element}    ${text}    ${clear_text}=${FALSE}
    Wait Until Page Contains Element    ${element}
    IF    ${clear_text}    Clear Text    ${element}
    Input Text    ${element}    ${text}

#---------- Verify ----------
Verify Element Should Contain Text
    [Documentation]    Verify element should contain text
    [Arguments]    ${element}    ${text}    ${timeout}=5s
    Wait Until Page Contains Element    ${element}    ${timeout}
    Element Should Contain Text    ${element}    ${text}

Verify Element Text Should Display Correctly
    [Documentation]    Verify element text should display expect
    [Arguments]    ${element}    ${text}    ${timeout}=5s
    Wait Until Page Contains Element    ${element}    ${timeout}
    Element Text Should Be    ${element}    ${text}

Verify Page Should Contain Element
    [Documentation]    Verify page should contain element
    [Arguments]    ${element}    ${timeout}=5s
    Wait Until Page Contains Element    ${element}    ${timeout}
    Page Should Contain Element    ${element}
