From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 7.0.9 to 7.0.11
Date: Mon, 08 Dec 2025 11:04:12 +0000
Message-ID: <468944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468944
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 7.0.9 to 7.0.11.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v7.0.11</h2>
<h2>What's Changed</h2>

- fix: restrict remote prune to self-hosted runners by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#4250 <https://redirect.github.com/peter-evans/create-pull-request/pull/4250>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v7.0.10...v7.0.11 <https://github.com/peter-evans/create-pull-request/compare/v7.0.10...v7.0.11>
<h2>Create Pull Request v7.0.10</h2>
⚙️ Fixes an issue where updating a pull request failed when targeting a forked repository with the same owner as its parent.
<h2>What's Changed</h2>

- build(deps): bump the github-actions group with 2 updates by `@​dependabot` <https://github.com/dependabot>[bot] in peter-evans/create-pull-request#4235 <https://redirect.github.com/peter-evans/create-pull-request/pull/4235>
- build(deps-dev): bump prettier from 3.6.2 to 3.7.3 in the npm group by `@​dependabot` <https://github.com/dependabot>[bot] in peter-evans/create-pull-request#4240 <https://redirect.github.com/peter-evans/create-pull-request/pull/4240>
- fix: provider list pulls fallback for multi fork same owner by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#4245 <https://redirect.github.com/peter-evans/create-pull-request/pull/4245>

<h2>New Contributors</h2>

- `@​obnyis` <https://github.com/obnyis> made their first contribution in peter-evans/create-pull-request#4064 <https://redirect.github.com/peter-evans/create-pull-request/pull/4064>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v7.0.9...v7.0.10 <https://github.com/peter-evans/create-pull-request/compare/v7.0.9...v7.0.10>
</blockquote>

Commits

- `22a9089` <https://github.com/peter-evans/create-pull-request/commit/22a9089034f40e5a961c8808d113e2c98fb63676> fix: restrict remote prune to self-hosted runners (#4250 <https://redirect.github.com/peter-evans/create-pull-request/issues/4250>)
- `d4f3be6` <https://github.com/peter-evans/create-pull-request/commit/d4f3be6ce6f4083b7ac7490ab98b48a62db1ee41> fix: provider list pulls fallback for multi fork same owner (#4245 <https://redirect.github.com/peter-evans/create-pull-request/issues/4245>)
- `bc8a47f` <https://github.com/peter-evans/create-pull-request/commit/bc8a47f5657f110049f4afd030c95529a9c62b76> build(deps-dev): bump prettier from 3.6.2 to 3.7.3 in the npm group (#4240 <https://redirect.github.com/peter-evans/create-pull-request/issues/4240>)
- `a67ef28` <https://github.com/peter-evans/create-pull-request/commit/a67ef28ca5df73d51a15007068e5931257943b0d> build(deps): bump the github-actions group with 2 updates (#4235 <https://redirect.github.com/peter-evans/create-pull-request/issues/4235>)
- See full diff in compare view <https://github.com/peter-evans/create-pull-request/compare/84ae59a2cdc2258d6fa0732dd66352dddae2a412...22a9089034f40e5a961c8808d113e2c98fb63676>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=7.0.9&new-version=7.0.11)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/468944
base-commit: a34a6088fa465b720029037cc689ac6bc8b33119
