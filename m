From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Tue, 19 May 2026 18:11:29 +0000
Message-ID: <521248.c4490673174@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4490673174
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521248`
Commit: [`7d546706cd04c0b43a4da05b04dff03548049378`](https://github.com/NixOS/nixpkgs/commit/7d546706cd04c0b43a4da05b04dff03548049378) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d546706cd04c0b43a4da05b04dff03548049378..pull/521248/head))
Merge: [`25297765051bfdc284dbd5bb7322b425bb6a8284`](https://github.com/NixOS/nixpkgs/commit/25297765051bfdc284dbd5bb7322b425bb6a8284)

Logs: https://github.com/0xaio/nixpkgs-review-gha/actions/runs/26114725213

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- openclaw
- pnpm-fixup-state-db
- rolldown
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openclaw

  :white_check_mark: 4 packages built:

- pnpm-fixup-state-db
- rolldown
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- openclaw
- tests.pnpm.pnpm_11

  :white_check_mark: 3 packages built:

- pnpm-fixup-state-db
- rolldown
- tests.pnpm.pnpm-fixup-state-db

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openclaw

  :white_check_mark: 4 packages built:

- pnpm-fixup-state-db
- rolldown
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm_11
