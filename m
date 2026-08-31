From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httptoolkit: 1.26.0 -> 1.27.1, bump electron version to v42, httptoolkit-server: 1.26.1 -> 1.27.1
Date: Mon, 31 Aug 2026 20:21:01 +0000
Message-ID: <558526.c5484037680@nixpkgs.nixlore.dev>
In-Reply-To: <558526@nixpkgs.nixlore.dev>
References: <558526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558526#issuecomment-5484037680
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#558526](https://github.com/NixOS/nixpkgs/pull/558526)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 558526`
Commit: [`90118b01c66b7c9033111938b00a0eb1bfd564df`](https://github.com/NixOS/nixpkgs/commit/90118b01c66b7c9033111938b00a0eb1bfd564df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90118b01c66b7c9033111938b00a0eb1bfd564df..pull/558526/head))
Merge: [`b4048c52a35f2df14eaf71b0d2bc1ab1c40b81ef`](https://github.com/NixOS/nixpkgs/commit/b4048c52a35f2df14eaf71b0d2bc1ab1c40b81ef)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33434836206/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/wc0w6lblfgp4i3m0vwjlpb96ykhyj6a2-httptoolkit-1.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/69sm68mc4170zknv5aryl6xilzgl91mx-httptoolkit-1.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/whdl9kxbpamm2nqc7l8nj13qz0w4mzci-httptoolkit-1.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- httptoolkit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- httptoolkit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- httptoolkit
