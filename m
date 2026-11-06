From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.05] vaultwarden: 1.37.4 -> 1.37.5
Date: Fri, 06 Nov 2026 18:30:28 +0000
Message-ID: <583905.c6692359872@nixpkgs.nixlore.dev>
In-Reply-To: <583905@nixpkgs.nixlore.dev>
References: <583905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583905#issuecomment-6692359872
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583905 --additional-package vaultwarden.tests`
Commit: `584044126cc400fc1417fb74e9452db93e0ee63b`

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

  ✅ 4 packages built:

- vaultwarden (vaultwarden-sqlite)
- vaultwarden-postgresql
- vaultwarden-mysql
- vaultwarden-webvault
