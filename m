From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: split man output
Date: Sun, 08 Feb 2026 17:27:11 +0000
Message-ID: <488376.c3867682171@nixpkgs.nixlore.dev>
In-Reply-To: <488376@nixpkgs.nixlore.dev>
References: <488376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488376#issuecomment-3867682171
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488376`
Commit: [`8caf68c0e5d98a0657faf52450981b58e4357e39`](https://github.com/NixOS/nixpkgs/commit/8caf68c0e5d98a0657faf52450981b58e4357e39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8caf68c0e5d98a0657faf52450981b58e4357e39..pull/488376/head))
Merge: [`ede42a0ee43d9e098773a5b4b116ae0dc2e2ec1b`](https://github.com/NixOS/nixpkgs/commit/ede42a0ee43d9e098773a5b4b116ae0dc2e2ec1b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21802025680

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- logrotate
- logrotate.man

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- logrotate
- logrotate.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)

  :white_check_mark: 2 packages built:

- logrotate
- logrotate.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64

  :white_check_mark: 2 packages built:

- logrotate
- logrotate.man
