From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.timescaledb-apache: 2.30.2 -> 2.31.0
Date: Tue, 20 Oct 2026 22:20:48 +0000
Message-ID: <576539.c6303072474@nixpkgs.nixlore.dev>
In-Reply-To: <576539@nixpkgs.nixlore.dev>
References: <576539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576539#issuecomment-6303072474
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576539 --tests`
Commit: `6a8f9fa8517d251e1a093f8ebbf1480154bbe632`

---
### `x86_64-linux`

  ✅ 6 tests built:

- postgresql17Packages.timescaledb.tests.extension
- postgresql16Packages.timescaledb-apache.tests.extension
- postgresql16Packages.timescaledb.tests.extension
- postgresql17Packages.timescaledb-apache.tests.extension
- postgresqlPackages.timescaledb-apache.tests.extension (postgresql18Packages.timescaledb-apache.tests.extension)
- postgresqlPackages.timescaledb.tests.extension (postgresql18Packages.timescaledb.tests.extension)

  ✅ 6 packages built:

- postgresql16Packages.timescaledb
- postgresql16Packages.timescaledb-apache
- postgresql17Packages.timescaledb-apache
- postgresqlPackages.timescaledb (postgresql18Packages.timescaledb)
- postgresqlPackages.timescaledb-apache (postgresql18Packages.timescaledb-apache)
- postgresql17Packages.timescaledb
