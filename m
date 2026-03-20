From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/cachix-action from 16 to 17
Date: Fri, 20 Mar 2026 11:23:04 +0000
Message-ID: <501598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501598
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from 16 to 17.

Release notes
*Sourced from cachix/cachix-action's releases <https://github.com/cachix/cachix-action/releases>.*
<blockquote>
<h2>v17</h2>
<h2>What's Changed</h2>
<h3>Breaking changes</h3>

- Upgrade action to use Node 24 by `@​sandydoo` <https://github.com/sandydoo> in cachix/cachix-action#212 <https://redirect.github.com/cachix/cachix-action/pull/212>
https://github.blog/changelog/2025-09-19-deprecation-of-node-20-on-github-actions-runners/ <https://github.blog/changelog/2025-09-19-deprecation-of-node-20-on-github-actions-runners/>

**Full Changelog**: https://github.com/cachix/cachix-action/compare/v16...v17 <https://github.com/cachix/cachix-action/compare/v16...v17>
</blockquote>

Commits

- `1eb2ef6` <https://github.com/cachix/cachix-action/commit/1eb2ef646ac0255473d23a5907ad7b04ce94065c> Merge pull request #212 <https://redirect.github.com/cachix/cachix-action/issues/212> from cachix/upgrade-node-24
- `75ce400` <https://github.com/cachix/cachix-action/commit/75ce400143912180b47fa504676215ca47e1634f> dist: re-build using esbuild targeting node24
- `2b33705` <https://github.com/cachix/cachix-action/commit/2b33705a8232e51ac94414b3b8c203d0a5e42ca3> deps: update devenv inputs
- `04937db` <https://github.com/cachix/cachix-action/commit/04937db281cae63d98e660f990648ab4eef1cec1> breaking: update action to Node 24
- `ca2e519` <https://github.com/cachix/cachix-action/commit/ca2e51995f0edefbb31bc858102abd109580c99c> ci: use 25.11 for tests
- `e7c5c1a` <https://github.com/cachix/cachix-action/commit/e7c5c1add25228c774d40ae0adbd520ea7c919c0> Merge pull request #208 <https://redirect.github.com/cachix/cachix-action/issues/208> from cachix/dependabot/github_actions/actions/checkout-6
- `bea8a50` <https://github.com/cachix/cachix-action/commit/bea8a506457e59a062336709ee10a5677fd9a59e> ci: allow running tests manually and with a custom nix version
- `2e35755` <https://github.com/cachix/cachix-action/commit/2e35755955435b7976b76834528c38a0fcf725c0> chore(deps): bump actions/checkout from 5 to 6
- See full diff in compare view <https://github.com/cachix/cachix-action/compare/3ba601ff5bbb07c7220846facfa2cd81eeee15a1...1eb2ef646ac0255473d23a5907ad7b04ce94065c>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/cachix-action&package-manager=github_actions&previous-version=16&new-version=17)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/501598
base-commit: 7312b4f8fb9de8ae2594d924eda25a56e2d3be47
