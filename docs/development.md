# Development guide

## Set up

You need [Node.js 24](https://nodejs.org/) or later.

```sh
npm ci
```

## Checks

| Command | What it does |
| --- | --- |
| `npm run check` | Everything CI runs |
| `npm run format` | Format and apply the safe fixes of Biome |
| `npm test` | Tests only |

Before opening a pull request, run them all:

```sh
npm run check
```

## Layout

| Path | What it is |
| --- | --- |
| `src/index.ts` | The public API. Everything it exports is public |
| `src/*.test.ts` | Tests, which stay out of the package |
| `tsconfig.build.json` | What goes into `dist/` |

## Releases

Maintainers do not edit versions by hand. After each merge, [Release Please](https://github.com/googleapis/release-please) updates a release pull request with the next version and the [changelog](../CHANGELOG.md), from the titles of the merged pull requests. Merging that pull request creates the tag and the GitHub release.

GitHub does not start CI by itself on a pull request opened by a workflow. When the release pull request asks for it, review the changes and choose **Approve workflows to run**.

The release goes to npm through [trusted publishing](https://docs.npmjs.com/trusted-publishers), without a token. npm asks for the package to exist first, so for the first version:

1. Run `npm publish --access public` on your machine.
2. In the settings of the package, add this repository and `release.yml` as a trusted publisher.
3. Create the repository variable `PUBLISH` with the value `true`.
