From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-non-spatial-input: 0.51.1 -> 0.52.0
Date: Wed, 21 Oct 2026 09:17:41 +0000
Message-ID: <570329.c6312459226@nixpkgs.nixlore.dev>
In-Reply-To: <570329@nixpkgs.nixlore.dev>
References: <570329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570329#issuecomment-6312459226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570329`
Commit: [`4340f6fa361ee230c5435ebd238c5edbcfb6f58d`](https://github.com/NixOS/nixpkgs/commit/4340f6fa361ee230c5435ebd238c5edbcfb6f58d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4340f6fa361ee230c5435ebd238c5edbcfb6f58d..pull/570329/head))
Merge: [`0fda661917f60b38add890699d0174448266f5b0`](https://github.com/NixOS/nixpkgs/commit/0fda661917f60b38add890699d0174448266f5b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39574644563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbqwbyg9hqx6yvf7ad2l5pmh69hyqyar-stardust-xr-non-spatial-input-0.52.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/whga06ds7m6724qjx33m46yb0748f0r2-stardust-xr-non-spatial-input-0.52.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stardust-xr-non-spatial-input

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stardust-xr-non-spatial-input

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
