From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-matter-hub: 2.0.59 -> 2.0.60
Date: Tue, 17 Nov 2026 01:43:37 +0000
Message-ID: <588730.c6935262491@nixpkgs.nixlore.dev>
In-Reply-To: <588730@nixpkgs.nixlore.dev>
References: <588730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588730#issuecomment-6935262491
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588730`
Commit: [`1a784ee2976dca895a4b4b3b8d22ea5488dbbecd`](https://github.com/NixOS/nixpkgs/commit/1a784ee2976dca895a4b4b3b8d22ea5488dbbecd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a784ee2976dca895a4b4b3b8d22ea5488dbbecd..pull/588730/head))
Merge: [`1c1f6863aa15c0c7053b53020f20ecfd9b239e84`](https://github.com/NixOS/nixpkgs/commit/1c1f6863aa15c0c7053b53020f20ecfd9b239e84)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43981093232/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4zlghlwdl608g4bld4c446ms3gy9h1gs-home-assistant-matter-hub-2.0.60
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/accxfv94yvj9r04ibh7n81nk590s30zk-home-assistant-matter-hub-2.0.60
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xz190yjfrhlvdr2284i5yamy6ah1943x-home-assistant-matter-hub-2.0.60
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-matter-hub

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-matter-hub

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- home-assistant-matter-hub
