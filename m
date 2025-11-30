From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtop: init at 0.6.3
Date: Sun, 30 Nov 2025 22:23:21 +0000
Message-ID: <466657.c3593653320@nixpkgs.nixlore.dev>
In-Reply-To: <466657@nixpkgs.nixlore.dev>
References: <466657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466657#issuecomment-3593653320
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466657`
Commit: [`616bc057cc280822c6d43c05a19dfb18c6156e56`](https://github.com/NixOS/nixpkgs/commit/616bc057cc280822c6d43c05a19dfb18c6156e56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/616bc057cc280822c6d43c05a19dfb18c6156e56..pull/466657/head))
Merge: [`5601ebf495a0a84d1b23f0a92416c7f7f50c2554`](https://github.com/NixOS/nixpkgs/commit/5601ebf495a0a84d1b23f0a92416c7f7f50c2554)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19805550750

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466657-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jj2xbv4sz63zlqvwzyc326y1ma2zmd12-dtop-0.6.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466657-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fc8b2f89z7j0f747clfc93m1sgwvwxzz-dtop-0.6.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466657-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i70lbvl2jk3zmi710wiizdafd8v3s93c-dtop-0.6.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466657-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p2vydhffsm2yc52lp8k1vlbnwmxqlrdl-dtop-0.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dtop
