From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: remove conditionals for Nix < 2.18
Date: Tue, 12 Aug 2025 10:46:04 +0000
Message-ID: <433056.c3178792862@nixpkgs.nixlore.dev>
In-Reply-To: <433056@nixpkgs.nixlore.dev>
References: <433056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433056#issuecomment-3178792862
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433056`
Commit: `febce22a822edc44fc7c22f0115bb6ea12b9b2e6`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `x86_64-darwin`

  :white_check_mark: 2 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
