From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-termfilechooser: 1.4.3 -> 1.5.0
Date: Tue, 03 Nov 2026 06:52:39 +0000
Message-ID: <579255.c6597387659@nixpkgs.nixlore.dev>
In-Reply-To: <579255@nixpkgs.nixlore.dev>
References: <579255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579255#issuecomment-6597387659
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579255`
Commit: [`85ea05aef7402f4107205d59bf0b27b6f28ba467`](https://github.com/NixOS/nixpkgs/commit/85ea05aef7402f4107205d59bf0b27b6f28ba467) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85ea05aef7402f4107205d59bf0b27b6f28ba467..pull/579255/head))
Merge: [`9b2d241ff8affda2f01b96e75c343cf7020def3d`](https://github.com/NixOS/nixpkgs/commit/9b2d241ff8affda2f01b96e75c343cf7020def3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41592417098/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/29c6h2xw9rm2jifiacbya73xfcaj5qds-xdg-desktop-portal-termfilechooser-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03lgqk2zcay75rnmhg2rnf8vjpcbk1js-xdg-desktop-portal-termfilechooser-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xdg-desktop-portal-termfilechooser

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xdg-desktop-portal-termfilechooser
