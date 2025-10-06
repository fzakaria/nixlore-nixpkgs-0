From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 3.3.0 to 3.4.1
Date: Mon, 06 Oct 2025 11:47:17 +0000
Message-ID: <449106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449106
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 3.3.0 to 3.4.1.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v3.4.1</h2>
<h2>What's Changed</h2>

- fix(action.yml): remove github expression examples by `@​yafanasiev` <https://github.com/yafanasiev> in korthout/backport-action#507 <https://redirect.github.com/korthout/backport-action/pull/507>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v3.4.0...v3.4.1 <https://github.com/korthout/backport-action/compare/v3.4.0...v3.4.1>
<h2>Backport-action v3.4.0</h2>
<h2>What's Changed</h2>
You can now automatically enable auto-merge on pull requests created by backport-action thanks to a great contribution from `@​jasonwbarnett` <https://github.com/jasonwbarnett> - enable it using `auto_merge_enabled` <https://github.com/korthout/backport-action?tab=readme-ov-file#auto_merge_enabled> and control the merge method using `auto_merge_method` <https://github.com/korthout/backport-action?tab=readme-ov-file#auto_merge_method>.

- feat: enable auto merge when creating branches by `@​jasonwbarnett` <https://github.com/jasonwbarnett> in korthout/backport-action#498 <https://redirect.github.com/korthout/backport-action/pull/498>

It's now also easier to contribute to backport-action. Thanks to `@​yafanasiev` <https://github.com/yafanasiev>, the CI can push newly built artifacts regardless of whether the PR comes from a fork or not.

- ci: separate workflow for publishing by `@​yafanasiev` <https://github.com/yafanasiev> in korthout/backport-action#502 <https://redirect.github.com/korthout/backport-action/pull/502>

<h2>Updated dependencies</h2>

- Update korthout/backport-action digest to ca4972a by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#491 <https://redirect.github.com/korthout/backport-action/pull/491>
- Update dependency dedent to v1.7.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#493 <https://redirect.github.com/korthout/backport-action/pull/493>
- Update actions/setup-node action to v5 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#494 <https://redirect.github.com/korthout/backport-action/pull/494>
- deps: update Jest to v30, improve TS setup by `@​yafanasiev` <https://github.com/yafanasiev> in korthout/backport-action#492 <https://redirect.github.com/korthout/backport-action/pull/492>
- Define dependency versions explicitly by `@​korthout` <https://github.com/korthout> in korthout/backport-action#496 <https://redirect.github.com/korthout/backport-action/pull/496>
- Update dependency ts-jest to v29.4.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#499 <https://redirect.github.com/korthout/backport-action/pull/499>
- Update dependency `@​vercel/ncc` to v0.38.4 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#500 <https://redirect.github.com/korthout/backport-action/pull/500>
- Update dependency jest to v30.2.0 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#504 <https://redirect.github.com/korthout/backport-action/pull/504>
- Update dependency typescript to v5.9.3 by `@​renovate` <https://github.com/renovate>[bot] in korthout/backport-action#505 <https://redirect.github.com/korthout/backport-action/pull/505>

<h2>New Contributors</h2>

- `@​jasonwbarnett` <https://github.com/jasonwbarnett> made their first contribution in korthout/backport-action#498 <https://redirect.github.com/korthout/backport-action/pull/498>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v3.3.0...v3.4.0 <https://github.com/korthout/backport-action/compare/v3.3.0...v3.4.0>
</blockquote>

Commits

- `d074166` <https://github.com/korthout/backport-action/commit/d07416681cab29bf2661702f925f020aaa962997> dist: release 3.4.1
- `3f8486e` <https://github.com/korthout/backport-action/commit/3f8486e047c4edc4b19c20cc31deda172b8d0527> Merge pull request #507 <https://redirect.github.com/korthout/backport-action/issues/507> from yafanasiev/fix-action-yml-escaping
- `9939f29` <https://github.com/korthout/backport-action/commit/9939f298965edd592a5c6eec991dcb7c1ddd4031> fix(action.yml): remove github expression examples
- `b7cd8cf` <https://github.com/korthout/backport-action/commit/b7cd8cf8a63b0d5d17586e3b82b67c6e6c64391e> dist: release 3.5.0-SNAPSHOT
- `502edbb` <https://github.com/korthout/backport-action/commit/502edbb5e827300b2da85f8522923a491d33d5b4> dist: release 3.4.0
- `419c486` <https://github.com/korthout/backport-action/commit/419c4862c8afd6d27905c5ed5a2c6bd6bf304ad2> Merge pull request #504 <https://redirect.github.com/korthout/backport-action/issues/504> from korthout/renovate/jest-monorepo
- `a7b3de8` <https://github.com/korthout/backport-action/commit/a7b3de8f6d0db982cab3db43058f604dc8004d52> Merge pull request #499 <https://redirect.github.com/korthout/backport-action/issues/499> from korthout/renovate/ts-jest-29.x
- `0e4df33` <https://github.com/korthout/backport-action/commit/0e4df33885b9da0d66be013b056cdfbd0d9d8ade> Update dependency jest to v30.2.0
- `fb20111` <https://github.com/korthout/backport-action/commit/fb20111a0cb7da44959f20900725a95b36860455> Update dependency ts-jest to v29.4.4
- `d919a07` <https://github.com/korthout/backport-action/commit/d919a070cf6a374f16f80a0e311eb18975ba08b8> Merge pull request #500 <https://redirect.github.com/korthout/backport-action/issues/500> from korthout/renovate/vercel-ncc-0.x
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/ca4972adce8039ff995e618f5fc02d1b7961f27a...d07416681cab29bf2661702f925f020aaa962997>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=3.3.0&new-version=3.4.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/449106
base-commit: f103c687f371f1a50a895c9a18d85bb7f15533bb
