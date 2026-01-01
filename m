From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottom: 0.11.4 -> 0.12.2
Date: Thu, 01 Jan 2026 11:05:00 +0000
Message-ID: <475094.c3703550863@nixpkgs.nixlore.dev>
In-Reply-To: <475094@nixpkgs.nixlore.dev>
References: <475094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475094#issuecomment-3703550863
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475094`
Commit: [`9352a60959279e97a10b30ff37cecdf5a8fdd443`](https://github.com/NixOS/nixpkgs/commit/9352a60959279e97a10b30ff37cecdf5a8fdd443) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9352a60959279e97a10b30ff37cecdf5a8fdd443..pull/475094/head))
Merge: [`21461c6c910a12aa2ab2bd861280de1844262503`](https://github.com/NixOS/nixpkgs/commit/21461c6c910a12aa2ab2bd861280de1844262503)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20637252692

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475094-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/fyyvjxcc7w1rzals6fn8ljnrf2mk432f-bottom-0.12.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475094-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/3ggdsafmw1cn25wvmlpsc98040v3wblz-bottom-0.12.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475094-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/1y9w42d34mr2w4yipjj3p1q9qg3w8c0j-bottom-0.12.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475094-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/bhb4mmkkawsqjis7h1fbavvfmcrcpavq-bottom-0.12.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bottom

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bottom

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bottom

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bottom
