From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticktick: 8.0.11 -> 8.0.30
Date: Wed, 11 Nov 2026 10:39:42 +0000
Message-ID: <586499.c6793616964@nixpkgs.nixlore.dev>
In-Reply-To: <586499@nixpkgs.nixlore.dev>
References: <586499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586499#issuecomment-6793616964
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586499`
Commit: [`cf91080bf70f28bf10bac2cf4e4d0424098781f1`](https://github.com/NixOS/nixpkgs/commit/cf91080bf70f28bf10bac2cf4e4d0424098781f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf91080bf70f28bf10bac2cf4e4d0424098781f1..pull/586499/head))
Merge: [`852f0aad2fc683048176f4c7a2b603f03f39e641`](https://github.com/NixOS/nixpkgs/commit/852f0aad2fc683048176f4c7a2b603f03f39e641)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005121320/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7f6cmqlaqlwvf0iplrmrvb2gj6cqnhx3-ticktick-8.0.30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0945fji932pk9hnyq9r66656k9jq9n7-ticktick-8.0.30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ticktick

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ticktick
