From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.biomejs.biome: 2026.8.190716 -> 2026.11.20920
Date: Fri, 30 Oct 2026 12:48:31 +0000
Message-ID: <578603.c6523220854@nixpkgs.nixlore.dev>
In-Reply-To: <578603@nixpkgs.nixlore.dev>
References: <578603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578603#issuecomment-6523220854
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578603`
Commit: [`aeb4e830162d32d0b73db11751ca6541ddb767c8`](https://github.com/NixOS/nixpkgs/commit/aeb4e830162d32d0b73db11751ca6541ddb767c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aeb4e830162d32d0b73db11751ca6541ddb767c8..pull/578603/head))
Merge: [`ce0282529b4609a221b426561236cf389916eb19`](https://github.com/NixOS/nixpkgs/commit/ce0282529b4609a221b426561236cf389916eb19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41057257787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjvld83f95jn2fixmdn9r8cpma9bkb6s-vscode-extension-biomejs-biome-2026.10.241124
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jg999gdh77j0d4vc2hyaikz71r3kw39-vscode-extension-biomejs-biome-2026.10.241124
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x7zl6bckhjypmpdln3qc8v6vkshjbf2v-vscode-extension-biomejs-biome-2026.10.241124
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
