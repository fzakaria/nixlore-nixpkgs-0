From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openclaw: 2026.5.7 -> 2026.5.12
Date: Tue, 19 May 2026 23:03:39 +0000
Message-ID: <521248.c4492825098@nixpkgs.nixlore.dev>
In-Reply-To: <521248@nixpkgs.nixlore.dev>
References: <521248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521248#issuecomment-4492825098
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521248`
Commit: [`a679006f7e71e6e6d9403c503e6645d9076b13de`](https://github.com/NixOS/nixpkgs/commit/a679006f7e71e6e6d9403c503e6645d9076b13de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a679006f7e71e6e6d9403c503e6645d9076b13de..pull/521248/head))
Merge: [`4dee1895121d4e5ade845c759fa50b1e2be7dc5c`](https://github.com/NixOS/nixpkgs/commit/4dee1895121d4e5ade845c759fa50b1e2be7dc5c)

Logs: https://github.com/0xaio/nixpkgs-review-gha/actions/runs/26129417061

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

  :white_check_mark: 5 packages built:

- openclaw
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
