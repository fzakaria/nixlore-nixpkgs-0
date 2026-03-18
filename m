From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoserver: 2.28.1 -> 2.28.2
Date: Wed, 18 Mar 2026 08:21:13 +0000
Message-ID: <498409.c4080590533@nixpkgs.nixlore.dev>
In-Reply-To: <498409@nixpkgs.nixlore.dev>
References: <498409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498409#issuecomment-4080590533
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498409`
Commit: [`861f9f761637d0c0132c779149f418f17adb67a4`](https://github.com/NixOS/nixpkgs/commit/861f9f761637d0c0132c779149f418f17adb67a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/861f9f761637d0c0132c779149f418f17adb67a4..pull/498409/head))
Merge: [`edddd20a2bc49a06bffa5d23c0ddb44658f7cf72`](https://github.com/NixOS/nixpkgs/commit/edddd20a2bc49a06bffa5d23c0ddb44658f7cf72)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/23235308988

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498409-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/h9yb98lc6x49965541d9lkqrhxl8knbm-geoserver-2.28.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498409-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/clzjwwdy6y8iyipwlg1abqghmq9g1vg9-geoserver-2.28.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498409-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/36qxndi63wiw3qvg48883r6sv7c5660l-geoserver-2.28.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498409-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/kzxlipqz381q9vs3gmnv79gf34cky9lw-geoserver-2.28.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- geoserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- geoserver

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- geoserver

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- geoserver
