From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorn-cli: init at 1.3.30
Date: Mon, 10 Nov 2025 21:18:57 +0000
Message-ID: <458569.c3513934790@nixpkgs.nixlore.dev>
In-Reply-To: <458569@nixpkgs.nixlore.dev>
References: <458569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458569#issuecomment-3513934790
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458569`
Commit: [`570e825fb7b23238e12611270ab7951f91ae5947`](https://github.com/NixOS/nixpkgs/commit/570e825fb7b23238e12611270ab7951f91ae5947) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/570e825fb7b23238e12611270ab7951f91ae5947..pull/458569/head))
Merge: [`ee992389dea56af92b86e9319a4c28ca0ab652c7`](https://github.com/NixOS/nixpkgs/commit/ee992389dea56af92b86e9319a4c28ca0ab652c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19246080252

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458569-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6m63xcsgy5g3c13ccm77sxfxakwh2050-popcorn-cli-1.1.46
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458569-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fps4gs3pfi9x5fgz3scayzxfdybdsiha-popcorn-cli-1.1.46
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458569-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6qawrkc7p3acdgjl32hslvnwqqsraca-popcorn-cli-1.1.46
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458569-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yw6fklkn28qx42c8rbrhyk970fnk1i5l-popcorn-cli-1.1.46
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- popcorn-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- popcorn-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- popcorn-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- popcorn-cli
