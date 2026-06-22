From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: 1.2.0 -> 1.2.1
Date: Mon, 22 Jun 2026 06:25:55 +0000
Message-ID: <534154.c4765502853@nixpkgs.nixlore.dev>
In-Reply-To: <534154@nixpkgs.nixlore.dev>
References: <534154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534154#issuecomment-4765502853
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534154`
Commit: [`97cac02bf18fb64028895aef43019a550cbf2216`](https://github.com/NixOS/nixpkgs/commit/97cac02bf18fb64028895aef43019a550cbf2216) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97cac02bf18fb64028895aef43019a550cbf2216..pull/534154/head))
Merge: [`1ca1c87e418bb978bb66fc23f195c3bfaf6fab19`](https://github.com/NixOS/nixpkgs/commit/1ca1c87e418bb978bb66fc23f195c3bfaf6fab19)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/27933753099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/lzsdl0y376dipwp4a1s2fqdjvc3f3rnc-pam_rssh-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/vw31w5alij9kfxn9g5cawqhb0fgyzchd-pam_rssh-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pam_rssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pam_rssh
