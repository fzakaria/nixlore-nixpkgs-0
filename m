From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-utils: 29.0.1 -> 30.0.2
Date: Sun, 22 Nov 2026 10:01:26 +0000
Message-ID: <591496.c7077520952@nixpkgs.nixlore.dev>
In-Reply-To: <591496@nixpkgs.nixlore.dev>
References: <591496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591496#issuecomment-7077520952
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591496`
Commit: [`a215e86e203c75b64c082613240751ec13f6370c`](https://github.com/NixOS/nixpkgs/commit/a215e86e203c75b64c082613240751ec13f6370c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a215e86e203c75b64c082613240751ec13f6370c..pull/591496/head))
Merge: [`71cda7627d3a45ba980cbf164699e4ca60658253`](https://github.com/NixOS/nixpkgs/commit/71cda7627d3a45ba980cbf164699e4ca60658253)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45007792419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4vxaq1aj16nnp15jq0ij2hfg1jdn768-wgpu-utils-30.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7qp2r2sgavkfwn9x2kcvw390531wy5q2-wgpu-utils-30.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/impwr59n9994idvblzjm9qb4b5zflyy5-wgpu-utils-30.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wgpu-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wgpu-utils

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wgpu-utils
