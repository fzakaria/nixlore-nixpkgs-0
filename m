From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump actions/labeler from 6.0.1 to 6.1.0
Date: Fri, 08 May 2026 11:27:29 +0000
Message-ID: <518033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518033
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/labeler](https://github.com/actions/labeler) from 6.0.1 to 6.1.0.

Release notes
*Sourced from actions/labeler's releases <https://github.com/actions/labeler/releases>.*
<blockquote>
<h2>v6.1.0</h2>
<h2>Enhancements</h2>

- Add changed-files-labels-limit and max-files-changed configuration options to cap the number of labels added by `@​bluca` <https://github.com/bluca> in actions/labeler#923 <https://redirect.github.com/actions/labeler/pull/923>

<h2>Bug Fixes</h2>

- Improve Labeler Action documentation and permission error handling by `@​chiranjib-swain` <https://github.com/chiranjib-swain> in actions/labeler#897 <https://redirect.github.com/actions/labeler/pull/897>
- Preserve manually added labels during workflow runs and refine label synchronization logic by `@​chiranjib-swain` <https://github.com/chiranjib-swain> in actions/labeler#917 <https://redirect.github.com/actions/labeler/pull/917>

<h2>Dependency Updates</h2>

- Upgrade brace-expansion from 1.1.11 to 1.1.12 and document breaking changes in v6 by `@​dependabot` <https://github.com/dependabot> in actions/labeler#877 <https://redirect.github.com/actions/labeler/pull/877>
- Upgrade minimatch from 10.0.1 to 10.2.3 by `@​dependabot` <https://github.com/dependabot> in actions/labeler#926 <https://redirect.github.com/actions/labeler/pull/926>
- Upgrade dependencies (`@​actions/core`, `@​actions/github`, js-yaml, minimatch, `@​typescript-eslint` <https://github.com/typescript-eslint>) by `@​Copilot` <https://github.com/Copilot> in actions/labeler#934 <https://redirect.github.com/actions/labeler/pull/934>

<h2>New Contributors</h2>

- `@​chiranjib-swain` <https://github.com/chiranjib-swain> made their first contribution in actions/labeler#897 <https://redirect.github.com/actions/labeler/pull/897>
- `@​bluca` <https://github.com/bluca> made their first contribution in actions/labeler#923 <https://redirect.github.com/actions/labeler/pull/923>
- `@​Copilot` <https://github.com/Copilot> made their first contribution in actions/labeler#934 <https://redirect.github.com/actions/labeler/pull/934>

**Full Changelog**: https://github.com/actions/labeler/compare/v6...v6.1.0 <https://github.com/actions/labeler/compare/v6...v6.1.0>
</blockquote>

Commits

- `f27b608` <https://github.com/actions/labeler/commit/f27b608878404679385c85cfa523b85ccb86e213> chore: upgrade dependencies (`@​actions/core`, `@​actions/github`, js-yaml, minimat...
- `c5dadc2` <https://github.com/actions/labeler/commit/c5dadc2a45784a4b6adfcd20fea3465da3a5f904> Add 'changed-files-labels-limit' and 'max-files-changed' configs to allow cap...
- `e52e4fb` <https://github.com/actions/labeler/commit/e52e4fb63ed5cd0e07abaad9826b2a893ccb921f> Bump minimatch from 10.0.1 to 10.2.3 (#926 <https://redirect.github.com/actions/labeler/issues/926>)
- `77a4082` <https://github.com/actions/labeler/commit/77a4082b841706ac431479b7e2bb11216ffef250> Fix: Preserve manually added labels during workflow run and refine label sync...
- `25abb3c` <https://github.com/actions/labeler/commit/25abb3cad4f14b7ac27968a495c37798860a5a1a> Improve Labeler Action Documentation and Error Handling for Permissions (#897 <https://redirect.github.com/actions/labeler/issues/897>)
- `395c8cf` <https://github.com/actions/labeler/commit/395c8cfdb1e1e691cc4bad0dd315820af8eb67fd> Bump brace-expansion from 1.1.11 to 1.1.12 and document breaking changes in v...
- See full diff in compare view <https://github.com/actions/labeler/compare/634933edcd8ababfe52f92936142cc22ac488b1b...f27b608878404679385c85cfa523b85ccb86e213>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/labeler&package-manager=github_actions&previous-version=6.0.1&new-version=6.1.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518033
base-commit: 41d5032833258757c9700ecd1e148de03f14a602
