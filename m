From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ide: 2.3.10 -> 2.3.11
Date: Fri, 13 Nov 2026 07:03:39 +0000
Message-ID: <587462.c6846511445@nixpkgs.nixlore.dev>
In-Reply-To: <587462@nixpkgs.nixlore.dev>
References: <587462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587462#issuecomment-6846511445
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587462`
Commit: [`5d9561e7d6fe6b23525e8fbea60dd195c350db5d`](https://github.com/NixOS/nixpkgs/commit/5d9561e7d6fe6b23525e8fbea60dd195c350db5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d9561e7d6fe6b23525e8fbea60dd195c350db5d..pull/587462/head))
Merge: [`8efe0eda635d808f513e468f7973a9a06d0a2a8b`](https://github.com/NixOS/nixpkgs/commit/8efe0eda635d808f513e468f7973a9a06d0a2a8b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382761546/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91xrmrwlf0flpxyh0f3xxwvvz1x5xsag-arduino-ide-2.3.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- arduino-ide
