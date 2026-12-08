# DocuTrack | M3 test plan
Carondoy, Liza N. | BSIT 3G | Solo

## Fixes from feedback
Feedback not yet released (assumed; verify before submission).

## 1. Test items and scope
In scope: REQ-F01–F09 and REQ-NF01–NF02, including authentication, role permissions, CRUD, search, validation, date computation, workflow, reporting, API and seed integrity. Out of scope: real registrar integration, payments, production deployment and actual student records. M2 design is baseline; prototype rules are not university policy.

## 2. Test levels
Unit: Vitest, at least five tests for purpose length, date computation and workflow rules, runnable with one command. Integration/API: Express and SQLite with Postman, five requests including negative cases. System: manual end-to-end and Robot Framework UI. Acceptance: execute UC-01 to UC-03 against M2 conditions using fictional student/staff roles; solo tester performs simulated acceptance, not actual registrar approval.

## 3. Test types
Functional: positive, negative, boundary and role checks; manual and Robot Framework/SeleniumLibrary. Automate TC-F01–F10 and TC-F13 (11 UI cases), including a data-driven purpose-length template with six rows and smoke tags on TC-F01, F03 and F13. TC-F04 UI checks missing fields; unsupported type is also covered by API05. API: Postman environment baseUrl, local session/credentials not committed. Non-functional: Chrome Lighthouse desktop, timed list loads, five heuristics and session security. Regression: rerun failed cases and smoke suite after fixes.

## 4. Test environment
Windows lab PC or equivalent; actual Windows edition, Chrome version, Node/npm, SQLite, Vitest, Python, Robot Framework, SeleniumLibrary, Postman and Lighthouse versions recorded at execution. Known M2 Vite version: 6.4.6. Planned Node 18+ subject to dependency compatibility. Local UI 127.0.0.1:5173; API base URL configured at M4. Use fresh/reset fictional SQLite fixtures, ≥10 seed records and separate 50-record performance fixture. D = server creation date; E = computed estimate. Generate local test accounts and credentials outside Git.

## 5. Entry and exit criteria
Entry: all 11 requirements reviewed; all 25 cases and RTM ready; app starts, test database resets, both roles and endpoints available; tools installed. Exit: all 25 planned cases executed; ≥90% pass (at least 23 of 25), zero open Critical defects, all high-risk authentication/authorization cases pass, all five unit tests and smoke cases pass, five API cases executed, Lighthouse thresholds met and all three timed runs <3 s. At least five genuine defects logged if found and at least three fixed/retested/closed per course requirement; never fabricate defects. If criteria unmet, report gaps and residual risk.

## 6. Roles and responsibilities
Carondoy, Liza N. (liza-carondoy), sole member: Test Lead owns plan, RTM, schedule and reporting; Developer owns app, API, database, unit tests and fixes; Manual/Non-functional Tester owns cases, evidence, Lighthouse and defects; Automation Tester owns Robot, Postman and regression. All commits under own account.

## 7. Schedule
M4: implement baseline, reset seed fixtures, run ≥5 unit tests, perform first manual run and log actual defects. M5: execute ≥8 automated UI tests, five Postman requests, Lighthouse, heuristics and other non-functional checks; save reports. M6: fix/retest defects, regression, update RTM, calculate actual pass rate and assemble final report. M4–M6 due December 8, 2026, 11:59 PM; M7 written defense December 14.

## 8. Risks
R1: limited solo time — prioritize must-have features and smoke tests; preserve evidence as work proceeds. R2: environment/install failures — pin dependencies, document versions and use local SQLite; verify setup early. R3: inconsistent seed state — reset fixture before each case and isolate 50-record performance dataset. R4: privacy/secret exposure — fictional records only, local secrets ignored, inspect staged files. R5: missed requirements — review bidirectional RTM before tagging; log changes and rerun affected cases.