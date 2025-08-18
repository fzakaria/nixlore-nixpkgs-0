From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ego: init at 0.2.4
Date: Mon, 18 Aug 2025 03:06:47 +0000
Message-ID: <434623.c3194951357@nixpkgs.nixlore.dev>
In-Reply-To: <434623@nixpkgs.nixlore.dev>
References: <434623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434623#issuecomment-3194951357
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434623`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17029813921

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434623-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yf3mw7n2wfhd63phm0sra7wgaaq0qgl4-gitego-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434623-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dp0842rqss5wb0jch4zkgqlzd9w6rsh-gitego-0.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434623-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v0ixa66176km3i1x9y3hi5bxiyz1yvvb-gitego-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434623-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xsmyz596rvgl2x32lrnd633s6p6dc3z-gitego-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitego

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitego
