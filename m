From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 3.22.5 -> 3.22.6
Date: Wed, 11 Nov 2026 11:20:24 +0000
Message-ID: <585269.c6794441991@nixpkgs.nixlore.dev>
In-Reply-To: <585269@nixpkgs.nixlore.dev>
References: <585269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585269#issuecomment-6794441991
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585269`
Commit: [`0ceb4c69e151021275c0314b5343a0fb92bdb4b0`](https://github.com/NixOS/nixpkgs/commit/0ceb4c69e151021275c0314b5343a0fb92bdb4b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ceb4c69e151021275c0314b5343a0fb92bdb4b0..pull/585269/head))
Merge: [`d61782aef953dfdf7a8c5f289c03488e584f6b56`](https://github.com/NixOS/nixpkgs/commit/d61782aef953dfdf7a8c5f289c03488e584f6b56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43010856540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g3xwra7id6g28fafqmwva8m2wynq8vwi-unityhub-3.22.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unityhub
