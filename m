From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: 6.0.5707 -> 6.0.5841
Date: Tue, 20 Oct 2026 23:05:18 +0000
Message-ID: <572029.c6303765759@nixpkgs.nixlore.dev>
In-Reply-To: <572029@nixpkgs.nixlore.dev>
References: <572029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572029#issuecomment-6303765759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572029`
Commit: [`e141e446abe4c600ec881bb2515c224ed49eb9f6`](https://github.com/NixOS/nixpkgs/commit/e141e446abe4c600ec881bb2515c224ed49eb9f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e141e446abe4c600ec881bb2515c224ed49eb9f6..pull/572029/head))
Merge: [`8cb0b37fd9f895cd768882007092346445e6d90d`](https://github.com/NixOS/nixpkgs/commit/8cb0b37fd9f895cd768882007092346445e6d90d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39505302701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rnnqsplhinmf2ijj4qab7mca5c8iml6s-subsurface-6.0.5738
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/79s20ka40j2kl5ykqc0ikkpimqzylknk-subsurface-6.0.5738
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- subsurface

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- subsurface

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
