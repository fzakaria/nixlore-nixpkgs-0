From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump actions/create-github-app-token from 3.0.0 to 3.1.1
Date: Fri, 17 Apr 2026 11:23:23 +0000
Message-ID: <510858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510858
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/create-github-app-token](https://github.com/actions/create-github-app-token) from 3.0.0 to 3.1.1.

Release notes
*Sourced from actions/create-github-app-token's releases <https://github.com/actions/create-github-app-token/releases>.*
<blockquote>
<h2>v3.1.1</h2>
<h2>3.1.1 <https://github.com/actions/create-github-app-token/compare/v3.1.0...v3.1.1> (2026-04-11)</h2>
<h3>Bug Fixes</h3>

- improve error message when app identifier is empty (#362 <https://redirect.github.com/actions/create-github-app-token/issues/362>) (07e2b76 <https://github.com/actions/create-github-app-token/commit/07e2b760664f080c40eec4eacf7477256582db36>), closes #249 <https://redirect.github.com/actions/create-github-app-token/issues/249>

<h2>v3.1.0</h2>
<h1>3.1.0 <https://github.com/actions/create-github-app-token/compare/v3.0.0...v3.1.0> (2026-04-11)</h1>
<h3>Bug Fixes</h3>

- **deps:** bump p-retry from 7.1.1 to 8.0.0 (#357 <https://redirect.github.com/actions/create-github-app-token/issues/357>) (3bbe07d <https://github.com/actions/create-github-app-token/commit/3bbe07d928e2d6c30bf3e37c6b89edbc4045facf>)

<h3>Features</h3>

- add `client-id` input and deprecate `app-id` (#353 <https://redirect.github.com/actions/create-github-app-token/issues/353>) (e6bd4e6 <https://github.com/actions/create-github-app-token/commit/e6bd4e6970172bed9fe138b2eaf4cbffa4cca8f9>)
- update permission inputs (#358 <https://redirect.github.com/actions/create-github-app-token/issues/358>) (076e948 <https://github.com/actions/create-github-app-token/commit/076e9480ca6e9633bff412d05eff0fc2f1e7d2be>)

</blockquote>

Commits

- `1b10c78` <https://github.com/actions/create-github-app-token/commit/1b10c78c7865c340bc4f6099eb2f838309f1e8c3> build(release): 3.1.1 [skip ci]
- `07e2b76` <https://github.com/actions/create-github-app-token/commit/07e2b760664f080c40eec4eacf7477256582db36> fix: improve error message when app identifier is empty (#362 <https://redirect.github.com/actions/create-github-app-token/issues/362>)
- `ea01216` <https://github.com/actions/create-github-app-token/commit/ea0121618bb39abc1cff180c258978a02d4e04fd> ci: remove publish-immutable-action workflow (#361 <https://redirect.github.com/actions/create-github-app-token/issues/361>)
- `7bd0371` <https://github.com/actions/create-github-app-token/commit/7bd03711494f032dfa3be3558f7dc8787b0be333> build(release): 3.1.0 [skip ci]
- `e6bd4e6` <https://github.com/actions/create-github-app-token/commit/e6bd4e6970172bed9fe138b2eaf4cbffa4cca8f9> feat: add `client-id` input and deprecate `app-id` (#353 <https://redirect.github.com/actions/create-github-app-token/issues/353>)
- `076e948` <https://github.com/actions/create-github-app-token/commit/076e9480ca6e9633bff412d05eff0fc2f1e7d2be> feat: update permission inputs (#358 <https://redirect.github.com/actions/create-github-app-token/issues/358>)
- `3bbe07d` <https://github.com/actions/create-github-app-token/commit/3bbe07d928e2d6c30bf3e37c6b89edbc4045facf> fix(deps): bump p-retry from 7.1.1 to 8.0.0 (#357 <https://redirect.github.com/actions/create-github-app-token/issues/357>)
- `28a99e3` <https://github.com/actions/create-github-app-token/commit/28a99e369c23d11dbaf8e9ff29e577c7129aaa6c> build(deps-dev): bump c8 from 10.1.3 to 11.0.0
- `4df5060` <https://github.com/actions/create-github-app-token/commit/4df50600ef5eaf70cb3514fbb1716e183ec4b25d> build(deps-dev): bump open-cli from 8.0.0 to 9.0.0
- `4843c53` <https://github.com/actions/create-github-app-token/commit/4843c538d99b70fef283d0c8a7e12a8f4c9a7b70> build(deps-dev): bump the development-dependencies group with 3 updates
- See full diff in compare view <https://github.com/actions/create-github-app-token/compare/f8d387b68d61c58ab83c6c016672934102569859...1b10c78c7865c340bc4f6099eb2f838309f1e8c3>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/create-github-app-token&package-manager=github_actions&previous-version=3.0.0&new-version=3.1.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510858
base-commit: 10b307a37e34addcdb288835b2ba4e70a84d77e4
