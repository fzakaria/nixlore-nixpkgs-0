From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.4 -> 1.37.5
Date: Mon, 02 Nov 2026 01:28:17 +0000
Message-ID: <581979.c6566899216@nixpkgs.nixlore.dev>
In-Reply-To: <581979@nixpkgs.nixlore.dev>
References: <581979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581979#issuecomment-6566899216
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581979 --additional-package vaultwarden.tests`
Commit: `f46314fc5d79090b449713f707de3583f5e9efde`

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

  ✅ 4 packages built:

- vaultwarden (vaultwarden-sqlite)
- vaultwarden-webvault
- vaultwarden-mysql
- vaultwarden-postgresql
