From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: 1.29.2 -> 1.29.3
Date: Wed, 11 Mar 2026 21:16:01 +0000
Message-ID: <483687.c4042262036@nixpkgs.nixlore.dev>
In-Reply-To: <483687@nixpkgs.nixlore.dev>
References: <483687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483687#issuecomment-4042262036
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483687 --package mailpit --package mailpit.passthru.tests`
Commit: [`95cfa584901c462b07d40644f5e8d1a0dbd43360`](https://github.com/NixOS/nixpkgs/commit/95cfa584901c462b07d40644f5e8d1a0dbd43360) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/95cfa584901c462b07d40644f5e8d1a0dbd43360..pull/483687/head))
Merge: [`1644a4ca919347071692ec68650c017317b89a7a`](https://github.com/NixOS/nixpkgs/commit/1644a4ca919347071692ec68650c017317b89a7a)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/22974215795

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mailpit
- mailpit.passthru.tests.mailpit
- mailpit.passthru.tests.version

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.version
