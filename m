From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxvdmtool: init at 0-unstable-2026-01-26
Date: Wed, 21 Jan 2026 07:41:50 +0000
Message-ID: <457079.c3776614722@nixpkgs.nixlore.dev>
In-Reply-To: <457079@nixpkgs.nixlore.dev>
References: <457079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457079#issuecomment-3776614722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457079`
Commit: [`bb72df39df62d595129b759dc714033d4c2bc421`](https://github.com/NixOS/nixpkgs/commit/bb72df39df62d595129b759dc714033d4c2bc421) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb72df39df62d595129b759dc714033d4c2bc421..pull/457079/head))
Merge: [`60eeafcbd283c5c68a287e2d0666e579c40f6566`](https://github.com/NixOS/nixpkgs/commit/60eeafcbd283c5c68a287e2d0666e579c40f6566)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21201154631

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457079-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w7j4mgch7l9vbabf6w4jd3b8qcnzmcc4-tuxvdmtool-0-unstable-2026-01-26
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457079-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4dhic8pqwi0bkcmcak5jy8qibnhrcc5n-tuxvdmtool-0-unstable-2026-01-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tuxvdmtool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tuxvdmtool
