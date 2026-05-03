From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.35.8 -> 1.36.0
Date: Sun, 03 May 2026 15:35:22 +0000
Message-ID: <516109.c4366528099@nixpkgs.nixlore.dev>
In-Reply-To: <516109@nixpkgs.nixlore.dev>
References: <516109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516109#issuecomment-4366528099
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516109 --additional-package vaultwarden.tests`
Commit: `9711ace54523b15f791c4d60c6a4ae4981688088`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- vaultwarden (vaultwarden-sqlite)
- vaultwarden-mysql
- vaultwarden-postgresql
- vaultwarden-webvault
- vaultwarden.tests.mysql
- vaultwarden.tests.postgresql
- vaultwarden.tests.sqlite
- vaultwarden.tests.sqlite-backup
