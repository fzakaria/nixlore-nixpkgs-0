From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: 1.21.3 -> 1.22.0
Date: Sat, 21 Nov 2026 23:21:45 +0000
Message-ID: <591195.c7070822698@nixpkgs.nixlore.dev>
In-Reply-To: <591195@nixpkgs.nixlore.dev>
References: <591195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591195#issuecomment-7070822698
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591195`
Commit: [`3c518b9eaa227dbc6e6615df8208f89202e06947`](https://github.com/NixOS/nixpkgs/commit/3c518b9eaa227dbc6e6615df8208f89202e06947) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c518b9eaa227dbc6e6615df8208f89202e06947..pull/591195/head))
Merge: [`c6b0c2404a64197c0bc1986c5079c7d02d0b02c1`](https://github.com/NixOS/nixpkgs/commit/c6b0c2404a64197c0bc1986c5079c7d02d0b02c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44957560893/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/swidslljcxp0hvl4cj5rcvaxix82fxk5-grafana-alloy-1.22.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xivf1r32f0gk6zy7i8m68wd5ksw9bvia-grafana-alloy-1.22.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgka9649a4pndr1sh26ns13cird36rvv-grafana-alloy-1.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grafana-alloy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grafana-alloy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- grafana-alloy
