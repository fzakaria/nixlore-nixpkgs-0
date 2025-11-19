From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/rosetta: Perserve ArgvZero to fix python virtualenv creation
Date: Wed, 19 Nov 2025 07:11:18 +0000
Message-ID: <463106.c3551134494@nixpkgs.nixlore.dev>
In-Reply-To: <463106@nixpkgs.nixlore.dev>
References: <463106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463106#issuecomment-3551134494
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix-Review spits this out, not quite sure if this is actually helpful to judge this works:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463106`
Commit: `f5eb10b52cc8f54e1970176e26d2e6627bd240ca`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
