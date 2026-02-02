From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 02 Feb 2026 07:11:30 +0000
Message-ID: <486143.c3833373611@nixpkgs.nixlore.dev>
In-Reply-To: <486143@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#issuecomment-3833373611
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486143 --package mailpit --package mailpit.passthru.tests`
Commit: [`dd86d65f6b1ce429e2b0dac8c95bc1cc787ddabb`](https://github.com/NixOS/nixpkgs/commit/dd86d65f6b1ce429e2b0dac8c95bc1cc787ddabb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd86d65f6b1ce429e2b0dac8c95bc1cc787ddabb..pull/486143/head))
Merge: [`d18554a0c8b2d3e5a8624580cfade0a2efc37cf1`](https://github.com/NixOS/nixpkgs/commit/d18554a0c8b2d3e5a8624580cfade0a2efc37cf1)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/21580465433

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
