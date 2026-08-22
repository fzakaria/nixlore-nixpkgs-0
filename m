From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breaktimer: bump electron to v42
Date: Sat, 22 Aug 2026 18:04:37 +0000
Message-ID: <555462.c5381833689@nixpkgs.nixlore.dev>
In-Reply-To: <555462@nixpkgs.nixlore.dev>
References: <555462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555462#issuecomment-5381833689
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#555462](https://github.com/NixOS/nixpkgs/pull/555462)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 555462`
Commit: [`dca902073762ccb9ffb5519b21ec9da38ffad440`](https://github.com/NixOS/nixpkgs/commit/dca902073762ccb9ffb5519b21ec9da38ffad440) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dca902073762ccb9ffb5519b21ec9da38ffad440..pull/555462/head))
Merge: [`fc42ee5d156620cff2bca4be5192d5debdbd410b`](https://github.com/NixOS/nixpkgs/commit/fc42ee5d156620cff2bca4be5192d5debdbd410b)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32589392856/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/mmkf4v3fwi0f77ajwwbybi0l2xb6fmpv-breaktimer-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/hs8av66fivv3pyp82ar28mkascxlav1c-breaktimer-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/4my7vry9xfn1g7nd9dk4q1sl1bbp0rs7-breaktimer-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- breaktimer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- breaktimer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- breaktimer
