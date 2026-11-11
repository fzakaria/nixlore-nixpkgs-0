From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newlab-plugins: 0-unstable-2025-08-15 -> stn-v7.0.3-unstable-2026-10-27
Date: Wed, 11 Nov 2026 11:49:52 +0000
Message-ID: <584779.c6795018811@nixpkgs.nixlore.dev>
In-Reply-To: <584779@nixpkgs.nixlore.dev>
References: <584779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584779#issuecomment-6795018811
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584779`
Commit: [`968df56bfe175b299ec892c9b3af9bda8bbaea95`](https://github.com/NixOS/nixpkgs/commit/968df56bfe175b299ec892c9b3af9bda8bbaea95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/968df56bfe175b299ec892c9b3af9bda8bbaea95..pull/584779/head))
Merge: [`93781b7c82d0b78a34b9b67d2fad4f3149d890c3`](https://github.com/NixOS/nixpkgs/commit/93781b7c82d0b78a34b9b67d2fad4f3149d890c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43013133988/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mi0c6gln0kdi7xmai1awpji9q51zgcjk-newlab-plugins-stn-v7.0.3-unstable-2026-10-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xs0hlv991j8dbzlzk09nr3cvqrp878j-newlab-plugins-stn-v7.0.3-unstable-2026-10-27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- newlab-plugins

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- newlab-plugins
