From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tellico: 4.2 -> 4.2.1
Date: Wed, 08 Jul 2026 15:12:33 +0000
Message-ID: <538281.c4916281833@nixpkgs.nixlore.dev>
In-Reply-To: <538281@nixpkgs.nixlore.dev>
References: <538281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538281#issuecomment-4916281833
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 538281`
Commit: [`680beacb5216656c90222af587979611a72924d2`](https://github.com/NixOS/nixpkgs/commit/680beacb5216656c90222af587979611a72924d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/680beacb5216656c90222af587979611a72924d2..pull/538281/head))
Merge: [`ff47dd1efda4238a83cc1c51bf61a00c6bf9b802`](https://github.com/NixOS/nixpkgs/commit/ff47dd1efda4238a83cc1c51bf61a00c6bf9b802)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28952656273/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f7942y6a84qfam1sxxbscnw57fy0swxs-tellico-4.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/97212xpz1fwlqxl6g1qpmscgmi89w555-tellico-4.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tellico

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- tellico
