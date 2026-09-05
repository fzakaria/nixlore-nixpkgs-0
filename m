From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orioledb: 1.8-beta16 -> 1.9-beta17
Date: Sat, 05 Sep 2026 15:18:48 +0000
Message-ID: <560226.c5552766912@nixpkgs.nixlore.dev>
In-Reply-To: <560226@nixpkgs.nixlore.dev>
References: <560226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560226#issuecomment-5552766912
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560226 --additional-package orioledb.tests`
Commit: `9104a7dc0db81894f3107c9128a02a6292f1eed9`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- orioledb
- orioledb.tests.pkg-config
- orioledb.tests.postgresql-jit
- orioledb.tests.postgresql-replication
- orioledb.tests.postgresql-tls-client-cert
- orioledb.tests.postgresql-wal-receiver
- orioledb.tests.postgresql.postgresql
- orioledb.tests.postgresql.postgresql-backup-all
- orioledb.tests.postgresql.postgresql-clauses

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- orioledb
- orioledb.tests.pkg-config
- orioledb.tests.postgresql-jit
- orioledb.tests.postgresql-replication
- orioledb.tests.postgresql-tls-client-cert
- orioledb.tests.postgresql-wal-receiver
- orioledb.tests.postgresql.postgresql
- orioledb.tests.postgresql.postgresql-backup-all
- orioledb.tests.postgresql.postgresql-clauses

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- orioledb.tests.postgresql-jit
- orioledb.tests.postgresql-replication
- orioledb.tests.postgresql-tls-client-cert
- orioledb.tests.postgresql-wal-receiver
- orioledb.tests.postgresql.postgresql
- orioledb.tests.postgresql.postgresql-backup-all
- orioledb.tests.postgresql.postgresql-clauses

  :white_check_mark: 2 packages built:

- orioledb
- orioledb.tests.pkg-config
