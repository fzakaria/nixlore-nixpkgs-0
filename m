From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dbt-common: fix build and use finalAttrs
Date: Thu, 08 Oct 2026 04:37:19 +0000
Message-ID: <571607.c6052350710@nixpkgs.nixlore.dev>
In-Reply-To: <571607@nixpkgs.nixlore.dev>
References: <571607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571607#issuecomment-6052350710
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 571607`
Commit: [`9e2f7e3a10e3656eebeb1d1e4959bd18c7008db7`](https://github.com/NixOS/nixpkgs/commit/9e2f7e3a10e3656eebeb1d1e4959bd18c7008db7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e2f7e3a10e3656eebeb1d1e4959bd18c7008db7..pull/571607/head))
Merge: [`7fd780831db4ac9f532bdfe99c1dcaf0672d19f2`](https://github.com/NixOS/nixpkgs/commit/7fd780831db4ac9f532bdfe99c1dcaf0672d19f2)

Triggered by @MiniHarinn (52773156)
Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/37727757251/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python313Packages.dbt-bigquery
:white_check_mark: 6 packages built:

- python313Packages.dbt-common
- python313Packages.dbt-adapters
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

---
### `aarch64-linux`
:x: 3 packages failed to build:

- python314Packages.dbt-adapters
- python314Packages.dbt-common
- python313Packages.dbt-bigquery
:white_check_mark: 6 packages built:

- python313Packages.dbt-common
- python313Packages.dbt-adapters
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- python313Packages.dbt-bigquery
- python314Packages.dbt-adapters
- python314Packages.dbt-common
:white_check_mark: 6 packages built:

- python313Packages.dbt-adapters
- python313Packages.dbt-common
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake
