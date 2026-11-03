From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpl-gpu-rt: 26.3.5 -> 26.4.1
Date: Tue, 03 Nov 2026 04:47:41 +0000
Message-ID: <582053.c6595706704@nixpkgs.nixlore.dev>
In-Reply-To: <582053@nixpkgs.nixlore.dev>
References: <582053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582053#issuecomment-6595706704
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582053`
Commit: [`90a2bd59d5f1dd322d13a19b3d3e1c7abf011a53`](https://github.com/NixOS/nixpkgs/commit/90a2bd59d5f1dd322d13a19b3d3e1c7abf011a53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90a2bd59d5f1dd322d13a19b3d3e1c7abf011a53..pull/582053/head))
Merge: [`173c33fede3beccaad23371511c5ac339071965b`](https://github.com/NixOS/nixpkgs/commit/173c33fede3beccaad23371511c5ac339071965b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41579701122/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/38fszbjwxhy4db6qvg2wsdg2liqmdph7-vpl-gpu-rt-26.4.1-dev \
  /nix/store/vr8sazymy93mk3hrhvmpkldfssvngs40-vpl-gpu-rt-26.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vpl-gpu-rt

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
