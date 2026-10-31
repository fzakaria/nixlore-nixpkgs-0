From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypipe: 0.11.0 -> 0.11.3
Date: Sat, 31 Oct 2026 05:32:39 +0000
Message-ID: <553529.c6539601141@nixpkgs.nixlore.dev>
In-Reply-To: <553529@nixpkgs.nixlore.dev>
References: <553529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553529#issuecomment-6539601141
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 553529`
Commit: [`c51d499b2c91d0aa643f74200dd087f76bbc31e6`](https://github.com/NixOS/nixpkgs/commit/c51d499b2c91d0aa643f74200dd087f76bbc31e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c51d499b2c91d0aa643f74200dd087f76bbc31e6..pull/553529/head))
Merge: [`4cbd7a5ce980b71d767a1076ae779c357d16a190`](https://github.com/NixOS/nixpkgs/commit/4cbd7a5ce980b71d767a1076ae779c357d16a190)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41172806576/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xd2r1dwxv76d2lfgxci2giar3pw0m5g2-waypipe-0.11.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9k3a0i9gy3dszmvh8i3nyrm2q07v2jj8-waypipe-0.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- waypipe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- waypipe
