From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] tests.pnpm: fix hashes
Date: Tue, 03 Nov 2026 11:41:26 +0000
Message-ID: <582645.c6602862490@nixpkgs.nixlore.dev>
In-Reply-To: <582645@nixpkgs.nixlore.dev>
References: <582645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582645#issuecomment-6602862490
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`08d322f`](https://github.com/Defelo/nixpkgs-review-gha/commit/08d322f98af5676447217afe674f81cc5fe18627))

Command: `nixpkgs-review pr 582645 --tests -a tests.pnpm`
Commit: [`3e69b07a5a8db45c0b7d3675685388acfaad0ef9`](https://github.com/NixOS/nixpkgs/commit/3e69b07a5a8db45c0b7d3675685388acfaad0ef9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e69b07a5a8db45c0b7d3675685388acfaad0ef9..pull/582645/head))
Merge: [`232050fa47fe168fcbea773be924b6ef5d46db6c`](https://github.com/NixOS/nixpkgs/commit/232050fa47fe168fcbea773be924b6ef5d46db6c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/41628339644/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on release-26.05):

- tests.pnpm.pnpm_12_v4

  :white_check_mark: 8 packages built:

- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on release-26.05):

- tests.pnpm.pnpm_12_v4

  :white_check_mark: 8 packages built:

- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
