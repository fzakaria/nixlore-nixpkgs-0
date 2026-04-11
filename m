From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openjump:_2.3.0_=E2=86=92_2.4.0?=
Date: Sat, 11 Apr 2026 09:01:50 +0000
Message-ID: <508700.c4229152199@nixpkgs.nixlore.dev>
In-Reply-To: <508700@nixpkgs.nixlore.dev>
References: <508700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508700#issuecomment-4229152199
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508700`
Commit: [`d4db925e47b28f6b63fb63be6f7edda29260020f`](https://github.com/NixOS/nixpkgs/commit/d4db925e47b28f6b63fb63be6f7edda29260020f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4db925e47b28f6b63fb63be6f7edda29260020f..pull/508700/head))
Merge: [`2c8f5ef8e21a10659cd9bda4a1422ec5a9c3b0c7`](https://github.com/NixOS/nixpkgs/commit/2c8f5ef8e21a10659cd9bda4a1422ec5a9c3b0c7)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/24279073600

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508700-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/b2ya7w38wx41mdbpbfgakxqnkr3q3dq8-openjump-2.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508700-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/ylipn2b4yj3r4gn5zslbhahvz4xp1j46-openjump-2.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508700-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/hagjc7xnkqfzdja3j985kav5bfwh6aqs-openjump-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508700-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/g00jjyrs8pwp2xzzlkcgkpgik178vl5y-openjump-2.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openjump

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openjump

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openjump

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openjump
