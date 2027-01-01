# Contributing

Thanks for helping. A clear bug report, a documentation fix or a failing test is as welcome as a feature.

## Find a first task

Browse the [good first issues](https://github.com/whoisclebs/typescript-library-template/contribute) or the ones marked [help wanted](https://github.com/whoisclebs/typescript-library-template/issues?q=is%3Aopen+is%3Aissue+label%3A%22help+wanted%22). Check the comments and linked pull requests, then leave a short note with your approach so nobody does the same work twice. If you need to step away, say so and the issue goes back to the list.

For a new feature or a change in behavior, [open an issue](https://github.com/whoisclebs/typescript-library-template/issues/new/choose) before writing the code. Small fixes can go straight to a pull request.

## Make the change

1. Fork the repository and create a branch from `main`.
2. Set up the project with the [development guide](docs/development.md).
3. Keep the pull request to one behavior, with a test that fails without the change.
4. Run the checks from the development guide. CI runs the same commands.

## Open the pull request

Pull requests are squashed, so **the title becomes the commit message** and decides the next version. Write it as a [Conventional Commit](https://www.conventionalcommits.org/). The commits inside your branch can have any message.

| Title | Release |
| --- | --- |
| `fix: keep the order of repeated options` | Patch |
| `feat(parser): accept comments` | Minor |
| `feat!: drop the old configuration format` | Major (minor before 1.0) |
| `docs: explain the retry policy` | None |

Other types without a release: `build`, `chore`, `ci`, `refactor`, `style` and `test`. Use `perf` for a faster version of the same behavior and `revert` to undo a change.

Say what changed, why, and how you checked it. You do not need to edit the version or the changelog: [releases](docs/development.md#releases) take care of both.

## Be kind, stay safe

Everyone here follows the [code of conduct](CODE_OF_CONDUCT.md). Report vulnerabilities in private, as described in the [security policy](SECURITY.md). [GOVERNANCE.md](GOVERNANCE.md) explains how decisions are made.
