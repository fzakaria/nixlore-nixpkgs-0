From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbt-semantic-interfaces: allow build on python 3.14
Date: Mon, 02 Nov 2026 22:11:50 +0000
Message-ID: <582417.c6589760469@nixpkgs.nixlore.dev>
In-Reply-To: <582417@nixpkgs.nixlore.dev>
References: <582417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582417#issuecomment-6589760469
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`49eb906`](https://github.com/Defelo/nixpkgs-review-gha/commit/49eb906bd8207a0a80613f963fbd9cc908518754))

Command: `nixpkgs-review pr 582417`
Commit: [`ee68c5c54cc4c470e6da3a13f12289568096e573`](https://github.com/NixOS/nixpkgs/commit/ee68c5c54cc4c470e6da3a13f12289568096e573) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee68c5c54cc4c470e6da3a13f12289568096e573..pull/582417/head))
Merge: [`ec31ff094aa91ddce4148cf6ef4a29cc055fc3d3`](https://github.com/NixOS/nixpkgs/commit/ec31ff094aa91ddce4148cf6ef4a29cc055fc3d3)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/41533044746/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- python313Packages.dbt-redshift
- python314Packages.dbt-redshift
- python314Packages.dbt-snowflake
:white_check_mark: 10 packages built:

- dbt
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-semantic-interfaces
- python313Packages.dbt-bigquery
- python314Packages.dbt-bigquery
- python314Packages.dbt-postgres
- python314Packages.dbt-core
- python314Packages.dbt-semantic-interfaces
- python313Packages.dbt-snowflake

---
### `aarch64-linux`
:x: 3 packages failed to build:

- python313Packages.dbt-redshift
- python314Packages.dbt-redshift
- python314Packages.dbt-snowflake
:white_check_mark: 10 packages built:

- dbt
- python313Packages.dbt-core
- python313Packages.dbt-semantic-interfaces
- python313Packages.dbt-postgres
- python313Packages.dbt-bigquery
- python314Packages.dbt-core
- python314Packages.dbt-bigquery
- python314Packages.dbt-postgres
- python314Packages.dbt-semantic-interfaces
- python313Packages.dbt-snowflake

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 3 packages failed to build:

- python313Packages.dbt-redshift
- python314Packages.dbt-redshift
- python314Packages.dbt-snowflake
:white_check_mark: 10 packages built:

- dbt
- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-semantic-interfaces
- python313Packages.dbt-snowflake
- python314Packages.dbt-bigquery
- python314Packages.dbt-core
- python314Packages.dbt-postgres
- python314Packages.dbt-semantic-interfaces
