From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 3.3.13 -> 3.3.14
Date: Fri, 06 Nov 2026 03:09:11 +0000
Message-ID: <583221.c6675797795@nixpkgs.nixlore.dev>
In-Reply-To: <583221@nixpkgs.nixlore.dev>
References: <583221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583221#issuecomment-6675797795
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583221`
Commit: [`0e0b65f6299f59554a69a3ce249142cc1f63e429`](https://github.com/NixOS/nixpkgs/commit/0e0b65f6299f59554a69a3ce249142cc1f63e429) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e0b65f6299f59554a69a3ce249142cc1f63e429..pull/583221/head))
Merge: [`3fa65e130f89181893cde517cc7478416e06bd20`](https://github.com/NixOS/nixpkgs/commit/3fa65e130f89181893cde517cc7478416e06bd20)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42154188342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pyyngr8pbjjz1161l7dhswqids744mr0-vue-language-server-3.3.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8208xgrn0b9c9hl7p7ylsaqaiv648kl7-vue-language-server-3.3.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8bszam21acpw42qi0hvrjv63lmwnz2h-vue-language-server-3.3.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vue-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vue-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vue-language-server
