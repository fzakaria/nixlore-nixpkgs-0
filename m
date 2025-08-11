From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 31.4.1 to 31.5.2
Date: Mon, 11 Aug 2025 15:07:06 +0000
Message-ID: <432843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432843
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.4.1 to 31.5.2.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v31.5.2</h2>
<h2>What's Changed</h2>

- nix: 2.30.1 -&gt; 2.30.2 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#246 <https://redirect.github.com/cachix/install-nix-action/pull/246>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31...v31.5.2 <https://github.com/cachix/install-nix-action/compare/v31...v31.5.2>
<h2>v31.5.1</h2>
<h2>What's Changed</h2>

- nix: 2.30.0 -&gt; 2.30.1 by `@​xokdvium` <https://github.com/xokdvium> in cachix/install-nix-action#245 <https://redirect.github.com/cachix/install-nix-action/pull/245>
**[SECURITY]** Builds with Nix 2.30.0 on macOS were executed with elevated privileges (root), instead of the build users. https://github.com/NixOS/nix/security/advisories/GHSA-qc7j-jgf3-qmhg <https://github.com/NixOS/nix/security/advisories/GHSA-qc7j-jgf3-qmhg>

<h2>New Contributors</h2>

- `@​xokdvium` <https://github.com/xokdvium> made their first contribution in cachix/install-nix-action#245 <https://redirect.github.com/cachix/install-nix-action/pull/245>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.5.0...v31.5.1 <https://github.com/cachix/install-nix-action/compare/v31.5.0...v31.5.1>
<h2>v31.5.0</h2>
<h2>What's Changed</h2>

- nix: 2.29.1 -&gt; 2.30.0 by `@​github-actions` <https://github.com/github-actions> in cachix/install-nix-action#244 <https://redirect.github.com/cachix/install-nix-action/pull/244>
Release notes: https://nix.dev/manual/nix/2.30/release-notes/rl-2.30.html <https://nix.dev/manual/nix/2.30/release-notes/rl-2.30.html>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.4.1...v31.5.0 <https://github.com/cachix/install-nix-action/compare/v31.4.1...v31.5.0>
</blockquote>

Commits

- `fc6e360` <https://github.com/cachix/install-nix-action/commit/fc6e360bedc9ee72d75e701397f0bb30dce77568> Merge pull request #246 <https://redirect.github.com/cachix/install-nix-action/issues/246> from cachix/create-pull-request/patch
- `9d51123` <https://github.com/cachix/install-nix-action/commit/9d5112343e444491387aa5a8194afb10ceec6ea2> nix: 2.30.1 -&gt; 2.30.2
- `c134e4c` <https://github.com/cachix/install-nix-action/commit/c134e4c9e34bac6cab09cf239815f9339aaaf84e> Merge pull request #245 <https://redirect.github.com/cachix/install-nix-action/issues/245> from xokdvium/2.30.1
- `a55d6df` <https://github.com/cachix/install-nix-action/commit/a55d6df62f402ae44e4016f398ca82a738f77de9> nix: 2.30.0 -&gt; 2.30.1
- `cebd211` <https://github.com/cachix/install-nix-action/commit/cebd211ec2008b83bda8fb0b21c3c072f004fe04> Merge pull request #244 <https://redirect.github.com/cachix/install-nix-action/issues/244> from cachix/create-pull-request/patch
- `358e2ef` <https://github.com/cachix/install-nix-action/commit/358e2ef1b2d645cda01a938f1231461a2d5f942d> nix: 2.29.1 -&gt; 2.30.0
- See full diff in compare view <https://github.com/cachix/install-nix-action/compare/f0fe604f8a612776892427721526b4c7cfb23aba...fc6e360bedc9ee72d75e701397f0bb30dce77568>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.4.1&new-version=31.5.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/432843
base-commit: 55da0d5eba01af7d7923be007fdb578451f500eb
