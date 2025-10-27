From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/download-artifact from 5.0.0 to 6.0.0
Date: Mon, 27 Oct 2025 12:10:24 +0000
Message-ID: <456178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456178
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/download-artifact](https://github.com/actions/download-artifact) from 5.0.0 to 6.0.0.

Release notes
*Sourced from actions/download-artifact's releases <https://github.com/actions/download-artifact/releases>.*
<blockquote>
<h2>v6.0.0</h2>
<h2>What's Changed</h2>
**BREAKING CHANGE:** this update supports Node `v24.x`. This is not a breaking change per-se but we're treating it as such.

- Update README for download-artifact v5 changes by `@​yacaovsnc` <https://github.com/yacaovsnc> in actions/download-artifact#417 <https://redirect.github.com/actions/download-artifact/pull/417>
- Update README with artifact extraction details by `@​yacaovsnc` <https://github.com/yacaovsnc> in actions/download-artifact#424 <https://redirect.github.com/actions/download-artifact/pull/424>
- Readme: spell out the first use of GHES by `@​danwkennedy` <https://github.com/danwkennedy> in actions/download-artifact#431 <https://redirect.github.com/actions/download-artifact/pull/431>
- Bump `@actions/artifact` to `v4.0.0`
- Prepare `v6.0.0` by `@​danwkennedy` <https://github.com/danwkennedy> in actions/download-artifact#438 <https://redirect.github.com/actions/download-artifact/pull/438>

<h2>New Contributors</h2>

- `@​danwkennedy` <https://github.com/danwkennedy> made their first contribution in actions/download-artifact#431 <https://redirect.github.com/actions/download-artifact/pull/431>

**Full Changelog**: https://github.com/actions/download-artifact/compare/v5...v6.0.0 <https://github.com/actions/download-artifact/compare/v5...v6.0.0>
</blockquote>

Commits

- `018cc2c` <https://github.com/actions/download-artifact/commit/018cc2cf5baa6db3ef3c5f8a56943fffe632ef53> Merge pull request #438 <https://redirect.github.com/actions/download-artifact/issues/438> from actions/danwkennedy/prepare-6.0.0
- `815651c` <https://github.com/actions/download-artifact/commit/815651c680ffe1c95719d0ed08aba1a2f9d5c177> Revert &quot;Remove `github.dep.yml`&quot;
- `bb3a066` <https://github.com/actions/download-artifact/commit/bb3a066a8babc8ed7b3e4218896c548fe34e7115> Remove `github.dep.yml`
- `fa1ce46` <https://github.com/actions/download-artifact/commit/fa1ce46bbd11b8387539af12741055a76dfdf804> Prepare `v6.0.0`
- `4a24838` <https://github.com/actions/download-artifact/commit/4a24838f3d5601fd639834081e118c2995d51e1c> Merge pull request #431 <https://redirect.github.com/actions/download-artifact/issues/431> from danwkennedy/patch-1
- `5e3251c` <https://github.com/actions/download-artifact/commit/5e3251c4ff5a32e4cf8dd4adaee0e692365237ae> Readme: spell out the first use of GHES
- `abefc31` <https://github.com/actions/download-artifact/commit/abefc31eafcfbdf6c5336127c1346fdae79ff41c> Merge pull request #424 <https://redirect.github.com/actions/download-artifact/issues/424> from actions/yacaovsnc/update_readme
- `ac43a60` <https://github.com/actions/download-artifact/commit/ac43a6070aa7db8a41e756e7a2846221edca7027> Update README with artifact extraction details
- `de96f46` <https://github.com/actions/download-artifact/commit/de96f4613b77ec03b5cf633e7c350c32bd3c5660> Merge pull request #417 <https://redirect.github.com/actions/download-artifact/issues/417> from actions/yacaovsnc/update_readme
- `7993cb4` <https://github.com/actions/download-artifact/commit/7993cb44e9052f2f08f9b828ae5ef3ecca7d2ac7> Remove migration guide for artifact download changes
- Additional commits viewable in compare view <https://github.com/actions/download-artifact/compare/634f93cb2916e3fdff6788551b99b062d0335ce0...018cc2cf5baa6db3ef3c5f8a56943fffe632ef53>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/download-artifact&package-manager=github_actions&previous-version=5.0.0&new-version=6.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/456178
base-commit: b48fdaf267b0231e1a601c8f2e596ed110c1fce5
