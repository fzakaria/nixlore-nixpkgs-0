From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogogadget: init at 0.1.0
Date: Sun, 14 Dec 2025 17:39:12 +0000
Message-ID: <466733.c3651741818@nixpkgs.nixlore.dev>
In-Reply-To: <466733@nixpkgs.nixlore.dev>
References: <466733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466733#issuecomment-3651741818
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466733`
Commit: [`580d42f965fa53fd68843a8a2e5035b83ee5c72f`](https://github.com/NixOS/nixpkgs/commit/580d42f965fa53fd68843a8a2e5035b83ee5c72f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/580d42f965fa53fd68843a8a2e5035b83ee5c72f..pull/466733/head))
Merge: [`6454fc3ddc1dd87b6bf82f31c4447f74e17235c5`](https://github.com/NixOS/nixpkgs/commit/6454fc3ddc1dd87b6bf82f31c4447f74e17235c5)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20211598822

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466733-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i9a254sng0fn14g4mhn1lsqfbfvalmd6-gogogadget-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466733-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/igxj29c11jc5r88frykijrrcwqmdsjkv-gogogadget-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466733-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3qvy2cpin4qcvlhy9f77yf29cynz1f2d-gogogadget-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466733-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2y49k14d8gqfqydcchzbjwj8v3ws1786-gogogadget-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gogogadget

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gogogadget

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gogogadget

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gogogadget
