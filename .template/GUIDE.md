# How this template works

The code is a small, working example. The rest is what a public project needs so that other people can join it.

## Set up your project

1. [Create a repository from the template](https://github.com/new?template_owner=whoisclebs&template_name=typescript-library-template) and clone it.
2. Run `sh scripts/setup.sh` (Git Bash on Windows). It takes the owner and the name from `origin`, renames the example project, replaces the README and deletes this folder.
3. Commit, push and run `sh scripts/github-settings.sh` with the [GitHub CLI](https://cli.github.com/). GitHub does not copy settings from a template, so this script applies them.

After step 3, `main` only changes through pull requests.

## What is in it

| For | Files |
| --- | --- |
| New contributors | [CONTRIBUTING](../CONTRIBUTING.md), [development guide](../docs/development.md), [support](../SUPPORT.md), [code of conduct](../CODE_OF_CONDUCT.md), forms for issues, Discussions and pull requests |
| Coding agents | [AGENTS.md](../AGENTS.md) with the rules and commands of the project |
| Maintainers | [Governance](../GOVERNANCE.md), [roadmap](../ROADMAP.md), [security policy](../SECURITY.md), [ruleset for main](../.github/rulesets/main.json) |

## What runs on GitHub

| Workflow | When | What it does |
| --- | --- | --- |
| [CI](../.github/workflows/ci.yml) | Pull request and `main` | Format, lint, build and tests. One `CI` check sums up the jobs, so the ruleset survives changes in the matrix. |
| [Pull request](../.github/workflows/pull-request.yml) | Pull request | Checks the title, local links in Markdown and the syntax of the workflows. |
| [Community](../.github/workflows/community.yml) | Pull request and Mondays | Labels by changed files, welcomes first contributions and lists inactive work in a report. It never closes an issue. |
| [Release](../.github/workflows/release.yml) | `main` | [Release Please](https://github.com/googleapis/release-please) keeps a release pull request with the version and the changelog. Merging it publishes. It starts after step 3. |
| [Dependabot](../.github/dependabot.yml) | Weekly | Groups minor and patch updates in one pull request per ecosystem. |

Actions are pinned by commit. Tokens are read-only, except in the jobs that need to write.

## Choices you may want to change

- **MIT license.** Replace [LICENSE](../LICENSE) before the first outside contribution.
- **No required review.** A single maintainer cannot approve their own pull request. Raise `required_approving_review_count` in the ruleset when there are two of you.
- **Squash merges.** Contributors only need to get the pull request title right.
