From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit-machines: 358 -> 359
Date: Fri, 30 Oct 2026 05:04:41 +0000
Message-ID: <580799.c6515428185@nixpkgs.nixlore.dev>
In-Reply-To: <580799@nixpkgs.nixlore.dev>
References: <580799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580799#issuecomment-6515428185
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580799`
Commit: [`af77692ea84d7f3525cdf4aaf3b225b0d232d161`](https://github.com/NixOS/nixpkgs/commit/af77692ea84d7f3525cdf4aaf3b225b0d232d161) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af77692ea84d7f3525cdf4aaf3b225b0d232d161..pull/580799/head))
Merge: [`d8c44a964b98542f3933327c23e548df012d0a22`](https://github.com/NixOS/nixpkgs/commit/d8c44a964b98542f3933327c23e548df012d0a22)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006178856/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9p9cwshggfdgpy9x28qn54dy18xw5wws-cockpit-machines-359
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m85pyl3gij0bfria9kmsvdygr6615grb-cockpit-machines-359
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cockpit-machines

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cockpit-machines
