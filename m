From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: 8.4.1 -> 8.6.0
Date: Thu, 04 Dec 2025 06:27:48 +0000
Message-ID: <467664.c3610513519@nixpkgs.nixlore.dev>
In-Reply-To: <467664@nixpkgs.nixlore.dev>
References: <467664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467664#issuecomment-3610513519
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467664`
Commit: [`6697f26ff99dc7ac1e4647fa428ad194ea3909e4`](https://github.com/NixOS/nixpkgs/commit/6697f26ff99dc7ac1e4647fa428ad194ea3909e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6697f26ff99dc7ac1e4647fa428ad194ea3909e4..pull/467664/head))
Merge: [`6556c14cc3fe5842abb3adce60dee503cc0c7885`](https://github.com/NixOS/nixpkgs/commit/6556c14cc3fe5842abb3adce60dee503cc0c7885)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19919614871

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467664-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/p4f6zfqmmb8a2j6ld5j79isc3hl906qj-mapserver-8.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467664-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/vk58ysgylrmgmnpi233infcawd4x5ykk-mapserver-8.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467664-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/cdgv9377ks1frscbpv825qh8wxl3kibz-mapserver-8.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467664-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/w8il1x01inp0znnm0i2bj5gr54ki9cim-mapserver-8.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mapserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mapserver

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mapserver

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mapserver
