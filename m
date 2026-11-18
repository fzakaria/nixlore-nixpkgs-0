From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snabb: 2024.08 -> 2026.11
Date: Wed, 18 Nov 2026 18:39:23 +0000
Message-ID: <589512.c6988019022@nixpkgs.nixlore.dev>
In-Reply-To: <589512@nixpkgs.nixlore.dev>
References: <589512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589512#issuecomment-6988019022
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589512`
Commit: [`62478cdc51256adf29b49caa54e0c9f9273140c9`](https://github.com/NixOS/nixpkgs/commit/62478cdc51256adf29b49caa54e0c9f9273140c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62478cdc51256adf29b49caa54e0c9f9273140c9..pull/589512/head))
Merge: [`c22cb7dfd987e4a83914ec61b0dde607b27e2c77`](https://github.com/NixOS/nixpkgs/commit/c22cb7dfd987e4a83914ec61b0dde607b27e2c77)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44371620109/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qrzpq4bzicj09jzr39vv7fzb7an809cs-snabb-2026.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snabb
