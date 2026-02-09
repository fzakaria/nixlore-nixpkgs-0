From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastools: rename from LAStools
Date: Mon, 09 Feb 2026 05:36:56 +0000
Message-ID: <488290.c3869454808@nixpkgs.nixlore.dev>
In-Reply-To: <488290@nixpkgs.nixlore.dev>
References: <488290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488290#issuecomment-3869454808
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488290`
Commit: [`4bb4fd61eb6e372782ef1aafbf927c055ab2f2c5`](https://github.com/NixOS/nixpkgs/commit/4bb4fd61eb6e372782ef1aafbf927c055ab2f2c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bb4fd61eb6e372782ef1aafbf927c055ab2f2c5..pull/488290/head))
Merge: [`b7e5a73b3b0eb50dbde6d991314b4270b730bfa1`](https://github.com/NixOS/nixpkgs/commit/b7e5a73b3b0eb50dbde6d991314b4270b730bfa1)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21813533414

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/yfyid12csabjsx9s06j5i5mc9dbgmsri-lastools-2.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/8rllsvaaka5q9mzi4l13dfy7xwgmzz0z-lastools-2.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488290-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/bpi2rj0xh57z3wwmisjq4lcbdifb1dnd-lastools-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488290-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/6163s2hcrbsqj67d6i0dpq3pk35y7l90-lastools-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lastools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lastools

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lastools

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lastools
