From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2026.1.0-unstable-2026-09-21 -> 2026.1.0-unstable-2026-10-24
Date: Fri, 30 Oct 2026 12:21:49 +0000
Message-ID: <578794.c6522730323@nixpkgs.nixlore.dev>
In-Reply-To: <578794@nixpkgs.nixlore.dev>
References: <578794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578794#issuecomment-6522730323
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578794`
Commit: [`494e0cdd2f8734d928bd3185ac8d2d7d3ca8d531`](https://github.com/NixOS/nixpkgs/commit/494e0cdd2f8734d928bd3185ac8d2d7d3ca8d531) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/494e0cdd2f8734d928bd3185ac8d2d7d3ca8d531..pull/578794/head))
Merge: [`3c4542eba04ebd59f73075b3954612cfb804d1e7`](https://github.com/NixOS/nixpkgs/commit/3c4542eba04ebd59f73075b3954612cfb804d1e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41052938889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5a7mj6rl5dfl2nipicyg4hcm8sqn5x3g-opentrack-2026.1.0-unstable-2026-10-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/84d9l81fzwmjmx0iz2kv2yzidx1kn84k-opentrack-2026.1.0-unstable-2026-10-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hf2zm6nry5dfxvxn706q26h0w8fhpjla-opentrack-2026.1.0-unstable-2026-10-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opentrack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opentrack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opentrack
