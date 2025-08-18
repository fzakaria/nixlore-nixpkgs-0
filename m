From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmsdos: init at unstable-2021-02-06
Date: Mon, 18 Aug 2025 02:39:55 +0000
Message-ID: <433974.c3194917272@nixpkgs.nixlore.dev>
In-Reply-To: <433974@nixpkgs.nixlore.dev>
References: <433974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433974#issuecomment-3194917272
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433974`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17029451295

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433974-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nsprw87hrclvcw30pfk1nj8f49bm3snb-dmsdos-unstable-2021-02-06
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433974-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l29c9d0fi3qys0nq6fy3rdjdl7lbj2mr-dmsdos-unstable-2021-02-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dmsdos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dmsdos

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
