*** Settings ***
# Robot Framework Libarary
Library    AppiumLibrary
Library    OperatingSystem
Library    String

# Setting
Variables    ./setting.py

# Integration

# Location
Variables     ./resource/location/${PLATFORM}/element-common.py

# Keywords
Resource    ./library/keywords/keywords-common.robot
Resource    ./library/keywords/${PLATFORM}/keywords-${PLATFORM}-common.robot