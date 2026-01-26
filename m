From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/checkout from 6.0.1 to 6.0.2
Date: Mon, 26 Jan 2026 12:24:56 +0000
Message-ID: <483977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483977
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 6.0.1 to 6.0.2.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v6.0.2</h2>
<h2>What's Changed</h2>

- Add orchestration_id to git user-agent when ACTIONS_ORCHESTRATION_ID is set by `@​TingluoHuang` <https://github.com/TingluoHuang> in actions/checkout#2355 <https://redirect.github.com/actions/checkout/pull/2355>
- Fix tag handling: preserve annotations and explicit fetch-tags by `@​ericsciple` <https://github.com/ericsciple> in actions/checkout#2356 <https://redirect.github.com/actions/checkout/pull/2356>

**Full Changelog**: https://github.com/actions/checkout/compare/v6.0.1...v6.0.2 <https://github.com/actions/checkout/compare/v6.0.1...v6.0.2>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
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

<h2>v4.2.0</h2>

- Add Ref and Commit outputs by `@​lucacome` <https://github.com/lucacome> in actions/checkout#1180 <https://redirect.github.com/actions/checkout/pull/1180>
- Dependency updates by `@​dependabot` <https://github.com/dependabot>- actions/checkout#1777 <https://redirect.github.com/actions/checkout/pull/1777>, actions/checkout#1872 <https://redirect.github.com/actions/checkout/pull/1872>

<h2>v4.1.7</h2>

- Bump the minor-npm-dependencies group across 1 directory with 4 updates by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1739 <https://redirect.github.com/actions/checkout/pull/1739>
- Bump actions/checkout from 3 to 4 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1697 <https://redirect.github.com/actions/checkout/pull/1697>
- Check out other refs/* by commit by `@​orhantoy` <https://github.com/orhantoy> in actions/checkout#1774 <https://redirect.github.com/actions/checkout/pull/1774>
- Pin actions/checkout's own workflows to a known, good, stable version. by `@​jww3` <https://github.com/jww3> in actions/checkout#1776 <https://redirect.github.com/actions/checkout/pull/1776>

<h2>v4.1.6</h2>

- Check platform to set archive extension appropriately by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1732 <https://redirect.github.com/actions/checkout/pull/1732>

</blockquote>
... (truncated)

Commits

- `de0fac2` <https://github.com/actions/checkout/commit/de0fac2e4500dabe0009e67214ff5f5447ce83dd> Fix tag handling: preserve annotations and explicit fetch-tags (#2356 <https://redirect.github.com/actions/checkout/issues/2356>)
- `064fe7f` <https://github.com/actions/checkout/commit/064fe7f3312418007dea2b49a19844a9ee378f49> Add orchestration_id to git user-agent when ACTIONS_ORCHESTRATION_ID is set (...
- See full diff in compare view <https://github.com/actions/checkout/compare/8e8c483db84b4bee98b60c0593521ed34d9990e8...de0fac2e4500dabe0009e67214ff5f5447ce83dd>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/checkout&package-manager=github_actions&previous-version=6.0.1&new-version=6.0.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483977
base-commit: c96205e88976b5b0ef10c987233d77a7eea29d8c
