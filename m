From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/install-nix-action from 31.10.5 to 31.10.6
Date: Fri, 08 May 2026 11:27:25 +0000
Message-ID: <518032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518032
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.10.5 to 31.10.6.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v31.10.6</h2>
<h2>What's Changed</h2>

- nix: 2.34.6 -&gt; 2.34.7 by `@​github-actions` <https://github.com/github-actions>[bot] in cachix/install-nix-action#275 <https://redirect.github.com/cachix/install-nix-action/pull/275>
**GHSA-vh5x-56v6-4368 <https://github.com/NixOS/nix/security/advisories/GHSA-vh5x-56v6-4368>**: Fixes a coroutine stack-to-heap overflow via unbounded recursion in the NAR directory parser. **Severity: High.**
**GHSA-gr92-w2r5-qw5p <https://github.com/NixOS/nix/security/advisories/GHSA-gr92-w2r5-qw5p>**: Fixes an absolute path  traversal vulnerability when unpacking archives to disk. Severity: Moderate.

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31...v31.10.6 <https://github.com/cachix/install-nix-action/compare/v31...v31.10.6>
</blockquote>

Commits

- `8aa0397` <https://github.com/cachix/install-nix-action/commit/8aa03977d8d733052d78f4e008a241fd1dbf36b3> Merge pull request #275 <https://redirect.github.com/cachix/install-nix-action/issues/275> from cachix/create-pull-request/patch
- `21d0b78` <https://github.com/cachix/install-nix-action/commit/21d0b780f08a47ae2baf9814c722ef3884db92aa> nix: 2.34.6 -&gt; 2.34.7
- See full diff in compare view <https://github.com/cachix/install-nix-action/compare/ab739621df7a23f52766f9ccc97f38da6b7af14f...8aa03977d8d733052d78f4e008a241fd1dbf36b3>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.10.5&new-version=31.10.6)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518032
base-commit: 41d5032833258757c9700ecd1e148de03f14a602
