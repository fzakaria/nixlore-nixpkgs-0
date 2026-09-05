From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httptoolkit: 1.26.0 -> 1.27.1, bump electron version to v42, httptoolkit-server: 1.26.1 -> 1.27.1
Date: Sat, 05 Sep 2026 11:50:28 +0000
Message-ID: <558526.c5551578063@nixpkgs.nixlore.dev>
In-Reply-To: <558526@nixpkgs.nixlore.dev>
References: <558526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558526#issuecomment-5551578063
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#558526](https://github.com/NixOS/nixpkgs/pull/558526)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 558526`
Commit: [`6b6bf3eda99761f7e63b782766ce247a7bfc77fc`](https://github.com/NixOS/nixpkgs/commit/6b6bf3eda99761f7e63b782766ce247a7bfc77fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b6bf3eda99761f7e63b782766ce247a7bfc77fc..pull/558526/head))
Merge: [`997d42632bf60c58ab444278bb75dcd6a64e4910`](https://github.com/NixOS/nixpkgs/commit/997d42632bf60c58ab444278bb75dcd6a64e4910)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33963957764/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/fmf0dfkkxfy2b3nkgd3p4ylfraddnq5l-httptoolkit-1.27.1 \
  /nix/store/65c0za98hywy2ahd5g5cvncp7sp1hh7y-httptoolkit-server-1.27.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/c0l3x2hpjc886f75x6i907zyr8apc54v-httptoolkit-server-1.27.1 \
  /nix/store/l5kbzw8idwhzqzw53yf94l2hg4lcqiix-httptoolkit-1.27.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/6hp6j1pbjvbxpwlia9x2sdjn1wgkg63h-httptoolkit-1.27.1 \
  /nix/store/06qdbgmcavvgh4j252i5fz7d9wpczl4g-httptoolkit-server-1.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- httptoolkit
- httptoolkit-server

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- httptoolkit
- httptoolkit-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- httptoolkit
- httptoolkit-server
