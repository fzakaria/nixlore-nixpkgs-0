From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump actions/upload-artifact from 7.0.1 to 7.0.2
Date: Fri, 16 Oct 2026 11:24:17 +0000
Message-ID: <574805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574805
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/upload-artifact](https://github.com/actions/upload-artifact) from 7.0.1 to 7.0.2.

Release notes
*Sourced from actions/upload-artifact's releases <https://github.com/actions/upload-artifact/releases>.*
<blockquote>
<h2>v7.0.2</h2>
<h2>What's Changed</h2>

- Improves artifact download retries when the service returns HTTP 429 (rate limiting), including honoring valid Retry-After headers.
- Updates `@​actions/artifact` to v6.3.1.

<h2>New Contributors</h2>

- `@​tunc-d` <https://github.com/tunc-d> made their first contribution in actions/upload-artifact#821 <https://redirect.github.com/actions/upload-artifact/pull/821>

**Full Changelog**: https://github.com/actions/upload-artifact/compare/v7.0.1...v7.0.2 <https://github.com/actions/upload-artifact/compare/v7.0.1...v7.0.2>
</blockquote>

Commits

- `cf430e0` <https://github.com/actions/upload-artifact/commit/cf430e030ddbb5b0abf93d22962f4752f3646cd9> Merge pull request #822 <https://redirect.github.com/actions/upload-artifact/issues/822> from actions/tunc-d-prepare-upload-v7-0-2
- `c2acded` <https://github.com/actions/upload-artifact/commit/c2acdedd35a8824a1552c7137f8c18288c3ea469> chore: prepare v7.0.2 release
- `4687c1b` <https://github.com/actions/upload-artifact/commit/4687c1bbaa0a58abb517d90b4bbade6754c80c1a> Merge pull request #821 <https://redirect.github.com/actions/upload-artifact/issues/821> from actions/tunc-d-upload-artifact-package-bump
- `8cbe1be` <https://github.com/actions/upload-artifact/commit/8cbe1bebdb858105d8fdd88f81404d4de4595719> Bump `@​actions/artifact` to 6.3.1
- See full diff in compare view <https://github.com/actions/upload-artifact/compare/043fb46d1a93c77aae656e7c1c64a875d1fc6a0a...cf430e030ddbb5b0abf93d22962f4752f3646cd9>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/upload-artifact&package-manager=github_actions&previous-version=7.0.1&new-version=7.0.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574805
base-commit: 979454adac0666af3be92cac17671becff748ea0
