From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.25.0 -> 2.27.0
Date: Wed, 12 Aug 2026 18:19:18 +0000
Message-ID: <551974.c5270942083@nixpkgs.nixlore.dev>
In-Reply-To: <551974@nixpkgs.nixlore.dev>
References: <551974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551974#issuecomment-5270942083
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#551974](https://github.com/NixOS/nixpkgs/pull/551974)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c3b2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c3b2c34e40b9c6d98791e1667b4b7d90a63cd79))

Command: `nixpkgs-review pr 551974`
Commit: [`75bb5e65ba8bcb1b1180da86bc437cefc160db5f`](https://github.com/NixOS/nixpkgs/commit/75bb5e65ba8bcb1b1180da86bc437cefc160db5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75bb5e65ba8bcb1b1180da86bc437cefc160db5f..pull/551974/head))
Merge: [`ebd660bc34630efd8a39f10ad57ef512884eecaf`](https://github.com/NixOS/nixpkgs/commit/ebd660bc34630efd8a39f10ad57ef512884eecaf)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31626074285/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/3p0shla15rbx9jpnlq6lrrdi0cfi67ak-zennotes-desktop-2.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/0dg4n1hs3gxgd2dgvwq5hflj4p25kzqz-zennotes-desktop-2.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/rl7sivk3gm26ckcw7hvjk4r7hfscsjf0-zennotes-desktop-2.27.0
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
