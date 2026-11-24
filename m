From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ergohaven-entropy: 0.4.0 -> 0.7
Date: Tue, 24 Nov 2026 05:21:26 +0000
Message-ID: <575579.c7122870785@nixpkgs.nixlore.dev>
In-Reply-To: <575579@nixpkgs.nixlore.dev>
References: <575579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575579#issuecomment-7122870785
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 575579`
Commit: [`3736c78d18e126907d4d353a3a706ee58d034639`](https://github.com/NixOS/nixpkgs/commit/3736c78d18e126907d4d353a3a706ee58d034639) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3736c78d18e126907d4d353a3a706ee58d034639..pull/575579/head))
Merge: [`1a3d8c527ef560b4f65412e0b36bec0b25585715`](https://github.com/NixOS/nixpkgs/commit/1a3d8c527ef560b4f65412e0b36bec0b25585715)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45329247613/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lmkjchy1ph9i92mb5bihsyxaha63qrk8-ergohaven-entropy-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8n72z6dvjfmh89raq9yhrhycbjdpzyf-ergohaven-entropy-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ergohaven-entropy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ergohaven-entropy
