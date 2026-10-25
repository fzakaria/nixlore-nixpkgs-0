From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: 26.1.1 -> 26.1.4
Date: Sun, 25 Oct 2026 03:28:15 +0000
Message-ID: <576002.c6392957493@nixpkgs.nixlore.dev>
In-Reply-To: <576002@nixpkgs.nixlore.dev>
References: <576002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576002#issuecomment-6392957493
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576002`
Commit: [`67a85ff9e3205ebb9372d22752c758fd3fba52ba`](https://github.com/NixOS/nixpkgs/commit/67a85ff9e3205ebb9372d22752c758fd3fba52ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67a85ff9e3205ebb9372d22752c758fd3fba52ba..pull/576002/head))
Merge: [`2e2db0ceeb1964af0e44c8f2cf1455c9381ed7af`](https://github.com/NixOS/nixpkgs/commit/2e2db0ceeb1964af0e44c8f2cf1455c9381ed7af)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40158163160/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7gfdhqv76w5qn6n66djm70kvaqavf0di-marvin-26.1.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wcpynacw0mypjd4vf82pb7pm8ngspaq-marvin-26.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- marvin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- marvin
