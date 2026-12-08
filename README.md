# DocuTrack
College Document Request Management System — IT-TESTQUA31 Final Project

## Scenario
Scenario 6: College office (document requests). Proposed target: University of Cebu Registrar's Office. Standalone academic prototype, fictional data only.

## Team
| Full name | GitHub username | Role |
| --- | --- | --- |
| Carondoy, Liza N. | liza-carondoy | Test Lead; Developer; Manual and Non-Functional Tester; Automation Tester |

## Milestones
- [M1 proposal](docs/FP-M1-Carondoy.pdf)
- [M2 requirements and design](docs/FP-M2-Carondoy.pdf)
- [M3 test plan and RTM](docs/FP-M3-Carondoy.pdf)
- M4: version 1 system, unit testing and manual evidence. [Manual guide](docs/m4-manual-guide.md).

## Implementation and stack adjustment
M1/M2 proposed React/Vite, Express and Vitest. Because npm registry was unreachable in the build environment, M4 uses plain JavaScript/HTML/CSS, Node.js built-in HTTP and test runner, and SQLite via `node:sqlite`. No external packages required. M2 remains preserved in tag m2. This is a proposed implementation change for instructor review; the functional requirements remain unchanged. Robot Framework, Postman and Lighthouse remain planned.

## How to run (Windows lab PC)
Requires Node.js 22.13+ (or newer supported version). In VS Code open the repository, then right-click app and choose Open in Integrated Terminal.

```sh
node -v
npm run setup
npm run dev
```

Setup seeds 12 fictional records on a fresh database and prints locally generated passwords for `student_demo`, `student_other`, `staff_demo`. Keep passwords private; do not screenshot setup output. Open http://127.0.0.1:5173/. Student and staff roles have separate permissions. Stop with Ctrl+C. `npm run setup` can show the same local credentials again. Reset only with server stopped: `npm run reset` (deletes local fictional requests and reseeds).

## Unit tests
From app: `npm test` (six tests). No install needed. Evidence from build environment is in `evidence/m4/unit-run-container.txt`; capture a local passing screenshot for submission.

## API
Same origin: POST /api/login, POST /api/logout; authenticated GET/POST /api/requests; GET/PUT/DELETE /api/requests/:id (role restrictions); GET /api/report?date=YYYY-MM-DD (staff). JSON fields: document_type_id, purpose, student_id (staff only), status and claim_date (staff updates). Cookie session, local-only server. Prototype not intended for production.

## Privacy
Never commit `.env.local`, SQLite files, passwords, cookies or API keys. Existing .gitignore excludes .env.* and *.sqlite. No real student records. Do not capture setup credentials in evidence.

## Milestone 5 — Automated and non-functional tests
See [M5 execution guide](docs/m5-execution-guide.md) for complete sequence and evidence filenames. From repository root, install Python dependencies with `py -m pip install -r tests/robot/requirements.txt`. Start isolated fixture with `node tests/prepare-m5.mjs` (port 5174, 50 fake records; does not alter M4). In a second terminal run `py -m robot --outputdir evidence/m5/nf-run tests/robot/nonfunctional.robot` FIRST, then `py -m robot --outputdir evidence/m5 tests/robot/docutrack.robot`. Use Chrome Lighthouse and Postman desktop as described in guide. Import public collection and placeholder environment from `tests/postman/`. Generated secrets.robot and DocuTrack.local.json must never be committed. `node tests/check-m5-evidence.mjs` checks text evidence for current fixture passwords; inspect screenshots and tokens manually. On Windows PowerShell, use `npm.cmd` in place of `npm` for M4 commands if scripts are blocked. M5 execution evidence is retained under evidence/m5/.

## Milestone 6 — final regression
Stop the old isolated server, then run `node tests/prepare-m5.mjs` from repository root to create a fresh isolated fixture with the corrected code on port 5174. This regenerates private credentials; update Postman local studentPassword. Run `npm.cmd --prefix app test` on Windows; run `py -m robot --outputdir evidence/final/confirmation tests/robot/confirmation.robot` for defect confirmation and `py -m robot --outputdir evidence/final tests/robot/docutrack.robot` for full UI regression. Run the full Postman collection locally with one iteration and save sanitized results in evidence/final/. Inspect evidence for credentials before committing. Existing local databases are not migrated automatically; use a fresh fictional fixture for verification.
