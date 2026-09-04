From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] .github: Bump cachix/cachix-action from 5f2d7c5294214f71b873db4b969586b980625e71 to 38b082610b782e7e93e209c35fd730d399dee866
Date: Fri, 04 Sep 2026 11:24:47 +0000
Message-ID: <559863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559863
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from 5f2d7c5294214f71b873db4b969586b980625e71 to 38b082610b782e7e93e209c35fd730d399dee866.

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

- `38b0826` <https://github.com/cachix/cachix-action/commit/38b082610b782e7e93e209c35fd730d399dee866> dev: cleanup tests and dev files
- `0fe030c` <https://github.com/cachix/cachix-action/commit/0fe030c2864be690428363af3bc7016b7b1925d8> dist
- `792dafc` <https://github.com/cachix/cachix-action/commit/792dafcfd01b48d3df8424b641db396602252fc3> deps: bump dependencies
- `b690244` <https://github.com/cachix/cachix-action/commit/b690244fb5c76a5486c33b0fbbc6fd55c857d1fe> ci: improve Nix compatibility test coverage
- `f495f3f` <https://github.com/cachix/cachix-action/commit/f495f3ffa2f3810a92e5cc0abc2c5d6a2a07ec82> Merge pull request #217 <https://redirect.github.com/cachix/cachix-action/issues/217> from cachix/dependabot/github_actions/actions/checkout-7
- `9ee3c77` <https://github.com/cachix/cachix-action/commit/9ee3c77d45d24a8b7557d22cbba3454f2a4f8a7b> chore(deps): bump actions/checkout from 6 to 7
- See full diff in compare view <https://github.com/cachix/cachix-action/compare/5f2d7c5294214f71b873db4b969586b980625e71...38b082610b782e7e93e209c35fd730d399dee866>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/559863
base-commit: 54f1a5e9369789eb6af34054d34b81c53171cc8b
