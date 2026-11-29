From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: 1.18.8 -> 1.18.9
Date: Sun, 29 Nov 2026 00:14:57 +0000
Message-ID: <594604.c7247980210@nixpkgs.nixlore.dev>
In-Reply-To: <594604@nixpkgs.nixlore.dev>
References: <594604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594604#issuecomment-7247980210
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594604`
Commit: [`f15e52b6d6213b1283ba4c42d0ff0c92b9427b09`](https://github.com/NixOS/nixpkgs/commit/f15e52b6d6213b1283ba4c42d0ff0c92b9427b09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f15e52b6d6213b1283ba4c42d0ff0c92b9427b09..pull/594604/head))
Merge: [`89a7dab53c0d104795f94231b4db3ec950afdfd2`](https://github.com/NixOS/nixpkgs/commit/89a7dab53c0d104795f94231b4db3ec950afdfd2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205260671/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2hdasv1p08z4kwh66qvvvfb8kmxl6inz-maptool-1.18.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- maptool
