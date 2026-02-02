From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 02 Feb 2026 06:21:47 +0000
Message-ID: <486143.c3833201462@nixpkgs.nixlore.dev>
In-Reply-To: <486143@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#issuecomment-3833201462
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486143 --package mailpit --package mailpit.passthru.tests`
Commit: [`c9bc977dd724e30b893cc21819e2275a6b1c0e55`](https://github.com/NixOS/nixpkgs/commit/c9bc977dd724e30b893cc21819e2275a6b1c0e55) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9bc977dd724e30b893cc21819e2275a6b1c0e55..pull/486143/head))
Merge: [`d045511c67fdce19643b2f1e4ee4a6c11ec54813`](https://github.com/NixOS/nixpkgs/commit/d045511c67fdce19643b2f1e4ee4a6c11ec54813)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/21579336603

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.mailpit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mailpit
- mailpit.passthru.tests.mailpit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 1 package built:

- mailpit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mailpit.passthru.tests.mailpit

  :white_check_mark: 1 package built:

- mailpit
