From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden: 1.37.2 -> 1.37.3
Date: Sun, 13 Sep 2026 22:50:09 +0000
Message-ID: <563020.c5656718244@nixpkgs.nixlore.dev>
In-Reply-To: <563020@nixpkgs.nixlore.dev>
References: <563020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563020#issuecomment-5656718244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563020 --additional-package vaultwarden.tests`
Commit: `ed5eb5a8a043796440261e571f746d4e89096e59`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 4 tests built:

- vaultwarden.tests.sqlite-backup
- vaultwarden.tests.mysql
- vaultwarden.tests.sqlite
- vaultwarden.tests.postgresql

  ✅ 3 packages built:

- vaultwarden (vaultwarden-sqlite)
- vaultwarden-postgresql
- vaultwarden-mysql
