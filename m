From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.{client,server}: enable strictDeps, structuredAttrs, use gitMinimal
Date: Sat, 05 Dec 2026 19:20:20 +0000
Message-ID: <598061.c7443903380@nixpkgs.nixlore.dev>
In-Reply-To: <598061@nixpkgs.nixlore.dev>
References: <598061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598061#issuecomment-7443903380
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598061 --package mariadb_118.server --package mariadb_1011.client --package mariadb_1011.server --package mariadb.client.tests --package mariadb_114.client --package mariadb_114.server --package mariadb_118.client`
Commit: `44f3ff5242d307f0b24dd7e2877a3ed6eb5f8d97`

---
### `x86_64-linux`

  ✅ 5 tests built:

- mariadb.client.tests.mysql
- mariadb.client.tests.mysql-autobackup
- mariadb.client.tests.mysql-backup
- mariadb.client.tests.mysql-replication
- mariadb.client.tests.mariadb-galera-rsync

  ✅ 6 packages built:

- mariadb_1011.client
- mariadb_114.client
- mariadb_114.server
- mariadb_118.client
- mariadb_118.server
- mariadb_1011.server
