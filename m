From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coffeescript: 2.7.0 -> 2.7.1
Date: Fri, 30 Oct 2026 11:43:54 +0000
Message-ID: <578999.c6521825347@nixpkgs.nixlore.dev>
In-Reply-To: <578999@nixpkgs.nixlore.dev>
References: <578999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578999#issuecomment-6521825347
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578999`
Commit: [`c31da07237de8e4aa5e7e391da7053e5314c7f5e`](https://github.com/NixOS/nixpkgs/commit/c31da07237de8e4aa5e7e391da7053e5314c7f5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c31da07237de8e4aa5e7e391da7053e5314c7f5e..pull/578999/head))
Merge: [`fd6317cfbabbe333cacebe430253cedeb0c229ad`](https://github.com/NixOS/nixpkgs/commit/fd6317cfbabbe333cacebe430253cedeb0c229ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41048994511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z8f9zhr5ikmxjdpha5mks2jg2snqcdgi-coffeescript-2.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk1nm4c5jrrsc852lsdjprxkc3kwwcvq-coffeescript-2.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qacm4xb7ka41carhdhj2ngkn5ikrv881-coffeescript-2.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coffeescript

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coffeescript

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- coffeescript
