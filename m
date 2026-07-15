From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateutils: migrate to pyproject
Date: Wed, 15 Jul 2026 05:22:16 +0000
Message-ID: <542075.c4977140376@nixpkgs.nixlore.dev>
In-Reply-To: <542075@nixpkgs.nixlore.dev>
References: <542075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542075#issuecomment-4977140376
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 542075`
Commit: [`467e6ca1dffec6529c18447844dd356063fd2ac6`](https://github.com/NixOS/nixpkgs/commit/467e6ca1dffec6529c18447844dd356063fd2ac6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/467e6ca1dffec6529c18447844dd356063fd2ac6..pull/542075/head))
Merge: [`dd23ab865a8a27d3ce792fc3a12b5d129c4557d3`](https://github.com/NixOS/nixpkgs/commit/dd23ab865a8a27d3ce792fc3a12b5d129c4557d3)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/29390485401/attempts/1

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- blink-qt
- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

  :white_check_mark: 36 packages built:

- lasuite-meet
- python313Packages.dateutils
- python313Packages.dbt-semantic-interfaces
- python313Packages.june-analytics-python
- python313Packages.osxphotos
- python313Packages.pytimeparse2
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.thelogrus
- python314Packages.dateutils
- python314Packages.june-analytics-python
- python314Packages.osxphotos
- python314Packages.pytimeparse2
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.thelogrus
- qbit-manage
- sqlite3-to-mysql
- swh
- weevely

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- blink-qt
- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake

  :white_check_mark: 36 packages built:

- lasuite-meet
- python313Packages.dateutils
- python313Packages.dbt-semantic-interfaces
- python313Packages.june-analytics-python
- python313Packages.osxphotos
- python313Packages.pytimeparse2
- python313Packages.swh-auth
- python313Packages.swh-core
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.thelogrus
- python314Packages.dateutils
- python314Packages.june-analytics-python
- python314Packages.osxphotos
- python314Packages.pytimeparse2
- python314Packages.swh-auth
- python314Packages.swh-core
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.thelogrus
- qbit-manage
- sqlite3-to-mysql
- swh
- weevely

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.dbt-bigquery
- python313Packages.dbt-core
- python313Packages.dbt-postgres
- python313Packages.dbt-redshift
- python313Packages.dbt-snowflake
- python313Packages.swh-export
- python314Packages.swh-export
- swh

  :white_check_mark: 26 packages built:

- python313Packages.dateutils
- python313Packages.dbt-semantic-interfaces
- python313Packages.june-analytics-python
- python313Packages.pytimeparse2
- python313Packages.swh-journal
- python313Packages.swh-model
- python313Packages.swh-objstorage
- python313Packages.swh-scanner
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.swh-web-client
- python313Packages.thelogrus
- python314Packages.dateutils
- python314Packages.june-analytics-python
- python314Packages.pytimeparse2
- python314Packages.swh-journal
- python314Packages.swh-model
- python314Packages.swh-objstorage
- python314Packages.swh-scanner
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.swh-web-client
- python314Packages.thelogrus
- qbit-manage
- sqlite3-to-mysql
- weevely
