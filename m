From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.daff: migrate to pyproject
Date: Mon, 07 Sep 2026 12:38:50 +0000
Message-ID: <560868.c5570757465@nixpkgs.nixlore.dev>
In-Reply-To: <560868@nixpkgs.nixlore.dev>
References: <560868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560868#issuecomment-5570757465
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 560868`
Commit: [`c17a8b3102d477e48f50cc0debdc2f71a53bf350`](https://github.com/NixOS/nixpkgs/commit/c17a8b3102d477e48f50cc0debdc2f71a53bf350) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c17a8b3102d477e48f50cc0debdc2f71a53bf350..pull/560868/head))
Merge: [`44321a175b1128c7a48c6027302e4cfdf776cc7f`](https://github.com/NixOS/nixpkgs/commit/44321a175b1128c7a48c6027302e4cfdf776cc7f)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/34120079183/attempts/1

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

  :white_check_mark: 2 packages built:

- python313Packages.daff
- python314Packages.daff

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

  :white_check_mark: 2 packages built:

- python313Packages.daff
- python314Packages.daff

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

  :white_check_mark: 2 packages built:

- python313Packages.daff
- python314Packages.daff
