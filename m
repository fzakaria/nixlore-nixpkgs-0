From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copyq: 16.0.0 -> 17.0.0
Date: Fri, 30 Oct 2026 10:08:03 +0000
Message-ID: <569918.c6520156678@nixpkgs.nixlore.dev>
In-Reply-To: <569918@nixpkgs.nixlore.dev>
References: <569918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569918#issuecomment-6520156678
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 569918`
Commit: [`093690baf1e5634b7a3e73a9e856cbc58d1d03f7`](https://github.com/NixOS/nixpkgs/commit/093690baf1e5634b7a3e73a9e856cbc58d1d03f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/093690baf1e5634b7a3e73a9e856cbc58d1d03f7..pull/569918/head))
Merge: [`dca3fbdcd1e8831ceefddc54491ba1eb09983cbc`](https://github.com/NixOS/nixpkgs/commit/dca3fbdcd1e8831ceefddc54491ba1eb09983cbc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41037839204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hyrrq3sw2j1fpraj9qx0wm0vikalfr0a-CopyQ-17.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rla1k3c47lqfmszafjps06bjaikmxr9m-CopyQ-17.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- copyq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- copyq
