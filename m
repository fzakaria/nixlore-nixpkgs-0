From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Fri, 02 Oct 2026 21:30:12 +0000
Message-ID: <432526.c5961780251@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#issuecomment-5961780251
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 432526`
Commit: [`24c7b08fe632b6eeda52b1e03fb8bc0c7a05caa3`](https://github.com/NixOS/nixpkgs/commit/24c7b08fe632b6eeda52b1e03fb8bc0c7a05caa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24c7b08fe632b6eeda52b1e03fb8bc0c7a05caa3..pull/432526/head))
Merge: [`762c1143e9768e644c9d439c4187b6c371539f09`](https://github.com/NixOS/nixpkgs/commit/762c1143e9768e644c9d439c4187b6c371539f09)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/37066261017/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/fykwwq79pdylq8rx7m290aharmp64qcb-sdformat-16.1.0 \
  /nix/store/14ml9m0a8pxm92rvrf75kwzzbpg7xhbh-sdformat-16.1.0-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/lzmcqkif6b7h6ixwy46k0snq06d6iiwl-sdformat-16.1.0-debug \
  /nix/store/dp4961s2g9i6l10x4zqkm4ng0kww8k17-sdformat-16.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sdformat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sdformat

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
