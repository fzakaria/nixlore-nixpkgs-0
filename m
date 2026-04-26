From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/linkwarden: depend on postgresql.target instead of .service
Date: Sun, 26 Apr 2026 01:17:22 +0000
Message-ID: <503909.c4320976801@nixpkgs.nixlore.dev>
In-Reply-To: <503909@nixpkgs.nixlore.dev>
References: <503909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503909#issuecomment-4320976801
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 503909 --additional-package nixosTests.linkwarden`
Commit: `30703173b2c558717cc64360b7eddd213acb12af`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.linkwarden

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- nixosTests.linkwarden

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
