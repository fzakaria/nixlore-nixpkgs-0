From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.vgmstream: 2026-06-22 -> 2026-11-08
Date: Wed, 11 Nov 2026 10:37:39 +0000
Message-ID: <586502.c6793577957@nixpkgs.nixlore.dev>
In-Reply-To: <586502@nixpkgs.nixlore.dev>
References: <586502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586502#issuecomment-6793577957
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586502`
Commit: [`b53bd59122fd4d38f3fd4ed71b591b25905f9aca`](https://github.com/NixOS/nixpkgs/commit/b53bd59122fd4d38f3fd4ed71b591b25905f9aca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b53bd59122fd4d38f3fd4ed71b591b25905f9aca..pull/586502/head))
Merge: [`46544e738ad56d2d9d95dd85978e771143cb9979`](https://github.com/NixOS/nixpkgs/commit/46544e738ad56d2d9d95dd85978e771143cb9979)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43004822198/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cvg9ygg9nlbib4b5f15mjn8ydfwxf79p-deadbeef-vgmstream-plugin-2026-11-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ay5zw23kxf7bnbf974c84iwsf2lv3fzc-deadbeef-vgmstream-plugin-2026-11-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deadbeefPlugins.vgmstream

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deadbeefPlugins.vgmstream
