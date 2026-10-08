From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dbt-common: fix build and use finalAttrs
Date: Thu, 08 Oct 2026 04:59:18 +0000
Message-ID: <571607.c6052631598@nixpkgs.nixlore.dev>
In-Reply-To: <571607@nixpkgs.nixlore.dev>
References: <571607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571607#issuecomment-6052631598
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 571607`
Commit: [`3f7879704b38f8b5ec8ffef584c2b0d19d5bb214`](https://github.com/NixOS/nixpkgs/commit/3f7879704b38f8b5ec8ffef584c2b0d19d5bb214) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f7879704b38f8b5ec8ffef584c2b0d19d5bb214..pull/571607/head))
Merge: [`224fa92430d1cca80b36804998e47e3e53145739`](https://github.com/NixOS/nixpkgs/commit/224fa92430d1cca80b36804998e47e3e53145739)

Triggered by @MiniHarinn (52773156)
Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/37729596847/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- python313Packages.dbt-bigquery
:white_check_mark: 8 packages built:

- python313Packages.dbt-common
- python313Packages.dbt-adapters
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python313Packages.dbt-snowflake

---
### `aarch64-linux`
:x: 1 package failed to build:

- python313Packages.dbt-bigquery
:white_check_mark: 8 packages built:

- python313Packages.dbt-common
- python313Packages.dbt-adapters
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python313Packages.dbt-snowflake

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- python313Packages.dbt-bigquery
:white_check_mark: 8 packages built:

- python313Packages.dbt-adapters
- python313Packages.dbt-common
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake
- python314Packages.dbt-adapters
- python314Packages.dbt-common
