From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 4.1.0 -> 4.1.4
Date: Mon, 16 Nov 2026 22:19:36 +0000
Message-ID: <586889.c6931101669@nixpkgs.nixlore.dev>
In-Reply-To: <586889@nixpkgs.nixlore.dev>
References: <586889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586889#issuecomment-6931101669
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586889`
Commit: [`2b676b8f14db801ae2c6c46d5129ed357fbee52e`](https://github.com/NixOS/nixpkgs/commit/2b676b8f14db801ae2c6c46d5129ed357fbee52e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b676b8f14db801ae2c6c46d5129ed357fbee52e..pull/586889/head))
Merge: [`268b126094b19a9574c182d44fa93c9cd6b810e9`](https://github.com/NixOS/nixpkgs/commit/268b126094b19a9574c182d44fa93c9cd6b810e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43968561695/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ixampbg5jzkybmwyrljr78vj6g2g8ikd-morgen-4.1.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- morgen
