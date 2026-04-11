From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_1.4.0_=E2=86=92_1.9.1?=
Date: Sat, 11 Apr 2026 09:29:03 +0000
Message-ID: <508728.c4229190321@nixpkgs.nixlore.dev>
In-Reply-To: <508728@nixpkgs.nixlore.dev>
References: <508728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508728#issuecomment-4229190321
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508728`
Commit: [`1abf3616066b9ace9468eab9df977903960671e0`](https://github.com/NixOS/nixpkgs/commit/1abf3616066b9ace9468eab9df977903960671e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1abf3616066b9ace9468eab9df977903960671e0..pull/508728/head))
Merge: [`299eb848524486d07e8c0d57d32fb2bee253fa7d`](https://github.com/NixOS/nixpkgs/commit/299eb848524486d07e8c0d57d32fb2bee253fa7d)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/24279083590

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508728-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/c04pnmqwhk5prsydyfdxdkfr7mdp88xi-martin-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508728-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/v5wv2xsi7kj59mxs7pb617f1psp4ak6b-martin-1.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508728-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/9wkgj5bai89wv118wpfy44l0ph3dc528-martin-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508728-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/lg129mcaimcjw9afvb6nqqqwb0mwcwd4-martin-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- martin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- martin

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- martin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- martin
