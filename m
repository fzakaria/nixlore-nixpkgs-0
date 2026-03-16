From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/eval: bump actions/download-artifact from 8.0.0 to 8.0.1
Date: Mon, 16 Mar 2026 11:37:42 +0000
Message-ID: <500375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500375
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/download-artifact](https://github.com/actions/download-artifact) from 8.0.0 to 8.0.1.

Release notes
*Sourced from actions/download-artifact's releases <https://github.com/actions/download-artifact/releases>.*
<blockquote>
<h2>v8.0.1</h2>
<h2>What's Changed</h2>

- Support for CJK characters in the artifact name by `@​danwkennedy` <https://github.com/danwkennedy> in actions/download-artifact#471 <https://redirect.github.com/actions/download-artifact/pull/471>
- Add a regression test for artifact name + content-type mismatches by `@​danwkennedy` <https://github.com/danwkennedy> in actions/download-artifact#472 <https://redirect.github.com/actions/download-artifact/pull/472>

**Full Changelog**: https://github.com/actions/download-artifact/compare/v8...v8.0.1 <https://github.com/actions/download-artifact/compare/v8...v8.0.1>
</blockquote>

Commits

- `3e5f45b` <https://github.com/actions/download-artifact/commit/3e5f45b2cfb9172054b4087a40e8e0b5a5461e7c> Add regression tests for CJK characters (#471 <https://redirect.github.com/actions/download-artifact/issues/471>)
- `e6d03f6` <https://github.com/actions/download-artifact/commit/e6d03f67377d4412c7aa56a8e2e4988e6ec479dd> Add a regression test for artifact name + content-type mismatches (#472 <https://redirect.github.com/actions/download-artifact/issues/472>)
- See full diff in compare view <https://github.com/actions/download-artifact/compare/70fc10c6e5e1ce46ad2ea6f2b72d43f7d47b13c3...3e5f45b2cfb9172054b4087a40e8e0b5a5461e7c>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/download-artifact&package-manager=github_actions&previous-version=8.0.0&new-version=8.0.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500375
base-commit: 9dcdce2ddcdbcbd7b5cf42987f47914ed29642f5
