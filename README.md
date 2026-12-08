# DocuTrack

College Document Request Management System — IT-TESTQUA31 Final Project

## Scenario
Scenario 6: College office (document requests). Proposed target: University of Cebu Registrar’s Office. This is a standalone academic prototype using fictional records only.

## Team

| Full name | GitHub username | Role |
| --- | --- | --- |
| Carondoy, Liza N. | liza-carondoy | Test Lead; Developer; Manual and Non-Functional Tester; Automation Tester |

## Milestone 1
Proposal: [FP-M1-Carondoy.pdf](docs/FP-M1-Carondoy.pdf). Solo project under the November 30 update.

## Planned stack
React (Vite), Node.js, Express, SQLite, Vitest, Robot Framework/SeleniumLibrary, Postman and Lighthouse.

## How to run
M2 home page skeleton (Node.js 18+):

```sh
cd app
npm install
npm run dev
```
Open http://127.0.0.1:5173/. If npm registry access is unavailable, run `npm run preview` from app/ instead (dependency-free Node preview of the same home content). Stop with Ctrl+C. M2 preview only; backend, database and tests are planned for later milestones.

## Milestone 2
[Requirements and system design](docs/FP-M2-Carondoy.pdf). Editable design sources: `docs/m2-source/`. Evidence: `evidence/m2/home-preview.png` (browser rendering of HTTP response from preview server).

## Privacy
Use fictional data only. Do not commit passwords, API keys, database connection strings or personal records.
