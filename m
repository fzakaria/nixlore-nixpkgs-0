From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidplayfp: 3.2.1 -> 3.2.2
Date: Mon, 19 Oct 2026 23:01:07 +0000
Message-ID: <575514.c6279233720@nixpkgs.nixlore.dev>
In-Reply-To: <575514@nixpkgs.nixlore.dev>
References: <575514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575514#issuecomment-6279233720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575514`
Commit: [`5f4eb7b621e3e43aae579065c0baae6490c7f59d`](https://github.com/NixOS/nixpkgs/commit/5f4eb7b621e3e43aae579065c0baae6490c7f59d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f4eb7b621e3e43aae579065c0baae6490c7f59d..pull/575514/head))
Merge: [`21b89c62445138bb271b8729b96adc883729c697`](https://github.com/NixOS/nixpkgs/commit/21b89c62445138bb271b8729b96adc883729c697)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39337799085/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n4zpzwzqg11b6qkkax8v03zmxjzd68ys-sidplayfp-3.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwy0ynhjsj0xvlq0mnx6b645vas14jng-sidplayfp-3.2.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk9k9z74k4hlrpamlkkx3fl4ap1k6dcs-sidplayfp-3.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sidplayfp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sidplayfp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sidplayfp
