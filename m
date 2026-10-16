From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump actions/download-artifact from 8.0.1 to 8.0.2
Date: Fri, 16 Oct 2026 11:24:26 +0000
Message-ID: <574806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574806
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/download-artifact](https://github.com/actions/download-artifact) from 8.0.1 to 8.0.2.

Release notes
*Sourced from actions/download-artifact's releases <https://github.com/actions/download-artifact/releases>.*
<blockquote>
<h2>v8.0.2</h2>
<h2>What's Changed</h2>

- Update the readme by `@​danwkennedy` <https://github.com/danwkennedy> in actions/download-artifact#473 <https://redirect.github.com/actions/download-artifact/pull/473>
- Improves artifact download retries when the service returns HTTP 429 (rate limiting), including honoring valid Retry-After headers.
- Update `@​actions/artifact` to 6.3.1 by `@​tunc-d` <https://github.com/tunc-d> in actions/download-artifact#492 <https://redirect.github.com/actions/download-artifact/pull/492>
- Prepare download-artifact v8.0.2 by `@​tunc-d` <https://github.com/tunc-d> in actions/download-artifact#493 <https://redirect.github.com/actions/download-artifact/pull/493>

<h2>New Contributors</h2>

- `@​tunc-d` <https://github.com/tunc-d> made their first contribution in actions/download-artifact#492 <https://redirect.github.com/actions/download-artifact/pull/492>

**Full Changelog**: https://github.com/actions/download-artifact/compare/v8.0.1...v8.0.2 <https://github.com/actions/download-artifact/compare/v8.0.1...v8.0.2>
</blockquote>

Commits

- `9000827` <https://github.com/actions/download-artifact/commit/9000827ccba6bdab643e8b6fd33ac0654aef8333> Merge pull request #493 <https://redirect.github.com/actions/download-artifact/issues/493> from actions/tunc-d-prepare-download-v8-0-2
- `e455989` <https://github.com/actions/download-artifact/commit/e455989ae00f5bdd4054f05d3e972c6bf8a62dc5> Prepare download-artifact v8.0.2
- `a00b90c` <https://github.com/actions/download-artifact/commit/a00b90c4a2f01d73a8c89552caabca6ea3b43137> Merge pull request #492 <https://redirect.github.com/actions/download-artifact/issues/492> from actions/tunc-d-download-artifact-package-bump
- `29bb7ce` <https://github.com/actions/download-artifact/commit/29bb7ce6af5345aeab5bb4774ce7249ee3ccc27f> Update `@​actions/artifact` to 6.3.1
- `484a0b5` <https://github.com/actions/download-artifact/commit/484a0b528fb4d7bd804637ccb632e47a0e638317> Update the readme (#473 <https://redirect.github.com/actions/download-artifact/issues/473>)
- See full diff in compare view <https://github.com/actions/download-artifact/compare/3e5f45b2cfb9172054b4087a40e8e0b5a5461e7c...9000827ccba6bdab643e8b6fd33ac0654aef8333>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/download-artifact&package-manager=github_actions&previous-version=8.0.1&new-version=8.0.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/574806
base-commit: 979454adac0666af3be92cac17671becff748ea0
