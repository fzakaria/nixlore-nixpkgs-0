From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 5.1.1 -> 5.1.2
Date: Sat, 04 Apr 2026 15:11:12 +0000
Message-ID: <506647.c4187252969@nixpkgs.nixlore.dev>
In-Reply-To: <506647@nixpkgs.nixlore.dev>
References: <506647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506647#issuecomment-4187252969
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506647`
Commit: [`f3ec205ad14b88156c2cc8dbf19d94a900f55b8e`](https://github.com/NixOS/nixpkgs/commit/f3ec205ad14b88156c2cc8dbf19d94a900f55b8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3ec205ad14b88156c2cc8dbf19d94a900f55b8e..pull/506647/head))
Merge: [`3337ab3d77481058eba012a3201d5d57fc4ec6ed`](https://github.com/NixOS/nixpkgs/commit/3337ab3d77481058eba012a3201d5d57fc4ec6ed)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/23981471721

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506647-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7iy89q8cizx49b230lx34j2114lacaw7-blockbench-5.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506647-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qvpcnr4d9rsnn8hs8szjqahzzqvy7hh6-blockbench-5.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506647-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5w9xqvk5ldkfq253iqfrbnzi9pw7v2d5-blockbench-5.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506647-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/az88d8f896aipjihpykl9p75a45l4nzh-blockbench-5.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blockbench

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blockbench

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- blockbench

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- blockbench
