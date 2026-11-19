From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgactive: 2.1.9 -> 2.1.10
Date: Thu, 19 Nov 2026 19:24:24 +0000
Message-ID: <590554.c7019770147@nixpkgs.nixlore.dev>
In-Reply-To: <590554@nixpkgs.nixlore.dev>
References: <590554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590554#issuecomment-7019770147
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590554 --tests`
Commit: `c4d6c212c8595ab526643385e296cd6814aed10b`

---
### `x86_64-linux`

  ✅ 5 tests built:

- postgresql16Packages.pgactive.tests.extension
- postgresql17Packages.pgactive.tests.extension
- postgresql19Packages.pgactive.tests.extension
- postgresqlPackages.pgactive.tests.extension (postgresql18Packages.pgactive.tests.extension)
- postgresql15Packages.pgactive.tests.extension

  ✅ 5 packages built:

- postgresql17Packages.pgactive
- postgresql16Packages.pgactive
- postgresql19Packages.pgactive
- postgresql15Packages.pgactive
- postgresqlPackages.pgactive (postgresql18Packages.pgactive)

---
### `aarch64-linux`

  ✅ 5 tests built:

- postgresql15Packages.pgactive.tests.extension
- postgresql16Packages.pgactive.tests.extension
- postgresqlPackages.pgactive.tests.extension (postgresql18Packages.pgactive.tests.extension)
- postgresql17Packages.pgactive.tests.extension
- postgresql19Packages.pgactive.tests.extension

  ✅ 5 packages built:

- postgresql15Packages.pgactive
- postgresql16Packages.pgactive
- postgresqlPackages.pgactive (postgresql18Packages.pgactive)
- postgresql17Packages.pgactive
- postgresql19Packages.pgactive

---
### `aarch64-darwin`

  ⏩ 6 packages marked as broken and skipped:

- postgresql15Packages.pgactive.tests.extension
- postgresql17Packages.pgactive.tests.extension
- postgresql16Packages.pgactive.tests.extension
- postgresql18Packages.pgactive.tests.extension
- postgresql19Packages.pgactive.tests.extension
- postgresqlPackages.pgactive.tests.extension

  ✅ 5 packages built:

- postgresqlPackages.pgactive (postgresql18Packages.pgactive)
- postgresql15Packages.pgactive
- postgresql19Packages.pgactive
- postgresql16Packages.pgactive
- postgresql17Packages.pgactive
