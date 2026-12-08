*** Settings ***
Library    SeleniumLibrary
Library    Collections
Resource    secrets.robot
Test Teardown    Close All Browsers

*** Variables ***
${BASE_URL}    http://127.0.0.1:5174/

*** Test Cases ***
TC-NF01 Staff List Load With 50 Records
    Open Browser    ${BASE_URL}    chrome
    Set Window Size    1440    950
    Wait Until Element Is Visible    id:username
    Input Text    id:username    staff_demo
    Input Password    id:password    ${STAFF_PASSWORD}
    Click Button    css:#login-form button
    Wait Until Keyword Succeeds    10s    200ms    Element Text Should Be    id:count    50 request(s)
    ${times}=    Create List
    FOR    ${i}    IN RANGE    3
        Reload Page
        Wait Until Keyword Succeeds    10s    100ms    Element Text Should Be    id:count    50 request(s)
        ${ms}=    Execute Javascript    return performance.now();
        Append To List    ${times}    ${ms}
        Log To Console    Run ${i + 1}: ${ms} ms (50 records)
        Capture Page Screenshot    ${OUTPUT DIR}${/}NF01-run-${i + 1}.png
    END
    FOR    ${ms}    IN    @{times}
        Should Be True    ${ms} < 3000
    END

TC-NF05 Signed Out Session Security
    Open Browser    ${BASE_URL}    chrome
    Wait Until Element Is Visible    id:username
    ${before}=    Execute Async Javascript    const done=arguments[arguments.length-1]; fetch('/api/requests').then(r=>done(r.status)).catch(()=>done(0));
    Should Be Equal As Integers    ${before}    401
    Input Text    id:username    student_demo
    Input Password    id:password    ${STUDENT_PASSWORD}
    Click Button    css:#login-form button
    Wait Until Element Is Visible    id:request-form
    Click Button    id:logout
    Wait Until Element Is Visible    id:username
    ${after}=    Execute Async Javascript    const done=arguments[arguments.length-1]; fetch('/api/requests').then(r=>done(r.status)).catch(()=>done(0));
    Should Be Equal As Integers    ${after}    401
    Log To Console    TC-NF05 before=${before}, after=${after}
    Capture Page Screenshot    ${OUTPUT DIR}${/}NF05-signed-out.png
