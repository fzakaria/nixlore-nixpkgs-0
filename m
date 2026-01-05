From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: 0.25.0 -> 0.27.0
Date: Mon, 05 Jan 2026 21:49:15 +0000
Message-ID: <474097.c3712204062@nixpkgs.nixlore.dev>
In-Reply-To: <474097@nixpkgs.nixlore.dev>
References: <474097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474097#issuecomment-3712204062
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474097`
Commit: [`2c535bca6362084d925d869ba799aa2cfe0e16ec`](https://github.com/NixOS/nixpkgs/commit/2c535bca6362084d925d869ba799aa2cfe0e16ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c535bca6362084d925d869ba799aa2cfe0e16ec..pull/474097/head))
Merge: [`501dde08659d8db26433910e9c382808f810ae2c`](https://github.com/NixOS/nixpkgs/commit/501dde08659d8db26433910e9c382808f810ae2c)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20729913403

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474097-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/ypg6hbj0br4y2rdhvj6q23i15kf2ni81-github-mcp-server-0.26.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474097-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/zynwknp81ml3g95fp6qj2rk4vc54i73d-github-mcp-server-0.26.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474097-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/8k2y9ggxhqfl4rxr8maix2zd4c4vn41f-github-mcp-server-0.26.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474097-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/gvd75q55l9xxbvwp6dh8fl6q4nnw6hgj-github-mcp-server-0.26.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-mcp-server
