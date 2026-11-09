From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/filesender: re-introduce
Date: Mon, 09 Nov 2026 05:55:31 +0000
Message-ID: <583660.c6733347252@nixpkgs.nixlore.dev>
In-Reply-To: <583660@nixpkgs.nixlore.dev>
References: <583660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583660#issuecomment-6733347252
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 583660 -a filesender.tests`
Commit: [`1d3a534ee407bb3c5a14f27be32ec43dbfd67868`](https://github.com/NixOS/nixpkgs/commit/1d3a534ee407bb3c5a14f27be32ec43dbfd67868) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d3a534ee407bb3c5a14f27be32ec43dbfd67868..pull/583660/head))
Merge: [`51a7f2b0e24a1a176715bbae995335ebcab18ac6`](https://github.com/NixOS/nixpkgs/commit/51a7f2b0e24a1a176715bbae995335ebcab18ac6)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/42568593107/attempts/4

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- filesender
- filesender.tests.filesender.auth-fake
- filesender.tests.filesender.auth-oidc

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- filesender
- filesender.tests.filesender.auth-fake
- filesender.tests.filesender.auth-oidc
