From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages-cli: 1.8.0 -> 1.8.2
Date: Sun, 26 Apr 2026 20:48:06 +0000
Message-ID: <512928.c4322967233@nixpkgs.nixlore.dev>
In-Reply-To: <512928@nixpkgs.nixlore.dev>
References: <512928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512928#issuecomment-4322967233
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512928`
Commit: [`fd5339857fe3a3dbe8af4ba4b8e41fc78715aac0`](https://github.com/NixOS/nixpkgs/commit/fd5339857fe3a3dbe8af4ba4b8e41fc78715aac0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd5339857fe3a3dbe8af4ba4b8e41fc78715aac0..pull/512928/head))
Merge: [`7327da8df5db504c6000fcda8f472bd0ed9c610b`](https://github.com/NixOS/nixpkgs/commit/7327da8df5db504c6000fcda8f472bd0ed9c610b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24966159865

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512928-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j8wdy4bmwxc81x99yrc3s454pyak02zp-git-pages-cli-1.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512928-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n0d9ffgf1mdp8661y60snd3m0l3x0idd-git-pages-cli-1.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512928-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bd5fjbdd9gxilxl1ipipq53ras1cxsdg-git-pages-cli-1.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512928-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/faaqxak5hl5b83f4dn4b8ywp4aqa27xr-git-pages-cli-1.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-pages-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-pages-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-pages-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- git-pages-cli
