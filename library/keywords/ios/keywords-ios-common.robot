*** Settings ***
Resource    ../../../init.robot

*** Keywords ***
#---------- Element ----------



#---------- Keywords ----------
Open Test Application
    Open Application    ${APPIUM_SESSION_URL}
    ...                 platformName=iOS
    ...                 automationName=XCUITest
    ...                 bundleId=com.apple.mobileslideshow
    ...                 deviceName=iPhone 16 Pro
    ...                 includeSafariInWebviews=${True}
    ...                 newCommandTimeout=${3600}
    ...                 connectHardwareKeyboard=${True}

#---------- Verify ----------
