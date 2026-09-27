From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: allow third-party output plugins in tests
Date: Sun, 27 Sep 2026 11:51:17 +0000
Message-ID: <566397.c5855573325@nixpkgs.nixlore.dev>
In-Reply-To: <566397@nixpkgs.nixlore.dev>
References: <566397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566397#issuecomment-5855573325
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566397 --package nixosTests.postgresql.wal2json.postgresql_18 --package nixosTests.postgresql.wal2json.postgresql_19 --package nixosTests.postgresql.wal2json.postgresql_15 --package nixosTests.postgresql.wal2json.postgresql_14 --package postgresql16Packages.pg_squeeze.tests.extension --package postgresql14Packages.pg_squeeze.tests.extension --package nixosTests.postgresql.wal2json.postgresql_17 --package postgresql15Packages.pg_squeeze.tests.extension --package postgresql19Packages.pg_squeeze.tests.extension --package postgresql17Packages.pg_squeeze.tests.extension --package postgresql18Packages.pg_squeeze.tests.extension --package nixosTests.postgresql.wal2json.postgresql_16`
Commit: `9d5173db3134f69bb98dd158e12ed8a921262313`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.postgresql.wal2json.postgresql_19

  :white_check_mark: 5 tests built:

- nixosTests.postgresql.wal2json.postgresql_14
- nixosTests.postgresql.wal2json.postgresql_15
- nixosTests.postgresql.wal2json.postgresql_16
- nixosTests.postgresql.wal2json.postgresql_17
- nixosTests.postgresql.wal2json.postgresql_18

  :white_check_mark: 6 packages built:

- postgresql14Packages.pg_squeeze.tests.extension
- postgresql15Packages.pg_squeeze.tests.extension
- postgresql16Packages.pg_squeeze.tests.extension
- postgresql17Packages.pg_squeeze.tests.extension
- postgresql18Packages.pg_squeeze.tests.extension
- postgresql19Packages.pg_squeeze.tests.extension

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.postgresql.wal2json.postgresql_19

  :white_check_mark: 5 tests built:

- nixosTests.postgresql.wal2json.postgresql_14
- nixosTests.postgresql.wal2json.postgresql_15
- nixosTests.postgresql.wal2json.postgresql_16
- nixosTests.postgresql.wal2json.postgresql_17
- nixosTests.postgresql.wal2json.postgresql_18

  :white_check_mark: 6 packages built:

- postgresql14Packages.pg_squeeze.tests.extension
- postgresql15Packages.pg_squeeze.tests.extension
- postgresql16Packages.pg_squeeze.tests.extension
- postgresql17Packages.pg_squeeze.tests.extension
- postgresql18Packages.pg_squeeze.tests.extension
- postgresql19Packages.pg_squeeze.tests.extension
