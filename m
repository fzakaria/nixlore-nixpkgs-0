From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marktext: 0.17.0-unstable-2025-11-19 -> 0.19.1 (migrating from yarn to pnpm)
Date: Fri, 25 Sep 2026 19:23:29 +0000
Message-ID: <550608.c5838275869@nixpkgs.nixlore.dev>
In-Reply-To: <550608@nixpkgs.nixlore.dev>
References: <550608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550608#issuecomment-5838275869
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#550608](https://github.com/NixOS/nixpkgs/pull/550608)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 550608`
Commit: [`c5494648d9a81569aeb4b24d8965a819a89a9742`](https://github.com/NixOS/nixpkgs/commit/c5494648d9a81569aeb4b24d8965a819a89a9742) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5494648d9a81569aeb4b24d8965a819a89a9742..pull/550608/head))
Merge: [`c71d883af736ad1803b023f4030533ff9d1f7a2a`](https://github.com/NixOS/nixpkgs/commit/c71d883af736ad1803b023f4030533ff9d1f7a2a)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/36178608680/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/k275n51lak3dbphlilvyz04njz4rfq27-marktext-0.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/q6rmf14r1klsrn8a54sjlbplqci8ihb1-marktext-0.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- marktext

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- marktext
