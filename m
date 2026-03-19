From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piday25: 0-unstable-2026-03-18 -> 0-unstable-2026-03-19
Date: Thu, 19 Mar 2026 19:18:16 +0000
Message-ID: <501391.c4092713489@nixpkgs.nixlore.dev>
In-Reply-To: <501391@nixpkgs.nixlore.dev>
References: <501391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501391#issuecomment-4092713489
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501391`
Commit: [`2a9e33253028f9233b407bdfd34e2cc8c51788d6`](https://github.com/NixOS/nixpkgs/commit/2a9e33253028f9233b407bdfd34e2cc8c51788d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a9e33253028f9233b407bdfd34e2cc8c51788d6..pull/501391/head))
Merge: [`c254d605c43353084f58e3bc1e04969f6010d7c0`](https://github.com/NixOS/nixpkgs/commit/c254d605c43353084f58e3bc1e04969f6010d7c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23312352864

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501391-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qil9szcw73w47vs5hrxb3dwn43qqkjkf-piday25-0-unstable-2026-03-19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501391-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qwnvbh8mamb2smrfwacrbs6zjpgw2piv-piday25-0-unstable-2026-03-19
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501391-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h581s0lm7acaqn0ivv43zq07y8v5c6jg-piday25-0-unstable-2026-03-19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501391-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14q0cxkmizrbl1xxdlc79kwvh5jp3b0z-piday25-0-unstable-2026-03-19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- piday25

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- piday25

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- piday25

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- piday25
