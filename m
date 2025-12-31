From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelog: 2.2.1 -> 2.2.2
Date: Wed, 31 Dec 2025 23:03:01 +0000
Message-ID: <475730.c3703007427@nixpkgs.nixlore.dev>
In-Reply-To: <475730@nixpkgs.nixlore.dev>
References: <475730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475730#issuecomment-3703007427
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475730`
Commit: [`85101a149407852a209c8ccc358c377c649dda8c`](https://github.com/NixOS/nixpkgs/commit/85101a149407852a209c8ccc358c377c649dda8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85101a149407852a209c8ccc358c377c649dda8c..pull/475730/head))
Merge: [`4b85f04a2c2ad441d8159df81e7697d19a0d9d66`](https://github.com/NixOS/nixpkgs/commit/4b85f04a2c2ad441d8159df81e7697d19a0d9d66)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20628543724

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475730-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/198fbclxlb4p9rf0w101gwsjfpinlb2p-wavelog-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475730-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2walmmvvkjiw6392pqrcybh0ag7i55la-wavelog-2.2.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475730-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/b6v9b3kpjy61yx9yli2mn15d39fa6k01-wavelog-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475730-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/zfv4c7m5s0qjwb6c8dd01vbvzip690ih-wavelog-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wavelog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wavelog

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wavelog

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wavelog
