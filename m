From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spinshare: 3.33.0 -> 3.35.1
Date: Wed, 11 Nov 2026 10:48:32 +0000
Message-ID: <586260.c6793793494@nixpkgs.nixlore.dev>
In-Reply-To: <586260@nixpkgs.nixlore.dev>
References: <586260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586260#issuecomment-6793793494
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586260`
Commit: [`7172b9b85daf86de32c39b6569618b22a23a991d`](https://github.com/NixOS/nixpkgs/commit/7172b9b85daf86de32c39b6569618b22a23a991d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7172b9b85daf86de32c39b6569618b22a23a991d..pull/586260/head))
Merge: [`861c835aee71973fec948e66656d95ebe67513cd`](https://github.com/NixOS/nixpkgs/commit/861c835aee71973fec948e66656d95ebe67513cd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43006389009/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/330djkgwx88hy93gm4x5dpmr4w3nkhrm-spinshare-3.35.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spinshare
