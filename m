From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmtiles: 1.28.2 -> 1.28.3
Date: Thu, 04 Dec 2025 09:55:42 +0000
Message-ID: <467764.c3611199568@nixpkgs.nixlore.dev>
In-Reply-To: <467764@nixpkgs.nixlore.dev>
References: <467764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467764#issuecomment-3611199568
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467764`
Commit: [`9f82bffab396194728eeb31be249ab0df080c272`](https://github.com/NixOS/nixpkgs/commit/9f82bffab396194728eeb31be249ab0df080c272) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f82bffab396194728eeb31be249ab0df080c272..pull/467764/head))
Merge: [`5e227492100985569edcf543ffb9dce6af96de8d`](https://github.com/NixOS/nixpkgs/commit/5e227492100985569edcf543ffb9dce6af96de8d)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19924302009

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467764-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/zm6xj8hwqn12w51scv9h4ffjq5cdbymd-pmtiles-1.28.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467764-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/ds9j86i8dxqrbbcm6x251fkk1hdb0s19-pmtiles-1.28.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467764-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/nfzk7y0mqzldg0vg3xq49r3cm12vk3dd-pmtiles-1.28.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467764-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/nh3gm4d1z0j2y4dci1nysb9mdlzza2dl-pmtiles-1.28.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pmtiles

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pmtiles

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pmtiles

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pmtiles
