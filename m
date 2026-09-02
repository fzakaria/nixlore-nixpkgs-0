From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zennotes-desktop: 2.39.0 -> 2.45.0
Date: Wed, 02 Sep 2026 19:15:05 +0000
Message-ID: <559246.c5514984766@nixpkgs.nixlore.dev>
In-Reply-To: <559246@nixpkgs.nixlore.dev>
References: <559246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559246#issuecomment-5514984766
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#559246](https://github.com/NixOS/nixpkgs/pull/559246)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 559246`
Commit: [`ce327ed5a3e2c50337e1d3501e4b9a322a7c6340`](https://github.com/NixOS/nixpkgs/commit/ce327ed5a3e2c50337e1d3501e4b9a322a7c6340) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce327ed5a3e2c50337e1d3501e4b9a322a7c6340..pull/559246/head))
Merge: [`e9fcc83500a3a88aa7ae1399f796e2d656b08d68`](https://github.com/NixOS/nixpkgs/commit/e9fcc83500a3a88aa7ae1399f796e2d656b08d68)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33671328615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/8r6z2zd8s2dgx4nr70glmlbp0k3jl3sy-zennotes-desktop-2.43.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/prnh20cmwqnfplfql8qbp13mlc31cqgr-zennotes-desktop-2.43.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/b687j92jvwz46kdad2hqm8xv3ax0qn9f-zennotes-desktop-2.43.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zennotes-desktop
