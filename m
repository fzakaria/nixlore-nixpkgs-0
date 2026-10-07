From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vaultwarden: 1.37.3 -> 1.37.4
Date: Wed, 07 Oct 2026 03:17:10 +0000
Message-ID: <570995.c6030174117@nixpkgs.nixlore.dev>
In-Reply-To: <570995@nixpkgs.nixlore.dev>
References: <570995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570995#issuecomment-6030174117
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570995 --additional-package vaultwarden.tests`
Commit: `1b435de507a78b6621a64dabaea13ed041f9b729`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 4 tests built:

- vaultwarden.tests.sqlite-backup
- vaultwarden.tests.mysql
- vaultwarden.tests.postgresql
- vaultwarden.tests.sqlite

  ✅ 3 packages built:

- vaultwarden (vaultwarden-sqlite)
- vaultwarden-mysql
- vaultwarden-postgresql
