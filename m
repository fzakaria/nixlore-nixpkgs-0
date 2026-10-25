From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geonkick: 3.7.0 -> 3.9.0
Date: Sun, 25 Oct 2026 00:32:26 +0000
Message-ID: <576822.c6391455218@nixpkgs.nixlore.dev>
In-Reply-To: <576822@nixpkgs.nixlore.dev>
References: <576822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576822#issuecomment-6391455218
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576822`
Commit: [`36b7fccab61a18cd530abf7dce18d84c1be9c4d8`](https://github.com/NixOS/nixpkgs/commit/36b7fccab61a18cd530abf7dce18d84c1be9c4d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36b7fccab61a18cd530abf7dce18d84c1be9c4d8..pull/576822/head))
Merge: [`8b68c07f1fe10e33957292ddd6a04560dbd2bec4`](https://github.com/NixOS/nixpkgs/commit/8b68c07f1fe10e33957292ddd6a04560dbd2bec4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146689312/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdplgs721hq3d3as3zhmy3z8ywhxxi9n-geonkick-3.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aiiawxadvv2c7zqa62jzz104c12kjmms-geonkick-3.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- geonkick

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- geonkick
