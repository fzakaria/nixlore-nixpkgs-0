From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Tue, 10 Mar 2026 22:38:15 +0000
Message-ID: <492341.c4034918863@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4034918863
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492341`
Commit: [`5feb8f93d139232c26f0fe34c2b765f022e7c214`](https://github.com/NixOS/nixpkgs/commit/5feb8f93d139232c26f0fe34c2b765f022e7c214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5feb8f93d139232c26f0fe34c2b765f022e7c214..pull/492341/head))
Merge: [`eb6e956a3110973647801a4e5a14701ca636bf8c`](https://github.com/NixOS/nixpkgs/commit/eb6e956a3110973647801a4e5a14701ca636bf8c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22927056302

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- cliairplay
- libraop
- music-assistant
- music-assistant.dist
- shairport-sync
- shairport-sync-airplay2

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- cliairplay
- libraop
- music-assistant
- music-assistant.dist
- shairport-sync
- shairport-sync-airplay2

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- cliairplay
- libraop
- music-assistant
- music-assistant.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- cliairplay
- libraop
