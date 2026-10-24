From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defmt-print: 1.1.0 -> 1.2.0
Date: Sat, 24 Oct 2026 22:35:45 +0000
Message-ID: <578416.c6390398353@nixpkgs.nixlore.dev>
In-Reply-To: <578416@nixpkgs.nixlore.dev>
References: <578416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578416#issuecomment-6390398353
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578416`
Commit: [`667776fadfbbf2f40280b520117457d2d84f6bec`](https://github.com/NixOS/nixpkgs/commit/667776fadfbbf2f40280b520117457d2d84f6bec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/667776fadfbbf2f40280b520117457d2d84f6bec..pull/578416/head))
Merge: [`19fb1b5098d65ef64136c9a162f23db4089637c1`](https://github.com/NixOS/nixpkgs/commit/19fb1b5098d65ef64136c9a162f23db4089637c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138885361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zp5h5bnhiz9in6v5q8i6f70islhx4h43-defmt-print-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdhajbnffpwbmlyw9vsxa4vmnnmhld89-defmt-print-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- defmt-print

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- defmt-print
