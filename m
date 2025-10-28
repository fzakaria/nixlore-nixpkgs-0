From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doxx: 0-unstable-2025-08-18 -> 0.1.2
Date: Tue, 28 Oct 2025 20:42:42 +0000
Message-ID: <456564.c3458402882@nixpkgs.nixlore.dev>
In-Reply-To: <456564@nixpkgs.nixlore.dev>
References: <456564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456564#issuecomment-3458402882
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456564`
Commit: [`4646cd04c5bb37f1a57893991d3c10252e9347f5`](https://github.com/NixOS/nixpkgs/commit/4646cd04c5bb37f1a57893991d3c10252e9347f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4646cd04c5bb37f1a57893991d3c10252e9347f5..pull/456564/head))
Merge: [`64dd47cfa5d1882555ba370d98d192fbad001c69`](https://github.com/NixOS/nixpkgs/commit/64dd47cfa5d1882555ba370d98d192fbad001c69)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18888105873

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456564-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hsj48in4f82n293csiwdgsmbas0yv8nb-doxx-0.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456564-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbc8x5d4444v3zfs1gq5z0h6pd8gqmdl-doxx-0.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456564-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgalywq5f5sdqir5s5z7jmpav2q8mivf-doxx-0.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456564-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/33v07xg0jkby24psfw5qgmlki2lvdcs6-doxx-0.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- doxx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- doxx

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- doxx

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- doxx
