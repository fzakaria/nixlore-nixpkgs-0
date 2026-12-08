From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] strongswan: 6.1.0 -> 6.2.0
Date: Tue, 08 Dec 2026 01:00:40 +0000
Message-ID: <598895.c7501349256@nixpkgs.nixlore.dev>
In-Reply-To: <598895@nixpkgs.nixlore.dev>
References: <598895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598895#issuecomment-7501349256
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 598895`
Commit: [`c8b4b97d7f1f81cb1d3c5ae6825e7f415738e1da`](https://github.com/NixOS/nixpkgs/commit/c8b4b97d7f1f81cb1d3c5ae6825e7f415738e1da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8b4b97d7f1f81cb1d3c5ae6825e7f415738e1da..pull/598895/head))
Merge: [`c30687bf932b8e3891b4dd47a7af0bd0b0cb3056`](https://github.com/NixOS/nixpkgs/commit/c30687bf932b8e3891b4dd47a7af0bd0b0cb3056)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/47937235648/attempts/7

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 9 packages built:

- kdePackages.plasma-nm
- networkmanager-l2tp
- networkmanager-strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM
- kdePackages.plasma-mobile
- kdePackages.plasma-setup

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 9 packages built:

- kdePackages.plasma-nm
- networkmanager-l2tp
- networkmanager-strongswan
- kdePackages.plasma-mobile
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM
- kdePackages.plasma-setup

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- strongswan
- strongswanTPM
