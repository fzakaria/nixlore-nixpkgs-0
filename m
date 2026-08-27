From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-manager: fix build issue
Date: Thu, 27 Aug 2026 20:51:41 +0000
Message-ID: <557155.c5445075348@nixpkgs.nixlore.dev>
In-Reply-To: <557155@nixpkgs.nixlore.dev>
References: <557155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557155#issuecomment-5445075348
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#557155](https://github.com/NixOS/nixpkgs/pull/557155)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 557155`
Commit: [`4b9be751ba182dd726e0b7b22081b27d57e7c605`](https://github.com/NixOS/nixpkgs/commit/4b9be751ba182dd726e0b7b22081b27d57e7c605) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b9be751ba182dd726e0b7b22081b27d57e7c605..pull/557155/head))
Merge: [`771674cfbb7c6ea1ddc899e08d62092e94f2a932`](https://github.com/NixOS/nixpkgs/commit/771674cfbb7c6ea1ddc899e08d62092e94f2a932)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33114420429/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/3rwz846617d0srpnwvvw7i4hrf512p6q-font-manager-0.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/y4mcfxiazlsl74nyynszm64iwhv74w0f-font-manager-0.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- font-manager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- font-manager
