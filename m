From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Wed, 18 Nov 2026 19:30:46 +0000
Message-ID: <576868.c6989287762@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6989287762
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 576868`
Commit: [`01d1850687e8c12105c3b0d1a6c09d5e3f37044c`](https://github.com/NixOS/nixpkgs/commit/01d1850687e8c12105c3b0d1a6c09d5e3f37044c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01d1850687e8c12105c3b0d1a6c09d5e3f37044c..pull/576868/head))
Merge: [`70a36ad6748415ed99ae6aacaebf0224e87fbbee`](https://github.com/NixOS/nixpkgs/commit/70a36ad6748415ed99ae6aacaebf0224e87fbbee)

Triggered by @mtul0729 (52401682)
Logs: https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/44367146040/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/vhqwpd0jnbjibbzrywap6y73n2n5vsbp-siyuan-3.8.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://mtul.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    mtul.cachix.org-1:WEuapLtfyNPLkcCbwQh3jLxVwEwQNcDXhru9lbuhDlo=
  ' \
  /nix/store/m7jjhvf39qp3nf430kk94xp1h7ddyyn8-siyuan-3.8.10
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- siyuan

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- siyuan
