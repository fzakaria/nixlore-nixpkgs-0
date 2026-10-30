From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4-dev: 4212 -> 4214
Date: Fri, 30 Oct 2026 10:15:42 +0000
Message-ID: <568052.c6520291039@nixpkgs.nixlore.dev>
In-Reply-To: <568052@nixpkgs.nixlore.dev>
References: <568052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568052#issuecomment-6520291039
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 568052`
Commit: [`1f0044c82968a2a839d7b4a6d1149e38e6872d26`](https://github.com/NixOS/nixpkgs/commit/1f0044c82968a2a839d7b4a6d1149e38e6872d26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f0044c82968a2a839d7b4a6d1149e38e6872d26..pull/568052/head))
Merge: [`071b5d90702915d2f1a74ee433a8d48e19bc2dbf`](https://github.com/NixOS/nixpkgs/commit/071b5d90702915d2f1a74ee433a8d48e19bc2dbf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41039131664/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7462fhsz6kd5d430r2cj2hmpcw8n6g9-sublimetext4-4214
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dwv1cyj31q47fs87i4fbmkj791yqsqy2-sublimetext4-4214
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sublime4-dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sublime4-dev
