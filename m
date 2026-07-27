From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_martin:_1.12.0_=E2=86=92_1.13.0?=
Date: Mon, 27 Jul 2026 07:45:06 +0000
Message-ID: <545662.c5088648401@nixpkgs.nixlore.dev>
In-Reply-To: <545662@nixpkgs.nixlore.dev>
References: <545662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545662#issuecomment-5088648401
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545662`
Commit: [`44aeea380f4493655ec95013ea495e02c5a56b49`](https://github.com/NixOS/nixpkgs/commit/44aeea380f4493655ec95013ea495e02c5a56b49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/44aeea380f4493655ec95013ea495e02c5a56b49..pull/545662/head))
Merge: [`3dada9b40ff94adb370044394d12acf820bf2795`](https://github.com/NixOS/nixpkgs/commit/3dada9b40ff94adb370044394d12acf820bf2795)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30246107227/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/1f5n9qdc7kzqgkw50n4spd9ra8m58igb-martin-1.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/7icv2wmqa7m9b5sz2xw6qmjz2wdy27xr-martin-1.13.0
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
