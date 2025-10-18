*** Settings ***
Documentation    Test ${PLATFORM}
Resource    ../init.robot
Test Teardown     Close Application

*** Test Cases ***
Test Photos Search
    Open Test Application
    Click Page Element    ${Search_Button}
    IF    '${PLATFORM}' == 'android'    Click Page Element    ${Search_Bar}
    Input Text Into Element    ${Search_Input}    Test_Search
    Sleep    2s
