*** Settings ***
Resource    ../../../init.robot

*** Keywords ***
#---------- Element ----------



#---------- Keywords ----------
Open Test Application
    Open Application    ${APPIUM_SESSION_URL}
    ...                 platformName=Android
    ...                 automationName=uiautomator2
    ...                 deviceName=Android
    ...                 appPackage=com.google.android.apps.photos
    ...                 appActivity=.home.HomeActivity
    ...                 newCommandTimeout=${3600}
    ...                 noReset=${True}

#---------- Verify ----------
