From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] build(deps): bump korthout/backport-action from 4.1.0 to 4.2.0
Date: Mon, 09 Mar 2026 11:55:11 +0000
Message-ID: <498200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498200
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 4.1.0 to 4.2.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v4.2.0</h2>
<h2>What's Changed</h2>
The new `add_author_as_reviewer` <https://github.com/korthout/backport-action#add_author_as_reviewer> input allows backport-action to request a review from the author of the original pull request on the backport pull request. Thanks for the great contribution `@​lenaschoenburg` <https://github.com/lenaschoenburg>!

- feat: option to add original author as reviewer by `@​lenaschoenburg` <https://github.com/lenaschoenburg> in korthout/backport-action#564 <https://redirect.github.com/korthout/backport-action/pull/564>

<h2>Updated dependencies</h2>

- Update dependency dedent to v1.7.2 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#566 <https://redirect.github.com/korthout/backport-action/pull/566>
- Update actions/setup-node action to v6.3.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#565 <https://redirect.github.com/korthout/backport-action/pull/565>
- build(deps): bump minimatch by `@​dependabot` <https://github.com/dependabot>[bot] in korthout/backport-action#563 <https://redirect.github.com/korthout/backport-action/pull/563>
- Lock file maintenance by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#562 <https://redirect.github.com/korthout/backport-action/pull/562>
- Update korthout/backport-action action to v4.1.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#561 <https://redirect.github.com/korthout/backport-action/pull/561>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v4.1.0...v4.2.0 <https://github.com/korthout/backport-action/compare/v4.1.0...v4.2.0>
</blockquote>

Commits

- `4aaf0e0` <https://github.com/korthout/backport-action/commit/4aaf0e03a94ff0a619c9a511b61aeb42adea5b02> dist: release 4.2.0
- `0fcf873` <https://github.com/korthout/backport-action/commit/0fcf873d75681db98638038b06fde5b5764f376a> dist: build new artifacts
- `b732dc7` <https://github.com/korthout/backport-action/commit/b732dc75da31b90d48e92c2d00d886337054d147> Merge pull request #561 <https://redirect.github.com/korthout/backport-action/issues/561> from korthout/renovate/korthout-backport-action-4.x
- `2d1ed00` <https://github.com/korthout/backport-action/commit/2d1ed006fcbf9e3b89db03fa7209cc6cf97487a8> Merge pull request #562 <https://redirect.github.com/korthout/backport-action/issues/562> from korthout/renovate/lock-file-maintenance
- `ee5209e` <https://github.com/korthout/backport-action/commit/ee5209e68704433dd43f7b8c605a331c8677e607> Merge pull request #563 <https://redirect.github.com/korthout/backport-action/issues/563> from korthout/dependabot/npm_and_yarn/multi-770cfcd984
- `1c7ff2b` <https://github.com/korthout/backport-action/commit/1c7ff2beecc24b3529fa23c7e867438f25f030b6> Merge pull request #565 <https://redirect.github.com/korthout/backport-action/issues/565> from korthout/renovate/actions-setup-node-6.x
- `888fb24` <https://github.com/korthout/backport-action/commit/888fb241e7da848d6a72700bb1268d1d3b9f44c7> Lock file maintenance
- `f484d43` <https://github.com/korthout/backport-action/commit/f484d43202cf8198a4fc0ae951beccb4bb63718f> dist: build new artifacts
- `708d5a5` <https://github.com/korthout/backport-action/commit/708d5a5be47d95855f8375a19ad9ea330105b703> Merge pull request #566 <https://redirect.github.com/korthout/backport-action/issues/566> from korthout/renovate/dedent-1.x
- `ec7ea20` <https://github.com/korthout/backport-action/commit/ec7ea2079c34dbbd419f613ec3b69a09374f8938> dist: build new artifacts
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/01619ebc9a6e3f6820274221b9956b3e7365000a...4aaf0e03a94ff0a619c9a511b61aeb42adea5b02>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=4.1.0&new-version=4.2.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/498200
base-commit: b9fbc46cf6fca2a7f6ab24fa719a9688a7fbd841
