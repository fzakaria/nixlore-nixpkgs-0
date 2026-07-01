From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql84: 8.4.9 -> 8.4.10
Date: Wed, 01 Jul 2026 07:23:13 +0000
Message-ID: <533954.c4851438328@nixpkgs.nixlore.dev>
In-Reply-To: <533954@nixpkgs.nixlore.dev>
References: <533954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533954#issuecomment-4851438328
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 533954`
Commit: [`d528156e993c28b0c24d5079628e2d0ea2d9b5ed`](https://github.com/NixOS/nixpkgs/commit/d528156e993c28b0c24d5079628e2d0ea2d9b5ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d528156e993c28b0c24d5079628e2d0ea2d9b5ed..pull/533954/head))
Merge: [`531977990ea97da9eac4c724ac6f5cb85f712f68`](https://github.com/NixOS/nixpkgs/commit/531977990ea97da9eac4c724ac6f5cb85f712f68)

Logs: https://github.com/Uzlkav/nixpkgs-review-gha/actions/runs/28494948995/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.mysql-connector
- python314Packages.mysql-connector

  :x: 1 package failed to build:

- vep

  :white_check_mark: 20 packages built:

- exim
- libmysqlconnectorcpp
- longview
- mylvmbackup
- mysql-workbench
- mysql84
- opendmarc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- sqitchMysql
- sqlit-tui
- sqlite3-to-mysql
- sympa
- zoneminder

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.mysql-connector
- python314Packages.mysql-connector

  :x: 1 package failed to build:

- vep

  :white_check_mark: 19 packages built:

- exim
- libmysqlconnectorcpp
- mylvmbackup
- mysql-workbench
- mysql84
- opendmarc
- percona-toolkit
- percona-xtrabackup (percona-xtrabackup_8_4)
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- sqitchMysql
- sqlit-tui
- sqlite3-to-mysql
- sympa
- zoneminder

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.mysql-connector
- python314Packages.mysql-connector

  :white_check_mark: 12 packages built:

- libmysqlconnectorcpp
- mysql84
- opendmarc
- percona-toolkit
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- sqitchMysql
- sympa

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- python313Packages.mysql-connector
- python314Packages.mysql-connector

  :white_check_mark: 14 packages built:

- libmysqlconnectorcpp
- mysql84
- opendmarc
- percona-toolkit
- perlPackages.DBDmysql (perl5Packages.DBDmysql)
- perlPackages.MinionBackendmysql (perl5Packages.MinionBackendmysql)
- perlPackages.Mojomysql (perl5Packages.Mojomysql)
- perlPackages.PerconaToolkit (perl5Packages.PerconaToolkit)
- perlPackages.Testmysqld (perl5Packages.Testmysqld)
- perlPackages.maatkit (perl5Packages.maatkit)
- sqitchMysql
- sqlit-tui
- sqlite3-to-mysql
- sympa
