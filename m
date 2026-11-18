From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: 21.1.2 -> 21.2
Date: Wed, 18 Nov 2026 19:08:07 +0000
Message-ID: <589299.c6988705190@nixpkgs.nixlore.dev>
In-Reply-To: <589299@nixpkgs.nixlore.dev>
References: <589299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589299#issuecomment-6988705190
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589299`
Commit: [`251cdcf3ed83e28b4dec8d20142bbc9b9ecc70fc`](https://github.com/NixOS/nixpkgs/commit/251cdcf3ed83e28b4dec8d20142bbc9b9ecc70fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/251cdcf3ed83e28b4dec8d20142bbc9b9ecc70fc..pull/589299/head))
Merge: [`a233ac46689220262177e3e4a77b5a7304d0b700`](https://github.com/NixOS/nixpkgs/commit/a233ac46689220262177e3e4a77b5a7304d0b700)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44373183544/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bvh4qymjk2r2rakbc575y7rmphcv4r6-davinci-resolve-studio-21.2 \
  /nix/store/2qp4006fvlaycv2z4x4s42h4dyvbfccb-davinci-resolve-21.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- davinci-resolve-studio
- davinci-resolve
