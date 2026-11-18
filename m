From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amethyst-mod-manager: 2.6.2 -> 2.6.3
Date: Wed, 18 Nov 2026 18:26:44 +0000
Message-ID: <589889.c6987709714@nixpkgs.nixlore.dev>
In-Reply-To: <589889@nixpkgs.nixlore.dev>
References: <589889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589889#issuecomment-6987709714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589889`
Commit: [`dbd1685bb6417cf153a48c3e314a5dc232ca5591`](https://github.com/NixOS/nixpkgs/commit/dbd1685bb6417cf153a48c3e314a5dc232ca5591) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbd1685bb6417cf153a48c3e314a5dc232ca5591..pull/589889/head))
Merge: [`fcfc2582740970df1928acb3ddcf081ed5e2d398`](https://github.com/NixOS/nixpkgs/commit/fcfc2582740970df1928acb3ddcf081ed5e2d398)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44368648313/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwqsa8ls8jlwg85d4ajfy7kdrg5h0z1r-amethyst-mod-manager-2.6.3 \
  /nix/store/4wghmlz5vbwvl80m8042r3n255ndn9pn-amethyst-mod-manager-2.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- amethyst-mod-manager
- amethyst-mod-manager-unfree
