From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] .github: Bump actions/checkout from 6.0.3 to 7.0.1
Date: Fri, 19 Jun 2026 11:22:57 +0000
Message-ID: <533268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533268
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 6.0.3 to 7.0.0.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v7.0.0</h2>
<h2>What's Changed</h2>

- block checking out fork pr for pull_request_target and workflow_run by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2454 <https://redirect.github.com/actions/checkout/pull/2454>
- Bump actions/publish-immutable-action from 0.0.3 to 0.0.4 in the minor-actions-dependencies group across 1 directory by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2458 <https://redirect.github.com/actions/checkout/pull/2458>
- Bump flatted from 3.3.1 to 3.4.2 by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2460 <https://redirect.github.com/actions/checkout/pull/2460>
- Bump js-yaml from 4.1.0 to 4.2.0 by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2461 <https://redirect.github.com/actions/checkout/pull/2461>
- Bump `@​actions/core` and `@​actions/tool-cache` and Remove uuid by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2459 <https://redirect.github.com/actions/checkout/pull/2459>
- upgrade module to esm and update dependencies by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2463 <https://redirect.github.com/actions/checkout/pull/2463>
- Bump the minor-npm-dependencies group across 1 directory with 3 updates by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2462 <https://redirect.github.com/actions/checkout/pull/2462>
- getting ready for checkout v7 release by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2464 <https://redirect.github.com/actions/checkout/pull/2464>
- update error wording by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2467 <https://redirect.github.com/actions/checkout/pull/2467>

<h2>New Contributors</h2>

- `@​aiqiaoy` <https://github.com/aiqiaoy> made their first contribution in actions/checkout#2454 <https://redirect.github.com/actions/checkout/pull/2454>

**Full Changelog**: https://github.com/actions/checkout/compare/v6.0.3...v7.0.0 <https://github.com/actions/checkout/compare/v6.0.3...v7.0.0>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
<h2>v7.0.0</h2>

- Block checking out fork PR for pull_request_target and workflow_run by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2454 <https://redirect.github.com/actions/checkout/pull/2454>
- Bump actions/publish-immutable-action from 0.0.3 to 0.0.4 in the minor-actions-dependencies group across 1 directory by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2458 <https://redirect.github.com/actions/checkout/pull/2458>
- Bump flatted from 3.3.1 to 3.4.2 by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2460 <https://redirect.github.com/actions/checkout/pull/2460>
- Bump js-yaml from 4.1.0 to 4.2.0 by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2461 <https://redirect.github.com/actions/checkout/pull/2461>
- Bump `@​actions/core` and `@​actions/tool-cache` and Remove uuid by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2459 <https://redirect.github.com/actions/checkout/pull/2459>
- upgrade module to esm and update dependencies by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2463 <https://redirect.github.com/actions/checkout/pull/2463>
- Bump the minor-npm-dependencies group across 1 directory with 3 updates by `@​dependabot` <https://github.com/dependabot>[bot] in actions/checkout#2462 <https://redirect.github.com/actions/checkout/pull/2462>

<h2>v6.0.3</h2>

- Fix checkout init for SHA-256 repositories by `@​yaananth` <https://github.com/yaananth> in actions/checkout#2439 <https://redirect.github.com/actions/checkout/pull/2439>
- fix: expand merge commit SHA regex and add SHA-256 test cases by `@​yaananth` <https://github.com/yaananth> in actions/checkout#2414 <https://redirect.github.com/actions/checkout/pull/2414>

<h2>v6.0.2</h2>

- Fix tag handling: preserve annotations and explicit fetch-tags by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2356 <https://redirect.github.com/actions/checkout/pull/2356>

<h2>v6.0.1</h2>

- Add worktree support for persist-credentials includeIf by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2327 <https://redirect.github.com/actions/checkout/pull/2327>

<h2>v6.0.0</h2>

- Persist creds to a separate file by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2286 <https://redirect.github.com/actions/checkout/pull/2286>
- Update README to include Node.js 24 support details and requirements by `@​salmanmkc` <https://github.com/salmanmkc> in actions/checkout#2248 <https://redirect.github.com/actions/checkout/pull/2248>

<h2>v5.0.1</h2>

- Port v6 cleanup to v5 by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2301 <https://redirect.github.com/actions/checkout/pull/2301>

<h2>v5.0.0</h2>

- Update actions checkout to use node 24 by `@​salmanmkc` <https://github.com/salmanmkc> in actions/checkout#2226 <https://redirect.github.com/actions/checkout/pull/2226>

<h2>v4.3.1</h2>

- Port v6 cleanup to v4 by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2305 <https://redirect.github.com/actions/checkout/pull/2305>

<h2>v4.3.0</h2>

- docs: update README.md by `@​motss` <https://github.com/motss> in actions/checkout#1971 <https://redirect.github.com/actions/checkout/pull/1971>
- Add internal repos for checking out multiple repositories by `@​mouismail` <https://github.com/mouismail> in actions/checkout#1977 <https://redirect.github.com/actions/checkout/pull/1977>
- Documentation update - add recommended permissions to Readme by `@​benwells` <https://github.com/benwells> in actions/checkout#2043 <https://redirect.github.com/actions/checkout/pull/2043>
- Adjust positioning of user email note and permissions heading by `@​joshmgross` <https://github.com/joshmgross> in actions/checkout#2044 <https://redirect.github.com/actions/checkout/pull/2044>
- Update README.md by `@​nebuk89` <https://github.com/nebuk89> in actions/checkout#2194 <https://redirect.github.com/actions/checkout/pull/2194>
- Update CODEOWNERS for actions by `@​TingluoHuang` <https://github.com/TingluoHuang> in actions/checkout#2224 <https://redirect.github.com/actions/checkout/pull/2224>
- Update package dependencies by `@​salmanmkc` <https://github.com/salmanmkc> in actions/checkout#2236 <https://redirect.github.com/actions/checkout/pull/2236>

<h2>v4.2.2</h2>

- `url-helper.ts` now leverages well-known environment variables by `@​jww3` <https://github.com/jww3> in actions/checkout#1941 <https://redirect.github.com/actions/checkout/pull/1941>
- Expand unit test coverage for `isGhes` by `@​jww3` <https://github.com/jww3> in actions/checkout#1946 <https://redirect.github.com/actions/checkout/pull/1946>

<h2>v4.2.1</h2>

- Check out other refs/* by commit if provided, fall back to ref by `@​orhantoy` <https://github.com/orhantoy> in actions/checkout#1924 <https://redirect.github.com/actions/checkout/pull/1924>

</blockquote>
... (truncated)

Commits

- `9c091bb` <https://github.com/actions/checkout/commit/9c091bb21b7c1c1d1991bb908d89e4e9dddfe3e0> update error wording (#2467 <https://redirect.github.com/actions/checkout/issues/2467>)
- `1044a6d` <https://github.com/actions/checkout/commit/1044a6dea927916f2c38ba5aeffbc0a847b1221a> getting ready for checkout v7 release (#2464 <https://redirect.github.com/actions/checkout/issues/2464>)
- `f028218` <https://github.com/actions/checkout/commit/f0282184c7ce73ab54c7e4ab5a617122602e575f> Bump the minor-npm-dependencies group across 1 directory with 3 updates (#2462 <https://redirect.github.com/actions/checkout/issues/2462>)
- `d914b26` <https://github.com/actions/checkout/commit/d914b262ffc244530a203ab40decab34c3abf34d> upgrade module to esm and update dependencies (#2463 <https://redirect.github.com/actions/checkout/issues/2463>)
- `537c7ef` <https://github.com/actions/checkout/commit/537c7ef99cef6e5ddb5e7ff5d16d14510503801d> Bump `@​actions/core` and `@​actions/tool-cache` and Remove uuid (#2459 <https://redirect.github.com/actions/checkout/issues/2459>)
- `130a169` <https://github.com/actions/checkout/commit/130a169078a413d3a5246a393625e8e742f387f6> Bump js-yaml from 4.1.0 to 4.2.0 (#2461 <https://redirect.github.com/actions/checkout/issues/2461>)
- `7d09575` <https://github.com/actions/checkout/commit/7d09575332117a40b46e5e020664df234cd416f3> Bump flatted from 3.3.1 to 3.4.2 (#2460 <https://redirect.github.com/actions/checkout/issues/2460>)
- `0f9f3aa` <https://github.com/actions/checkout/commit/0f9f3aa320cb53abeb534aeb54048075d9697a0e> Bump actions/publish-immutable-action (#2458 <https://redirect.github.com/actions/checkout/issues/2458>)
- `f9e715a` <https://github.com/actions/checkout/commit/f9e715a95fcd1f9253f77dd28f11e88d2d6460c7> block checking out fork pr for pull_request_target and workflow_run (#2454 <https://redirect.github.com/actions/checkout/issues/2454>)
- See full diff in compare view <https://github.com/actions/checkout/compare/df4cb1c069e1874edd31b4311f1884172cec0e10...9c091bb21b7c1c1d1991bb908d89e4e9dddfe3e0>

> **Note**
> Automatic rebases have been disabled on this pull request as it has been open for over 30 days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533268
base-commit: c677f58e72d712ce522e344d577efe57100d809a
