From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leetsolve: init at 1.2.0
Date: Wed, 17 Jun 2026 06:02:17 +0000
Message-ID: <529659.c4726556445@nixpkgs.nixlore.dev>
In-Reply-To: <529659@nixpkgs.nixlore.dev>
References: <529659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529659#issuecomment-4726556445
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529659`
Commit: [`96ddb72fc7fc6c2190e7d85030bba10a1647d879`](https://github.com/NixOS/nixpkgs/commit/96ddb72fc7fc6c2190e7d85030bba10a1647d879) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96ddb72fc7fc6c2190e7d85030bba10a1647d879..pull/529659/head))
Merge: [`af2af642e6cff1bcb7797be1b6f6c6a62c5b230c`](https://github.com/NixOS/nixpkgs/commit/af2af642e6cff1bcb7797be1b6f6c6a62c5b230c)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27668954666

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529659-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jq1qfczz3bavm6m08pxvmw7xsis3ylk1-leetsolv-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529659-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5615kh9zj595dm6m454lh86bpzx8wlqq-leetsolv-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529659-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y1r639amkj3zgb18i1drdg9brfmvk1dl-leetsolv-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529659-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mrf3581ifqnca3y13pcj1yaq41r5mgai-leetsolv-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- leetsolv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- leetsolv

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- leetsolv

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- leetsolv
