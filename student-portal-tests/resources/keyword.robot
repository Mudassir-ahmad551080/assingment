*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}           http://localhost:8000/studentportal
${BROWSER}       Chrome
${VALID_USER}    student1
${VALID_PASS}    12345
${INVALID_PASS}  wrong

*** Keywords ***
Open Student Portal
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Login With Credentials
    [Arguments]    ${username}    ${password}
    Input Text     id=username    ${username}
    Input Text     id=password    ${password}
    Click Button   id=loginBtn

Verify Successful Login
    Page Should Contain    Welcome

Verify Login Failure
    Page Should Contain    Invalid Credentials

Signup New User
    Input Text     id=name      Test User
    Input Text     id=email     testuser@example.com
    Input Text     id=password  12345
    Click Button   id=signupBtn
    Page Should Contain    Signup Successful

Register Course
    Click Link     id=course-CS101
    Click Button   id=registerBtn
    Page Should Contain    Course Registered

Logout User
    Click Button   id=logoutBtn
    Page Should Contain    Login Page
