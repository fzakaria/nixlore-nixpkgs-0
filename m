From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.biomejs.biome: 2026.8.190716 -> 2026.11.20920
Date: Sat, 07 Nov 2026 10:38:21 +0000
Message-ID: <578603.c6705718318@nixpkgs.nixlore.dev>
In-Reply-To: <578603@nixpkgs.nixlore.dev>
References: <578603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578603#issuecomment-6705718318
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 578603`
Commit: [`010d51a432e4c08139b028b99ed10e895db0e3b3`](https://github.com/NixOS/nixpkgs/commit/010d51a432e4c08139b028b99ed10e895db0e3b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/010d51a432e4c08139b028b99ed10e895db0e3b3..pull/578603/head))
Merge: [`1a2249600593035a157e8f7bbd8f7d6de2a70a42`](https://github.com/NixOS/nixpkgs/commit/1a2249600593035a157e8f7bbd8f7d6de2a70a42)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42364573589/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2f07njmaql2v5h9s0jqg2vykq9ankql-vscode-extension-biomejs-biome-2026.11.20920
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zw1clka0zfr4rrwg6jr0j73my78aiywm-vscode-extension-biomejs-biome-2026.11.20920
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmal1vra35xgl1w5w1m041l62hl3nzc6-vscode-extension-biomejs-biome-2026.11.20920
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.biomejs.biome

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.biomejs.biome

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.biomejs.biome
