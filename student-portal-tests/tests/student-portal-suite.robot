*** Settings ***
Documentation    Test suite for Student Portal Web Application
Resource         ../resources/keywords.robot
Library          SeleniumLibrary
Suite Setup      Open Student Portal
Suite Teardown   Close Browser

*** Test Cases ***
Valid Login Test
    Login With Credentials    ${VALID_USER}    ${VALID_PASS}
    Verify Successful Login

Invalid Login Test
    Login With Credentials    ${VALID_USER}    ${INVALID_PASS}
    Verify Login Failure

Signup Test
    Signup New User

Course Registration Test
    Register Course

Logout Test
    Logout User
