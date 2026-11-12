From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framework-control: 0.5.4 -> 0.5.5
Date: Thu, 12 Nov 2026 15:24:06 +0000
Message-ID: <586939.c6827760473@nixpkgs.nixlore.dev>
In-Reply-To: <586939@nixpkgs.nixlore.dev>
References: <586939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586939#issuecomment-6827760473
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586939`
Commit: [`57f103b5d9c528ee82abdf0d6cd3e935ddcf3bc1`](https://github.com/NixOS/nixpkgs/commit/57f103b5d9c528ee82abdf0d6cd3e935ddcf3bc1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57f103b5d9c528ee82abdf0d6cd3e935ddcf3bc1..pull/586939/head))
Merge: [`a5c8a0c6624229cd7f2d4248670adf6476094ba9`](https://github.com/NixOS/nixpkgs/commit/a5c8a0c6624229cd7f2d4248670adf6476094ba9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43246022259/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i2gi8fkr0yxlc0jnxlxdkkdzcrcxj76s-framework-control-0.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- framework-control
