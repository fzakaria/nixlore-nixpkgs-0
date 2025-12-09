From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psst: 0-unstable-2025-04-20 -> 0-unstable-2025-11-16
Date: Tue, 09 Dec 2025 09:59:01 +0000
Message-ID: <462276.c3631353342@nixpkgs.nixlore.dev>
In-Reply-To: <462276@nixpkgs.nixlore.dev>
References: <462276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462276#issuecomment-3631353342
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462276`
Commit: [`2d7f45bfb7b55d3d3b65b47399208148de086937`](https://github.com/NixOS/nixpkgs/commit/2d7f45bfb7b55d3d3b65b47399208148de086937) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d7f45bfb7b55d3d3b65b47399208148de086937..pull/462276/head))
Merge: [`ac6449be1975e4c544883dd1fe665f5c71f2216f`](https://github.com/NixOS/nixpkgs/commit/ac6449be1975e4c544883dd1fe665f5c71f2216f)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20057193591

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462276-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/s6cf1jmk4a3rai7609hmcajqkf8hha7l-psst-0-unstable-2025-11-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462276-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/qpxzfkyjagrhy4wsdvh6rig4vsdmgw7h-psst-0-unstable-2025-11-16
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462276-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/hwbg2lbf7fxpgp1172h75c5vc7sknfsh-psst-0-unstable-2025-11-16
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462276-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/85fqjfmmxgmpg392lph5bz9pnzlsdbfw-psst-0-unstable-2025-11-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- psst

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- psst

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- psst

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- psst
