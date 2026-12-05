# acceptance-gate audit

A static audit of a JavaScript or TypeScript repository, written as a Markdown report.

It runs [census](https://github.com/climaa/acceptance-gate/tree/main/apps/census) from a pinned
[acceptance-gate](https://github.com/climaa/acceptance-gate) release at **level 1**. That means
it reads the repository's files and runs nothing of it: no install, no build, no test. The
checkout is left exactly as it was, ignored files included, and this repository's own workflow
checks that on every run.

## Use

```yaml
name: audit
on:
  workflow_dispatch:
  schedule:
    - cron: "0 6 * * 1"

permissions:
  contents: read

jobs:
  audit:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v7
        with:
          fetch-depth: 0 # history, for the churn behind fallow's hotspots
      - uses: climaa/acceptance-gate-audit@v1
```

The report appears in the job summary. To keep it, upload `steps.<id>.outputs.directory`
with `actions/upload-artifact`.

| Input          | Default                   | What it does                                                            |
| -------------- | ------------------------- | ----------------------------------------------------------------------- |
| `path`         | `${{ github.workspace }}` | The checkout to audit.                                                  |
| `census-ref`   | the release this tag pins | The acceptance-gate release that runs the audit.                        |
| `summary`      | `true`                    | Write the report to the job summary.                                    |
| `out-of-scope` | `notice`                  | With no root `package.json`: `notice` passes the step, `fail` fails it. |

| Output      | What it holds                                                       |
| ----------- | ------------------------------------------------------------------- |
| `report`    | Path of `report.md`; empty when the repository is out of scope.     |
| `directory` | `discovery.json`, `measurement.json`, `verdict.md` and `report.md`. |

## A sample report

[`examples/fashion-app.md`](examples/fashion-app.md) is the report this Action wrote, unedited, for
[climaa/fashion-app](https://github.com/climaa/fashion-app), run from `@v1` exactly as above by
this repository's own workflow. It opens by saying that nobody has read the repository, names no
priority, says what discovery could not settle (no Node version pinned, no test runner, no
Storybook, no acceptance suite) and what it did not run, and lists 8 gaps in an appendix: 6 files
never imported, coverage not measured and no acceptance suite. One of the six is wrong: `server.js` is
never imported because `npm run dev` starts it (`node server`). Telling those apart is the
reading the report leaves to a person.

To pin past a moving tag, use the full commit SHA of a release instead of `@v1`.

## What the report says, and what it cannot

The report groups what static analysis finds by theme: functions over the complexity ceiling,
unused files and dependencies, duplicated blocks, import cycles, route states missing, and a
missing acceptance suite. **It has no verdict.** Nobody has read your repository, so the report
does not say whether it can be built on or name the priorities that remove the most risk. A
person writes that in a reviewed audit, which can also run the tests (level 2), the interface
(level 3) and an acceptance suite (level 4).

Level 1 does not see runtime behaviour, security, accessibility, performance or business logic.
Files loaded by path may show as unused. It describes one commit; it is not a warranty.

## Licence

MIT.
