From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotenvx: 1.51.1 -> 1.57.2
Date: Sun, 22 Mar 2026 22:23:21 +0000
Message-ID: <500959.c4107104832@nixpkgs.nixlore.dev>
In-Reply-To: <500959@nixpkgs.nixlore.dev>
References: <500959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500959#issuecomment-4107104832
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500959`
Commit: [`55b504f8d065ddb36673eb8e39fecf957401724a`](https://github.com/NixOS/nixpkgs/commit/55b504f8d065ddb36673eb8e39fecf957401724a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55b504f8d065ddb36673eb8e39fecf957401724a..pull/500959/head))
Merge: [`05382932eaa0016aa3d1b73aa4bb1e467179847f`](https://github.com/NixOS/nixpkgs/commit/05382932eaa0016aa3d1b73aa4bb1e467179847f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23413805837

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500959-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h6ghfw9ahragz8lnwa3a6kxh18r2s9fd-dotenvx-1.57.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500959-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gp4gyjnx5sdzh2i39bdc6qxlx0l6l4pz-dotenvx-1.57.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500959-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/60qhdzcbqwl3vna8r3gy4xac0j0d10qm-dotenvx-1.57.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500959-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j9kpvk2221k7b2rh3j5z0jcfvn8y8d8j-dotenvx-1.57.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dotenvx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dotenvx

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- dotenvx

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- dotenvx
