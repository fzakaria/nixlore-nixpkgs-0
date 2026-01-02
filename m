From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ezquake: 3.6.3 -> 3.6.8
Date: Fri, 02 Jan 2026 23:14:35 +0000
Message-ID: <476391.c3706456816@nixpkgs.nixlore.dev>
In-Reply-To: <476391@nixpkgs.nixlore.dev>
References: <476391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476391#issuecomment-3706456816
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476391`
Commit: [`36842f43949decf3b1e984d5470717c766a86a6c`](https://github.com/NixOS/nixpkgs/commit/36842f43949decf3b1e984d5470717c766a86a6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36842f43949decf3b1e984d5470717c766a86a6c..pull/476391/head))
Merge: [`da42085f859f8eab858e41ff3baa37430105b1a8`](https://github.com/NixOS/nixpkgs/commit/da42085f859f8eab858e41ff3baa37430105b1a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20668527669

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476391-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/km3yfjnmhs1m0hsqvmkk9imvy3r6ax5m-ezquake-3.6.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476391-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0i0lma3nh3imkp92h79mzk9qjhv6r6jy-ezquake-3.6.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ezquake

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ezquake
