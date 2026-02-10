From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: minor version updates
Date: Tue, 10 Feb 2026 10:20:36 +0000
Message-ID: <489018.c3876707259@nixpkgs.nixlore.dev>
In-Reply-To: <489018@nixpkgs.nixlore.dev>
References: <489018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489018#issuecomment-3876707259
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489018 --package postgresql_14.tests --package postgresql_18.tests --package postgresql_15.tests --package postgresql_17.tests --package postgresql_16.tests`
Commit: `83d1ab0a17dfa2af611646b6ccf0fb5c1c6161d8`

---
### `x86_64-linux`

  :white_check_mark: 40 packages built:

- postgresql_14.tests.pkg-config
- postgresql_14.tests.postgresql-jit
- postgresql_14.tests.postgresql-replication
- postgresql_14.tests.postgresql-tls-client-cert
- postgresql_14.tests.postgresql-wal-receiver
- postgresql_14.tests.postgresql.postgresql
- postgresql_14.tests.postgresql.postgresql-backup-all
- postgresql_14.tests.postgresql.postgresql-clauses
- postgresql_15.tests.pkg-config
- postgresql_15.tests.postgresql-jit
- postgresql_15.tests.postgresql-replication
- postgresql_15.tests.postgresql-tls-client-cert
- postgresql_15.tests.postgresql-wal-receiver
- postgresql_15.tests.postgresql.postgresql
- postgresql_15.tests.postgresql.postgresql-backup-all
- postgresql_15.tests.postgresql.postgresql-clauses
- postgresql_16.tests.pkg-config
- postgresql_16.tests.postgresql-jit
- postgresql_16.tests.postgresql-replication
- postgresql_16.tests.postgresql-tls-client-cert
- postgresql_16.tests.postgresql-wal-receiver
- postgresql_16.tests.postgresql.postgresql
- postgresql_16.tests.postgresql.postgresql-backup-all
- postgresql_16.tests.postgresql.postgresql-clauses
- postgresql_17.tests.pkg-config
- postgresql_17.tests.postgresql-jit
- postgresql_17.tests.postgresql-replication
- postgresql_17.tests.postgresql-tls-client-cert
- postgresql_17.tests.postgresql-wal-receiver
- postgresql_17.tests.postgresql.postgresql
- postgresql_17.tests.postgresql.postgresql-backup-all
- postgresql_17.tests.postgresql.postgresql-clauses
- postgresql_18.tests.pkg-config
- postgresql_18.tests.postgresql-jit
- postgresql_18.tests.postgresql-replication
- postgresql_18.tests.postgresql-tls-client-cert
- postgresql_18.tests.postgresql-wal-receiver
- postgresql_18.tests.postgresql.postgresql
- postgresql_18.tests.postgresql.postgresql-backup-all
- postgresql_18.tests.postgresql.postgresql-clauses

---
### `aarch64-linux`

  :white_check_mark: 40 packages built:

- postgresql_14.tests.pkg-config
- postgresql_14.tests.postgresql-jit
- postgresql_14.tests.postgresql-replication
- postgresql_14.tests.postgresql-tls-client-cert
- postgresql_14.tests.postgresql-wal-receiver
- postgresql_14.tests.postgresql.postgresql
- postgresql_14.tests.postgresql.postgresql-backup-all
- postgresql_14.tests.postgresql.postgresql-clauses
- postgresql_15.tests.pkg-config
- postgresql_15.tests.postgresql-jit
- postgresql_15.tests.postgresql-replication
- postgresql_15.tests.postgresql-tls-client-cert
- postgresql_15.tests.postgresql-wal-receiver
- postgresql_15.tests.postgresql.postgresql
- postgresql_15.tests.postgresql.postgresql-backup-all
- postgresql_15.tests.postgresql.postgresql-clauses
- postgresql_16.tests.pkg-config
- postgresql_16.tests.postgresql-jit
- postgresql_16.tests.postgresql-replication
- postgresql_16.tests.postgresql-tls-client-cert
- postgresql_16.tests.postgresql-wal-receiver
- postgresql_16.tests.postgresql.postgresql
- postgresql_16.tests.postgresql.postgresql-backup-all
- postgresql_16.tests.postgresql.postgresql-clauses
- postgresql_17.tests.pkg-config
- postgresql_17.tests.postgresql-jit
- postgresql_17.tests.postgresql-replication
- postgresql_17.tests.postgresql-tls-client-cert
- postgresql_17.tests.postgresql-wal-receiver
- postgresql_17.tests.postgresql.postgresql
- postgresql_17.tests.postgresql.postgresql-backup-all
- postgresql_17.tests.postgresql.postgresql-clauses
- postgresql_18.tests.pkg-config
- postgresql_18.tests.postgresql-jit
- postgresql_18.tests.postgresql-replication
- postgresql_18.tests.postgresql-tls-client-cert
- postgresql_18.tests.postgresql-wal-receiver
- postgresql_18.tests.postgresql.postgresql
- postgresql_18.tests.postgresql.postgresql-backup-all
- postgresql_18.tests.postgresql.postgresql-clauses

---
### `x86_64-darwin`

  :x: 25 packages failed to build:

- postgresql_14.tests.postgresql-jit
- postgresql_14.tests.postgresql-replication
- postgresql_14.tests.postgresql-tls-client-cert
- postgresql_14.tests.postgresql-wal-receiver
- postgresql_14.tests.postgresql.postgresql-clauses
- postgresql_15.tests.postgresql-jit
- postgresql_15.tests.postgresql-replication
- postgresql_15.tests.postgresql-tls-client-cert
- postgresql_15.tests.postgresql-wal-receiver
- postgresql_15.tests.postgresql.postgresql-clauses
- postgresql_16.tests.postgresql-jit
- postgresql_16.tests.postgresql-replication
- postgresql_16.tests.postgresql-tls-client-cert
- postgresql_16.tests.postgresql-wal-receiver
- postgresql_16.tests.postgresql.postgresql-clauses
- postgresql_17.tests.postgresql-jit
- postgresql_17.tests.postgresql-replication
- postgresql_17.tests.postgresql-tls-client-cert
- postgresql_17.tests.postgresql-wal-receiver
- postgresql_17.tests.postgresql.postgresql-clauses
- postgresql_18.tests.postgresql-jit
- postgresql_18.tests.postgresql-replication
- postgresql_18.tests.postgresql-tls-client-cert
- postgresql_18.tests.postgresql-wal-receiver
- postgresql_18.tests.postgresql.postgresql-clauses

  :white_check_mark: 5 packages built:

- postgresql_14.tests.pkg-config
- postgresql_15.tests.pkg-config
- postgresql_16.tests.pkg-config
- postgresql_17.tests.pkg-config
- postgresql_18.tests.pkg-config

---
### `aarch64-darwin`

  :x: 25 packages failed to build:

- postgresql_14.tests.postgresql-jit
- postgresql_14.tests.postgresql-replication
- postgresql_14.tests.postgresql-tls-client-cert
- postgresql_14.tests.postgresql-wal-receiver
- postgresql_14.tests.postgresql.postgresql-clauses
- postgresql_15.tests.postgresql-jit
- postgresql_15.tests.postgresql-replication
- postgresql_15.tests.postgresql-tls-client-cert
- postgresql_15.tests.postgresql-wal-receiver
- postgresql_15.tests.postgresql.postgresql-clauses
- postgresql_16.tests.postgresql-jit
- postgresql_16.tests.postgresql-replication
- postgresql_16.tests.postgresql-tls-client-cert
- postgresql_16.tests.postgresql-wal-receiver
- postgresql_16.tests.postgresql.postgresql-clauses
- postgresql_17.tests.postgresql-jit
- postgresql_17.tests.postgresql-replication
- postgresql_17.tests.postgresql-tls-client-cert
- postgresql_17.tests.postgresql-wal-receiver
- postgresql_17.tests.postgresql.postgresql-clauses
- postgresql_18.tests.postgresql-jit
- postgresql_18.tests.postgresql-replication
- postgresql_18.tests.postgresql-tls-client-cert
- postgresql_18.tests.postgresql-wal-receiver
- postgresql_18.tests.postgresql.postgresql-clauses

  :white_check_mark: 5 packages built:

- postgresql_14.tests.pkg-config
- postgresql_15.tests.pkg-config
- postgresql_16.tests.pkg-config
- postgresql_17.tests.pkg-config
- postgresql_18.tests.pkg-config

---

These NixOS tests are not expected to pass on darwin, I believe, so LGTM.
