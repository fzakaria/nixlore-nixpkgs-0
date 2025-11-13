From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.18.0 -> 0.19.0
Date: Thu, 13 Nov 2025 15:57:07 +0000
Message-ID: <461066.c3528484059@nixpkgs.nixlore.dev>
In-Reply-To: <461066@nixpkgs.nixlore.dev>
References: <461066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461066#issuecomment-3528484059
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461066`
Commit: [`d6f1030ca26d22899f1fb317d2b978293e813033`](https://github.com/NixOS/nixpkgs/commit/d6f1030ca26d22899f1fb317d2b978293e813033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6f1030ca26d22899f1fb317d2b978293e813033..pull/461066/head))
Merge: [`1feccbeeed2c8464ee651354e17c7646b61fc368`](https://github.com/NixOS/nixpkgs/commit/1feccbeeed2c8464ee651354e17c7646b61fc368)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/19336449381

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461066-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/wwvpx6w7yzbrfyq5qpbzffk9kp1kf2dk-termscp-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461066-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/f31z8269661yqr46fqqqfgh4fvjwb0rr-termscp-0.19.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461066-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/4wh9y29rga27jsgcvm21sb0lanlmdqix-termscp-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461066-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/r2ygr51rcz5cpjhpjk5658ag3gpnmm1z-termscp-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termscp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termscp

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- termscp

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- termscp
