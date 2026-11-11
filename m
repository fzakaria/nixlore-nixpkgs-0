From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ganttproject-bin: 3.3.3316 -> 3.3.3323
Date: Wed, 11 Nov 2026 11:21:58 +0000
Message-ID: <585209.c6794472418@nixpkgs.nixlore.dev>
In-Reply-To: <585209@nixpkgs.nixlore.dev>
References: <585209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585209#issuecomment-6794472418
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585209`
Commit: [`b6e8b946872dcf471f903804accd301c7c5ca83b`](https://github.com/NixOS/nixpkgs/commit/b6e8b946872dcf471f903804accd301c7c5ca83b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6e8b946872dcf471f903804accd301c7c5ca83b..pull/585209/head))
Merge: [`82520952b7405522f01e4ff4f950810ac350cecd`](https://github.com/NixOS/nixpkgs/commit/82520952b7405522f01e4ff4f950810ac350cecd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43010982439/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rna2ribhyzgzsm34qqa1jhlhr7vpxjdz-ganttproject-bin-3.3.3323
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7av1y3h1z6p5a1xyxny9857zgln1ydcw-ganttproject-bin-3.3.3323
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ganttproject-bin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ganttproject-bin
