From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strongswan: 6.0.7 -> 6.1.0
Date: Tue, 08 Sep 2026 23:55:00 +0000
Message-ID: <560892.c5593581311@nixpkgs.nixlore.dev>
In-Reply-To: <560892@nixpkgs.nixlore.dev>
References: <560892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560892#issuecomment-5593581311
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 560892`
Commit: [`4fd3acb4f816dd419da2ff799932b83db1340294`](https://github.com/NixOS/nixpkgs/commit/4fd3acb4f816dd419da2ff799932b83db1340294) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fd3acb4f816dd419da2ff799932b83db1340294..pull/560892/head))
Merge: [`8b16b535f61f22c9a553a02ac1accb6abe00dfec`](https://github.com/NixOS/nixpkgs/commit/8b16b535f61f22c9a553a02ac1accb6abe00dfec)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/34289985863/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 9 packages built:

- kdePackages.plasma-mobile
- kdePackages.plasma-nm
- kdePackages.plasma-setup
- networkmanager-l2tp
- networkmanager-strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 9 packages built:

- kdePackages.plasma-mobile
- kdePackages.plasma-nm
- kdePackages.plasma-setup
- networkmanager-l2tp
- networkmanager-strongswan
- strongswan
- strongswanNM
- strongswanTNC
- strongswanTPM

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- strongswan
- strongswanTPM
