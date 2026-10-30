From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/install-nix-action from 31.11.2 to 31.11.3
Date: Fri, 30 Oct 2026 11:24:52 +0000
Message-ID: <580940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580940
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.11.2 to 31.11.3.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>31.11.3</h2>
*This tag was incorrectly named. Prefer v31.11.3 <https://github.com/cachix/install-nix-action/releases/tag/v31.11.3>.*
<h2>What's Changed</h2>

- nix: 2.35.3 -&gt; 2.35.4 by `@​xokdvium` <https://github.com/xokdvium> in cachix/install-nix-action#283 <https://redirect.github.com/cachix/install-nix-action/pull/283>
**Security**: Updates the bundled certificates shipped with the installer to remove the compromised eMudhra certificates.

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.11.2...31.11.3 <https://github.com/cachix/install-nix-action/compare/v31.11.2...31.11.3>
<h2>v31.11.3</h2>
<h2>What's Changed</h2>

- nix: 2.35.3 -&gt; 2.35.4 by `@​xokdvium` <https://github.com/xokdvium> in cachix/install-nix-action#283 <https://redirect.github.com/cachix/install-nix-action/pull/283>
**Security**: Updates the bundled certificates shipped with the installer to remove the compromised eMudhra certificates.

*Re-release of 31.11.3 <https://github.com/cachix/install-nix-action/releases/tag/31.11.3>, which was tagged incorrectly.*
**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.11.2...v31.11.3 <https://github.com/cachix/install-nix-action/compare/v31.11.2...v31.11.3>
</blockquote>

Commits

- `75c75c3` <https://github.com/cachix/install-nix-action/commit/75c75c31ebece974e48ebc36b4ad125bd97bd97b> Merge pull request #283 <https://redirect.github.com/cachix/install-nix-action/issues/283> from xokdvium/cacert-bump
- `3736037` <https://github.com/cachix/install-nix-action/commit/37360376014064afef043dd1cddb9f6710a05e63> nix: 2.35.3 -&gt; 2.35.4
- See full diff in compare view <https://github.com/cachix/install-nix-action/compare/448cde739abec1eaf0646249e3d25bb8d9bc7702...75c75c31ebece974e48ebc36b4ad125bd97bd97b>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.11.2&new-version=31.11.3)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580940
base-commit: cc594d5b32ee60accfed23759c7df2d1368416b2
