*** Settings ***
Library    SeleniumLibrary
Resource    secrets.robot
Test Setup    Staff Login
Test Teardown    Close All Browsers

*** Test Cases ***
DEF-001 Action Labels Remain Intact
    Select From List By Label    id:document_type_id    Transcript
    ${long}=    Evaluate    'A' * 200
    Input Text    id:purpose    ${long}
    Click Button    css:#request-form button
    Wait Until Element Contains    id:message    Saved
    ${ok}=    Execute Javascript    return [...document.querySelectorAll('.actions button')].every(b=>getComputedStyle(b).whiteSpace==='nowrap' && b.scrollWidth<=b.clientWidth);
    Should Be True    ${ok}
    Scroll Element Into View    css:#request-list tr:first-child
    Capture Page Screenshot    ${OUTPUT DIR}${/}DEF-001-confirmation.png

DEF-002 Empty Report Date Is Rejected
    Scroll Element Into View    id:report
    Click Button    id:report
    Wait Until Element Contains    id:report-result    request(s)
    Execute Javascript    document.querySelector('#report-date').value='';
    Click Button    id:report
    Wait Until Element Contains    id:report-result    Select a valid creation date.
    Element Should Not Contain    id:report-result    request(s)
    Capture Page Screenshot    ${OUTPUT DIR}${/}DEF-002-confirmation.png

DEF-003 Missing Claim Date Is Rejected
    Input Text    id:reference    DT-000002
    Click Button    css:#filters button:not([type])
    Wait Until Element Contains    id:count    1 request(s)
    Click Button    css:[data-edit]
    Wait Until Element Is Visible    id:edit-status
    Select From List By Label    id:edit-status    Ready for Claiming
    Execute Javascript    document.querySelector('#edit-claim').value='';
    Click Button    css:#edit-form button:not([type])
    Wait Until Element Contains    id:edit-error    Claim date is required
    Capture Page Screenshot    ${OUTPUT DIR}${/}DEF-003-confirmation.png
    Click Button    id:cancel-edit
    Element Should Contain    id:request-list    Processing

*** Keywords ***
Staff Login
    Open Browser    http://127.0.0.1:5174/    chrome
    Set Window Size    1440    950
    Wait Until Element Is Visible    id:username
    Input Text    id:username    staff_demo
    Input Password    id:password    ${STAFF_PASSWORD}
    Click Button    css:#login-form button
    Wait Until Element Is Visible    id:request-form
    Wait Until Element Contains    id:count    request(s)
