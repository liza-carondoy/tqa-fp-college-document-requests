*** Settings ***
Library    SeleniumLibrary
Library    Collections
Library    String
Library    DateTime
Resource    secrets.robot
Test Setup    Open Fresh Browser
Test Teardown    Close All Browsers

*** Variables ***
${BASE_URL}    http://127.0.0.1:5174/
${BROWSER}     chrome
${LENGTH_ERROR}    Purpose must contain 3–200 characters after trimming.

*** Test Cases ***
TC-F01 Valid Role Login
    [Tags]    smoke
    Login As    student_demo
    Page Should Contain    Signed in as student_demo
    Click Button    id:logout
    Login As    staff_demo
    Page Should Contain    Signed in as staff_demo
    Page Should Contain    All requests

TC-F02 Reject Wrong Password
    [Tags]    smoke
    Input Text    id:username    student_demo
    Input Password    id:password    deliberately-invalid
    Click Button    css:#login-form button
    Wait Until Element Contains    id:message    Invalid username or password.
    Element Should Not Be Visible    id:logout

TC-F03 Create And Estimate All Document Types
    [Tags]    smoke
    Login As    student_demo
    ${refs}=    Create List
    FOR    ${type}    ${days}    IN    Enrollment Certificate    2    Transcript    5    Good Moral Certificate    3
        ${before}=    Request Count
        Submit Purpose    ${type}    Scholarship
        Wait Until Keyword Succeeds    10s    200ms    Count Is    ${before + 1}
        Wait Until Element Contains    id:message    Saved
        ${message}=    Get Text    id:message
        ${ref}=    Evaluate    $message.split()[1].rstrip('.')
        List Should Not Contain Value    ${refs}    ${ref}
        Append To List    ${refs}    ${ref}
        ${row}=    Get Text    xpath=//tbody[@id='request-list']/tr[td[1]='${ref}']
        ${dates}=    Get Regexp Matches    ${row}    \\d{4}-\\d{2}-\\d{2}
        ${expected}=    Add Time To Date    ${dates}[0]    ${days} days    result_format=%Y-%m-%d
        Should Be Equal    ${dates}[1]    ${expected}
        Should Contain    ${row}    Pending
        ${after}=    Request Count
        Should Be Equal As Integers    ${after}    ${before + 1}
    END

TC-F04 Reject Missing Fields
    Login As    student_demo
    ${before}=    Request Count
    Submit Purpose    Transcript    ${EMPTY}
    Wait Until Element Contains    id:message    ${LENGTH_ERROR}
    Submit Purpose    Transcript    ${SPACE}${SPACE}${SPACE}
    Wait Until Element Contains    id:message    ${LENGTH_ERROR}
    Select From List By Value    id:document_type_id    ${EMPTY}
    Input Text    id:purpose    Scholarship
    Click Button    css:#request-form button
    Wait Until Element Contains    id:message    Select a supported document type.
    ${after}=    Request Count
    Should Be Equal As Integers    ${after}    ${before}

TC-F05 Purpose Length 2
    [Template]    Boundary Purpose
    2    reject
TC-F06 Purpose Length 3
    [Template]    Boundary Purpose
    3    accept
TC-F07 Purpose Length 4
    [Template]    Boundary Purpose
    4    accept
TC-F08 Purpose Length 199
    [Template]    Boundary Purpose
    199    accept
TC-F09 Purpose Length 200
    [Template]    Boundary Purpose
    200    accept
TC-F10 Purpose Length 201
    [Template]    Boundary Purpose
    201    reject

TC-F13 Exact Search And Combined Filters
    Login As    staff_demo
    Input Text    id:reference    DT-000001
    Click Button    css:#filters button[type=submit], #filters button:not([type])
    Wait Until Keyword Succeeds    5s    200ms    Element Text Should Be    id:count    1 request(s)
    Element Text Should Be    xpath=//tbody[@id="request-list"]/tr/td[1]    DT-000001
    Input Text    id:reference    DT-999999
    Click Button    css:#filters button:not([type])
    Wait Until Keyword Succeeds    5s    200ms    Element Text Should Be    id:count    0 request(s)
    Click Button    id:clear
    Wait Until Keyword Succeeds    5s    200ms    Count Is Positive
    Select From List By Label    id:type-filter    Transcript
    Select From List By Label    id:status-filter    Pending
    Click Button    css:#filters button:not([type])
    Wait Until Keyword Succeeds    5s    200ms    Filtered Rows Match

Boundary Matrix (TC-F05 to TC-F10)
    [Template]    Boundary Purpose
    2      reject
    3      accept
    4      accept
    199    accept
    200    accept
    201    reject

*** Keywords ***
Open Fresh Browser
    Open Browser    ${BASE_URL}    ${BROWSER}
    Set Window Size    1440    950
    Set Selenium Timeout    10s
    Wait Until Element Is Visible    id:username

Login As
    [Arguments]    ${username}
    Wait Until Element Is Visible    id:username
    Input Text    id:username    ${username}
    IF    $username == 'staff_demo'
        Input Password    id:password    ${STAFF_PASSWORD}
    ELSE
        Input Password    id:password    ${STUDENT_PASSWORD}
    END
    Click Button    css:#login-form button
    Wait Until Element Is Visible    id:request-form
    Wait Until Keyword Succeeds    10s    200ms    Request Count

Submit Purpose
    [Arguments]    ${type}    ${purpose}
    Select From List By Label    id:document_type_id    ${type}
    Input Text    id:purpose    ${purpose}
    Click Button    css:#request-form button

Request Count
    ${text}=    Get Text    id:count
    Should Match Regexp    ${text}    ^[0-9]+ request
    ${n}=    Evaluate    int($text.split()[0])
    RETURN    ${n}

Boundary Purpose
    [Arguments]    ${length}    ${outcome}
    ${on_login}=    Run Keyword And Return Status    Element Should Be Visible    id:username
    IF    not ${on_login}
        Close All Browsers
        Open Fresh Browser
    END
    Login As    student_demo
    ${before}=    Request Count
    ${purpose}=    Evaluate    'A' * int($length)
    Submit Purpose    Enrollment Certificate    ${purpose}
    IF    $outcome == 'reject'
        Wait Until Element Contains    id:message    ${LENGTH_ERROR}
        ${after}=    Request Count
        Should Be Equal As Integers    ${after}    ${before}
    ELSE
        Wait Until Keyword Succeeds    10s    200ms    Count Is    ${before + 1}
        Wait Until Element Contains    id:message    Saved
        ${message}=    Get Text    id:message
        ${ref}=    Evaluate    $message.split()[1].rstrip('.')
        ${row}=    Get Text    xpath=//tbody[@id='request-list']/tr[td[1]='${ref}']
        Should Contain    ${row}    Pending
        ${saved}=    Get Text    xpath=//tbody[@id='request-list']/tr[td[1]='${ref}']/td[3]
        Should Be Equal    ${saved}    ${purpose}
        ${after}=    Request Count
        Should Be Equal As Integers    ${after}    ${before + 1}
    END

Filtered Rows Match
    ${rows}=    Get WebElements    css:#request-list tr
    Should Not Be Empty    ${rows}
    FOR    ${row}    IN    @{rows}
        ${cells}=    Evaluate    $row.find_elements("tag name", "td")
        ${doc}=    Get Text    ${cells}[2]
        ${status}=    Get Text    ${cells}[6]
        Should Be Equal    ${doc}    Transcript
        Should Be Equal    ${status}    Pending
    END

Count Is
    [Arguments]    ${expected}
    ${actual}=    Request Count
    Should Be Equal As Integers    ${actual}    ${expected}

Count Is Positive
    ${actual}=    Request Count
    Should Be True    ${actual} > 0
