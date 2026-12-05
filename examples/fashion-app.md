<!-- The report the `published` job wrote with climaa/acceptance-gate-audit@v1 (v1.0.0) on
     climaa/fashion-app, run 47570057019, 5 Dec 2026. Unedited. -->


**This is an automated level 1 measurement: no person has read this repository.** It lists what
static analysis finds — functions over the complexity ceiling, unused files and dependencies,
duplicated blocks, import cycles, missing route states and a missing acceptance suite — grouped by
theme. A verdict (can this be built on, and at what cost?) and the priorities that remove the most
risk are written by a person in a reviewed audit, which can also run the tests (level 2), the
interface (level 3) and an acceptance suite (level 4).

## Priorities

The verdict names no priority.

## Scope

- Repository: `climaa/fashion-app`
- Level: 1 (static: nothing of the repository was run)
- Commit: `e6764a1057afc455dea837ab8a1e9a5adaba5e55`
- Measured at: 2026-12-05T21:15:18.088Z
- Tools: fallow 3.36.0, node 22.23.4
- What discovery could not settle:
  - node: No .nvmrc, .node-version or engines.node
  - tests: . has no vitest, jest or mocha in its dependencies
  - storybook: No workspace has a storybook dependency beside a tracked .storybook/
  - acceptance: No .feature file, Playwright spec under its testDir or Cypress e2e spec
- Not run:
  - Level 2 would add the test suites and their coverage
  - Level 3 would add Visual: the Storybook build, its stories, tiles and baselines
  - Level 4 would add Acceptance: the acceptance suite, run

## What this does not detect

- Level 1 runs nothing of the repository: no install, no test, no build, no page is opened.
- It does not detect runtime behaviour, security issues, accessibility, performance or business logic.
- Files loaded by path (content, fixtures) may show as unused; generated scaffolding is counted as written code.
- It is a measurement at one commit, not a warranty.

## Appendix

### Tests (1)

- fashion-app: measure coverage — in `.`, id `unmeasured-workspace:.`

### Dead code (6)

- fashion-app: server.js is never imported — in `.`, id `dead-file:.:server.js`
- fashion-app: src/App.scss is never imported — in `.`, id `dead-file:.:src/App.scss`
- fashion-app: src/shared/api/discoverMovies.ts is never imported — in `.`, id `dead-file:.:src/shared/api/discoverMovies.ts`
- fashion-app: src/shared/components/DataMobileListProvider.tsx is never imported — in `.`, id `dead-file:.:src/shared/components/DataMobileListProvider.tsx`
- fashion-app: src/shared/components/FreeModeCarousel.tsx is never imported — in `.`, id `dead-file:.:src/shared/components/FreeModeCarousel.tsx`
- fashion-app: src/shared/utils/variables.ts is never imported — in `.`, id `dead-file:.:src/shared/utils/variables.ts`

### Acceptance (1)

- fashion-app: no acceptance suite — in `.`, id `acceptance-missing:.`
