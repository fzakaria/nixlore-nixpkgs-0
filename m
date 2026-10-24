From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seadrive-fuse: 3.0.26 -> 3.0.27
Date: Sat, 24 Oct 2026 23:53:47 +0000
Message-ID: <577531.c6391103486@nixpkgs.nixlore.dev>
In-Reply-To: <577531@nixpkgs.nixlore.dev>
References: <577531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577531#issuecomment-6391103486
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577531`
Commit: [`54d5a86e7ff43a4f5ffb7bd86a771c0eb2cc37b2`](https://github.com/NixOS/nixpkgs/commit/54d5a86e7ff43a4f5ffb7bd86a771c0eb2cc37b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54d5a86e7ff43a4f5ffb7bd86a771c0eb2cc37b2..pull/577531/head))
Merge: [`a8c2f973a7abfa4ce24e2f8baafd09ff5ff7c7ae`](https://github.com/NixOS/nixpkgs/commit/a8c2f973a7abfa4ce24e2f8baafd09ff5ff7c7ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40144264325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zs91ycni7sz3hhhg74bwhjijm9nli5zy-seadrive-fuse-3.0.27 \
  /nix/store/pfsv42pnvskm33pck0qd1yw41fhf6y5x-seadrive-gui-3.0.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7g84yj9ab460yd5qhc6676hrs9pxws9-seadrive-gui-3.0.26 \
  /nix/store/knwwwrkb4rs1bmh6487rsfpdrf6ccxsq-seadrive-fuse-3.0.27
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- seadrive-fuse
- seadrive-gui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- seadrive-fuse
- seadrive-gui
