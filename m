From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.vancluever_acme: 3.2.0 -> 3.3.0
Date: Thu, 12 Nov 2026 15:23:36 +0000
Message-ID: <587203.c6827747546@nixpkgs.nixlore.dev>
In-Reply-To: <587203@nixpkgs.nixlore.dev>
References: <587203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587203#issuecomment-6827747546
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587203`
Commit: [`9080d6b7881a139d092be5f0d6457621bce9468b`](https://github.com/NixOS/nixpkgs/commit/9080d6b7881a139d092be5f0d6457621bce9468b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9080d6b7881a139d092be5f0d6457621bce9468b..pull/587203/head))
Merge: [`4498b9d762dbeac686dda63ab1cf2b29baca8289`](https://github.com/NixOS/nixpkgs/commit/4498b9d762dbeac686dda63ab1cf2b29baca8289)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43241882228/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk563qrh8nnqagrfphr1qwhjbp6v1py3-terraform-provider-acme-3.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/samzfrq5vw6bh5yvmvx6q1kkm2hlczk2-terraform-provider-acme-3.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5qaglfqi6lmq3lnq4h3mkwgcifv8v2cr-terraform-provider-acme-3.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.vancluever_acme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terraform-providers.vancluever_acme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terraform-providers.vancluever_acme
