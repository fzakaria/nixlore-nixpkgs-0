From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.auto-entities: 2.8.2 -> 2.8.3
Date: Sun, 25 Oct 2026 02:37:12 +0000
Message-ID: <576622.c6392534043@nixpkgs.nixlore.dev>
In-Reply-To: <576622@nixpkgs.nixlore.dev>
References: <576622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576622#issuecomment-6392534043
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576622`
Commit: [`6274e0b7e4425d2f36ef5f00fd5b7d3e9a6eacb1`](https://github.com/NixOS/nixpkgs/commit/6274e0b7e4425d2f36ef5f00fd5b7d3e9a6eacb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6274e0b7e4425d2f36ef5f00fd5b7d3e9a6eacb1..pull/576622/head))
Merge: [`33be7d8474c8f896ebbc681a255ed19d677052dc`](https://github.com/NixOS/nixpkgs/commit/33be7d8474c8f896ebbc681a255ed19d677052dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40154826687/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d85fa6wzbjjzwngk8492mbyg4sbf735f-auto-entities-2.8.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6dhklvpjfp1h0px8320pbscl79vwvmh-auto-entities-2.8.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mxql5mv1a0rwpq043dy9fj8avb59zsy-auto-entities-2.8.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.auto-entities
