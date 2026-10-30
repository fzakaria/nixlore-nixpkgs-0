From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commons-bcel: 6.12.0 -> 6.13.0
Date: Fri, 30 Oct 2026 10:17:09 +0000
Message-ID: <579464.c6520316961@nixpkgs.nixlore.dev>
In-Reply-To: <579464@nixpkgs.nixlore.dev>
References: <579464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579464#issuecomment-6520316961
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579464`
Commit: [`aa0b302d090d6fe229c7493f3b41ebe2db6ae83e`](https://github.com/NixOS/nixpkgs/commit/aa0b302d090d6fe229c7493f3b41ebe2db6ae83e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa0b302d090d6fe229c7493f3b41ebe2db6ae83e..pull/579464/head))
Merge: [`f5c0554a0abd1028bb076521c4a0d5e7ce903800`](https://github.com/NixOS/nixpkgs/commit/f5c0554a0abd1028bb076521c4a0d5e7ce903800)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41038205691/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1b65ym1x83gcssws2my5y907g0mpxzqb-commons-bcel-6.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ba0b4r12y675gkl3hxm2895vbkm0i3cd-commons-bcel-6.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5wxqxwa08cndzwi6fcy24s358h46f30r-commons-bcel-6.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- commons-bcel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- commons-bcel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- commons-bcel
