From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftwm: init at 0.21.0,nixos/driftwm: init
Date: Sat, 21 Mar 2026 07:16:13 +0000
Message-ID: <501860.c4102747573@nixpkgs.nixlore.dev>
In-Reply-To: <501860@nixpkgs.nixlore.dev>
References: <501860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501860#issuecomment-4102747573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501860`
Commit: [`2d8daa0c412d0487dc56455fc8032c388bdf4d81`](https://github.com/NixOS/nixpkgs/commit/2d8daa0c412d0487dc56455fc8032c388bdf4d81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d8daa0c412d0487dc56455fc8032c388bdf4d81..pull/501860/head))
Merge: [`3e256e686a04e038047feb510e3a5d6204b73ece`](https://github.com/NixOS/nixpkgs/commit/3e256e686a04e038047feb510e3a5d6204b73ece)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23374469638

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501860-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7fq54xba4pbkcrmjdsc5xz96sfmqdw2m-driftwm-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501860-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byy3i1jk53y7bi6ym844w8pg0yf5c1sb-driftwm-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- driftwm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- driftwm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
