From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump actions/checkout from 6.0.3 to 7.0.1 in /.github/actions/checkout
Date: Fri, 02 Oct 2026 11:25:36 +0000
Message-ID: <569410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569410
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 6.0.3 to 7.0.1.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v7.0.1</h2>
<h2>What's Changed</h2>

- skip running unsafe pr check if input is default by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2518 <https://redirect.github.com/actions/checkout/pull/2518>
- trim only ascii whitespace for branch by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2521 <https://redirect.github.com/actions/checkout/pull/2521>
- escape values passed to --unset by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2530 <https://redirect.github.com/actions/checkout/pull/2530>
- Various dependency updates

**Full Changelog**: https://github.com/actions/checkout/compare/v7...v7.0.1 <https://github.com/actions/checkout/compare/v7...v7.0.1>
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
<h2>v6.1.0</h2>
<h2>What's Changed</h2>

- **[BREAKING]** backport `allow-unsafe-pr-checkout` to v6 by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2500 <https://redirect.github.com/actions/checkout/pull/2500>
- backport fixes to releases-v6 by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2527 <https://redirect.github.com/actions/checkout/pull/2527>

https://github.blog/changelog/2026-06-18-safer-pull_request_target-defaults-for-github-actions-checkout/ <https://github.blog/changelog/2026-06-18-safer-pull_request_target-defaults-for-github-actions-checkout/> for more details about this breaking change
**Full Changelog**: https://github.com/actions/checkout/compare/v6.0.3...v6.1.0 <https://github.com/actions/checkout/compare/v6.0.3...v6.1.0>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
<h2>v7.0.1</h2>

- Skip running unsafe pr check if input is default by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2518 <https://redirect.github.com/actions/checkout/pull/2518>
- Trim only ascii whitespace for branch by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2521 <https://redirect.github.com/actions/checkout/pull/2521>
- Escape values passed to --unset by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2530 <https://redirect.github.com/actions/checkout/pull/2530>
- Various dependency updates

<h2>v7.0.0</h2>

- Block checking out fork PR for pull_request_target and workflow_run by `@​aiqiaoy` <https://github.com/aiqiaoy> in actions/checkout#2454 <https://redirect.github.com/actions/checkout/pull/2454>
- Various dependency updates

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

- `3d3c42e` <https://github.com/actions/checkout/commit/3d3c42e5aac5ba805825da76410c181273ba90b1> prep v7.0.1 release (#2531 <https://redirect.github.com/actions/checkout/issues/2531>)
- `2880268` <https://github.com/actions/checkout/commit/28802689a136bfcdb721715abd713740beecbe07> escape values passed to --unset (#2530 <https://redirect.github.com/actions/checkout/issues/2530>)
- `12cd223` <https://github.com/actions/checkout/commit/12cd2235efa0937479335606d7c3ac9f6c0973b1> trim only ascii whitespace for branch (#2521 <https://redirect.github.com/actions/checkout/issues/2521>)
- `62661c4` <https://github.com/actions/checkout/commit/62661c4e71a304b2823ed026347b8d34c3eac541> skip running unsafe pr check if input is default (#2518 <https://redirect.github.com/actions/checkout/issues/2518>)
- `e8d4307` <https://github.com/actions/checkout/commit/e8d4307400f9427dba7cb98e488d6ab85f1cec5f> Bump the minor-actions-dependencies group with 2 updates (#2499 <https://redirect.github.com/actions/checkout/issues/2499>)
- `631c942` <https://github.com/actions/checkout/commit/631c942040754b6e095e929c1677c07e10ed4f87> eslint 9 (#2474 <https://redirect.github.com/actions/checkout/issues/2474>)
- `4f1f4ae` <https://github.com/actions/checkout/commit/4f1f4aec02e41874fa0262ea8ff5172d7978ad1e> Bump actions/upload-artifact from 4 to 7 (#2476 <https://redirect.github.com/actions/checkout/issues/2476>)
- `ba09753` <https://github.com/actions/checkout/commit/ba097532fb203f7e88c9c3c0b899b49469908a92> Bump actions/checkout from 6 to 7 (#2488 <https://redirect.github.com/actions/checkout/issues/2488>)
- `b9e0990` <https://github.com/actions/checkout/commit/b9e0990d219a03df7633c93f6f005a8fecbcab22> Bump docker/login-action from 3.3.0 to 4.2.0 (#2479 <https://redirect.github.com/actions/checkout/issues/2479>)
- `e8cb398` <https://github.com/actions/checkout/commit/e8cb398be4a550817e382abf69e4c12c76fce1f2> Bump docker/build-push-action from 6.5.0 to 7.2.0 (#2478 <https://redirect.github.com/actions/checkout/issues/2478>)
- Additional commits viewable in compare view <https://github.com/actions/checkout/compare/df4cb1c069e1874edd31b4311f1884172cec0e10...3d3c42e5aac5ba805825da76410c181273ba90b1>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/checkout&package-manager=github_actions&previous-version=6.0.3&new-version=7.0.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569410
base-commit: af0493cbefc620a5c7b8468ede547003290b595b
