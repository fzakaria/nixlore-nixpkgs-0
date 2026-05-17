From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_martin:_1.4.0_=E2=86=92_1.9.1?=
Date: Sun, 17 May 2026 19:58:32 +0000
Message-ID: <508728.c4472330050@nixpkgs.nixlore.dev>
In-Reply-To: <508728@nixpkgs.nixlore.dev>
References: <508728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508728#issuecomment-4472330050
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508728`
Commit: [`456ab429bb599f918afbf853808e3b299e56e2ed`](https://github.com/NixOS/nixpkgs/commit/456ab429bb599f918afbf853808e3b299e56e2ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/456ab429bb599f918afbf853808e3b299e56e2ed..pull/508728/head))
Merge: [`811d082bfb949df5c30a82f9c92132c5c6bd7e4c`](https://github.com/NixOS/nixpkgs/commit/811d082bfb949df5c30a82f9c92132c5c6bd7e4c)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/26000758192

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508728-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/816ig8kpamvc1dg9vpz3ra5p1ph7spaf-martin-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508728-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/2bhm05qahlgp85xr4shi3dhfcsbqfkxw-martin-1.9.1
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
