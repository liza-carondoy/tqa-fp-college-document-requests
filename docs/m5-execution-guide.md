# DocuTrack — Milestone 5 execution guide
Carondoy, Liza N. | BSIT 3G | Solo project | IT-TESTQUA31

## Phase 0 — Feedback and setup
Check M4 feedback on UCedusphere. If not released, record "Feedback not yet released" in final M5 PDF. If released, fix and document each item before finalization. Do not overwrite the M4 tag or reset the M4 database. Extract the M5 ZIP into the existing repository (merge `tests`, `docs`, `evidence`; replace README only). No app source replacement is included. The M5 fixture is a temporary copy of the current M4 app, with 50 fictitious requests and new local credentials; port 5174 separates it from M4 port 5173. A fresh run of the fixture command recreates it. Run phase 1 before phases 2 and 3 because they add requests.

From the repository root in PowerShell (not app/):

```powershell
node -v
py --version
py -m pip install -r tests/robot/requirements.txt
py -m robot --version
node tests/prepare-m5.mjs
```

Use Node 22.13+ and Python 3.10+; Chrome installed. Selenium Manager may download a Chrome driver; installation requires internet. If `py` is unavailable but Python is installed, use `python` in place of `py`. If neither works, install Python from https://www.python.org/downloads/windows/ with launcher/PATH enabled. Keep the fixture terminal running. Open http://127.0.0.1:5174/. In a NEW terminal at the repository root, run commands for later phases. The generated `tests/robot/secrets.robot` and `tests/postman/DocuTrack.local.json` are private and ignored. For manual M5 login open the secrets.robot file privately; never screenshot it. M4 credentials do NOT work on the separate M5 fixture.

## Phase 1 — Non-functional testing (perform before UI/API automation)
### TC-NF01 and TC-NF05
Run from the repository root with 50 fresh records:

```powershell
py -m robot --outputdir evidence/m5/nf-run tests/robot/nonfunctional.robot
```

TC-NF01: staff list reload 3 times; capture navigation-to-visible-50-row timing via browser performance.now; threshold each <3000 ms. Three screenshots are saved automatically. TC-NF05: GET protected list before login and after logout, expect 401 twice. Screenshot is saved automatically; terminal and XML record actual statuses. Save terminal screenshot as `NF01-NF05-terminal.png` in evidence/m5. If either fails, save evidence, record Fail, investigate. Record OS/build, Chrome version, Node version, Robot version, SeleniumLibrary version (no passwords): `node -v`, `py -m robot --version`, `py -m pip show robotframework-seleniumlibrary selenium`; Windows Settings > System > About and Chrome > Settings > About Chrome. Save `environment.png` or environment.txt with the actual versions. Do not use setup/credential screenshots.

### TC-NF02 and TC-NF03 — Lighthouse (two pages, desktop)
Open Chrome normally (not VS Code embedded preview), visit http://127.0.0.1:5174/ and sign out. Press F12, open Lighthouse (may be under >>), select Navigation, Desktop, Performance and Accessibility only; Analyze page load. Save screenshot with both scores as `lighthouse-home.png` and use the report menu to save HTML as `lighthouse-home.html`. Record top audit findings, not just scores. Next sign in as staff_demo with the local fixture password from secrets.robot, navigate to All requests, run a second Lighthouse desktop navigation audit. Save `lighthouse-staff.png` and `lighthouse-staff.html`. Check audit actually shows authenticated staff page (not login page); if it does not, use a fresh signed-in tab and rerun. Original M2 thresholds apply to home: accessibility >=90, performance >=80. Apply same thresholds to staff as supplemental target, clearly marked. Do not invent scores. If report export contains session details, redact or exclude sensitive values.

### TC-NF04 — Five Nielsen heuristics (manual)
Use real UI observations. Rate 0=no issue, 1=cosmetic, 2=minor, 3=major, 4=critical. For each, record actual finding, rating and Pass/Fail against M3 criteria. Capture the following screenshots (no passwords):
1. Visibility of system status: student saves a new request; confirmation and Pending status visible (`heuristic-01-status.png`).
2. Match between system and real world: student document type dropdown shows understandable names (`heuristic-02-wording.png`).
3. User control and freedom: staff opens an edit or delete confirmation and cancels; record remains (`heuristic-03-control.png`).
4. Consistency and standards: staff request table at normal zoom with long purpose record; check action labels remain readable (`heuristic-04-consistency.png`). Use a long valid purpose if needed; existing DEF-001 may recur, link it rather than duplicate.
5. Error prevention: student submits valid type with purpose AA; verify error message and no new request (`heuristic-05-prevention.png`).
Do not mark all pass by default; judge observed behavior. Note report date feedback and missing schedule from M4 separately if reproduced. Record five individual ratings and reasons.

## Phase 2 — Robot Framework UI automation
Keep the same isolated fixture running (it can now have more than 50 records). From repository root:

```powershell
py -m robot --outputdir evidence/m5 tests/robot/docutrack.robot
```

Suite has 11 ID-named cases (TC-F01–F10, F13), plus one six-row boundary template test; 3 smoke-tagged cases, multiple user keywords with Arguments. This is 12 Robot test entries; six template rows are executed within the matrix entry. Tests use the actual UI selectors in M4 and check counts/date/status. Whole suite generates `evidence/m5/log.html`, `report.html`, `output.xml`. Capture final terminal result as `robot-terminal.png` and open report.html for `robot-report.png`. Save any failure evidence; do not alter results. If install/browser driver fails, report the blocker and send the error. Optional smoke-only command uses `--include smoke` and a separate output directory (`evidence/m5/smoke`); not a substitute for full suite.

## Phase 3 — Postman API collection
Install/open Postman desktop. Import `tests/postman/DocuTrack.postman_collection.json` and `tests/postman/DocuTrack.environment.json` (public placeholder, NOT the private local file). Select environment DocuTrack M5 (placeholder). Edit `studentPassword` LOCAL/current value only, using the student fixture password from secrets.robot, never a shared/initial value. baseUrl is http://127.0.0.1:5174. Cookie jar must be enabled; collection login sets dt_session and logout clears it. Do not export secrets. Select collection > Run (functional/manual runner), all 10 requests in listed order, 1 iteration; Run DocuTrack M5 API. This covers the original five API IDs plus login/logout and persistence/count verification. Each request has status and body tests. Expected sequence: 200 login, 200 scoped GET, 201 create, 200 persistence, 400 invalid purpose, 200 unchanged count, 400 unsupported type, 200 unchanged count, 200 logout, 401 unauthenticated. Save runner summary and detailed results screenshots as `postman-summary.png` and `postman-details.png`; if details include secrets/cookies, crop them out. Save sanitized run export only if it contains no credentials, headers/tokens, or session cookies. The collection and empty-password environment provided are already safe exports; never replace placeholder export with populated environment.

## Phase 4 — Finish M4 carryover TC-F14 (do not omit)
M4 recorded TC-F14 Blocked because final Claimed transition and owner view of exact-date record not evidenced. On original M4 server port 5173, log in as staff using original demo credentials. Search DT-000001 (last observed Processing, claim date 2026-12-10). Set Ready for Claiming and save (keep claim date), then edit to Claimed and save. Capture final staff record as `TC-F14-claimed.png`. Sign out, sign in as student_demo, search DT-000001; capture exact date and Claimed status as `TC-F14-owner-view.png`. If the record differs, document actual state and do not force invalid transitions. This is supplemental verification, not a rewrite of the submitted M4 tag.

## Phase 5 — Evidence and final documentation (only after testing)
Collect all actual results and scores, including failures. Save screenshots in evidence/m5. New defects should have GitHub Issues with `defect` label, steps, expected/actual, severity, priority, m5 (once tagged), screenshot; link existing M4 issues for duplicates. M4 issue #3 was a proposed business-rule improvement, not an explicit M2 requirement; do not treat as confirmed violation without agreement. Do not claim fixes unless implemented and retested. M5 instructions do not require closing all M4 issues yet; M6/overview requires at least five logged total, three fixed/retested/closed.

Update the existing M4 docs/test-cases.xlsx and docs/rtm.xlsx (preserve original IDs and M4 evidence; include actual Robot/Postman/NF results and any changed status). Compile one PDF named FP-M5-Carondoy.pdf (solo surname convention, confirm instructor naming) with fixes-from-feedback table, Robot suite summary and screenshot, Postman results, both Lighthouse reports/scores/top issues, five heuristic ratings and evidence, NF01 and NF05 results, defects and RTM. No scores or pass counts until execution. README updated by this package.

Before staging:
```powershell
node tests/check-m5-evidence.mjs
git check-ignore tests/robot/secrets.robot tests/postman/DocuTrack.local.json app/.env.local app/docutrack.sqlite
```
Manually inspect screenshots and logs for any passwords/session tokens. Do not commit private files or raw secret-containing reports. Then `git add .`, `git diff --cached --name-only`, verify staged files, commit, push main, `git tag m5`, `git push origin m5`, `git ls-remote --tags origin`, `git log -1 --format=%H`. Do not tag before final PDF and spreadsheets. Submit PDF plus solo name, repo URL, tag, commit link and new issue links to UCedusphere.
