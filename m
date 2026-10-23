From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnss-mysql: 1.7.2 -> 1.7.3
Date: Fri, 23 Oct 2026 09:01:29 +0000
Message-ID: <554472.c6361344906@nixpkgs.nixlore.dev>
In-Reply-To: <554472@nixpkgs.nixlore.dev>
References: <554472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554472#issuecomment-6361344906
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554472`
Commit: [`912dca685997d51bc2db9be4ab16419208bb93fe`](https://github.com/NixOS/nixpkgs/commit/912dca685997d51bc2db9be4ab16419208bb93fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/912dca685997d51bc2db9be4ab16419208bb93fe..pull/554472/head))
Merge: [`7f58b19646b600741b7725e38be68f708481fb16`](https://github.com/NixOS/nixpkgs/commit/7f58b19646b600741b7725e38be68f708481fb16)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39928067459/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/klmf5h13hag3lg6icq47r5v2pf754p5l-libnss-mysql-1.7.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fn8f29vqyhdlgdbyk9wwphmddm4caqn8-libnss-mysql-1.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libnss-mysql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libnss-mysql

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
