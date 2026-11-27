From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/cachix-action from 0203c83b2290520cb3784590a1283885371d5907 to ae1cbf444b9889291590b7d87f4b676406df16aa
Date: Fri, 27 Nov 2026 11:24:30 +0000
Message-ID: <594064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594064
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from 0203c83b2290520cb3784590a1283885371d5907 to ae1cbf444b9889291590b7d87f4b676406df16aa.

Changelog
*Sourced from cachix/cachix-action's changelog <https://github.com/cachix/cachix-action/blob/master/RELEASE.md>.*
<blockquote>
<h1>Release</h1>

- Create and push a new tag:
<pre lang="console">`git tag v17
git push origin v17
`</pre>
- Wait for CI to pass.
- Create a release <https://github.com/cachix/cachix-action/releases/new> for the new tag.
- Move the major version tag to the latest release:
<pre lang="console">`git tag -fa v17
git push origin v17 --force
`</pre>

</blockquote>

Commits

- `ae1cbf4` <https://github.com/cachix/cachix-action/commit/ae1cbf444b9889291590b7d87f4b676406df16aa> Merge pull request #227 <https://redirect.github.com/cachix/cachix-action/issues/227> from cachix/fix/rebuild-undici-bundle
- `4f1db02` <https://github.com/cachix/cachix-action/commit/4f1db0236f4a4f5d23f40206b664f85ca4c4ea35> chore: rebuild action bundle for undici 6.29.1
- `029826e` <https://github.com/cachix/cachix-action/commit/029826e0b7013bb4d511d989cde1fd6188b93f4a> Merge pull request #225 <https://redirect.github.com/cachix/cachix-action/issues/225> from cachix/dependabot/github_actions/cachix/install-...
- `93ecb01` <https://github.com/cachix/cachix-action/commit/93ecb01b2062b9954c43b97c31c1d1568e0cef22> Merge pull request #226 <https://redirect.github.com/cachix/cachix-action/issues/226> from cachix/docs/pin-cachix-cli
- `4de0230` <https://github.com/cachix/cachix-action/commit/4de023028485fb010569d61c3576ef4557429b1a> docs: document pinning the Cachix CLI version
- `9b63a42` <https://github.com/cachix/cachix-action/commit/9b63a42de5db2ea141f445042bf56cd8703148a0> chore(deps): bump cachix/install-nix-action from 31 to 32
- See full diff in compare view <https://github.com/cachix/cachix-action/compare/0203c83b2290520cb3784590a1283885371d5907...ae1cbf444b9889291590b7d87f4b676406df16aa>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/594064
base-commit: 8033572bb333b17a449388707b458257146ba345
