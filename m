From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: 4.2.1 -> 4.3.1
Date: Sun, 25 Oct 2026 03:33:36 +0000
Message-ID: <575887.c6393000885@nixpkgs.nixlore.dev>
In-Reply-To: <575887@nixpkgs.nixlore.dev>
References: <575887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575887#issuecomment-6393000885
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 575887`
Commit: [`2ce5a2101df8b1397478ab087a6510fd5c3b2bd8`](https://github.com/NixOS/nixpkgs/commit/2ce5a2101df8b1397478ab087a6510fd5c3b2bd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ce5a2101df8b1397478ab087a6510fd5c3b2bd8..pull/575887/head))
Merge: [`c9749655fe88bf3c322567b90b95240c524f90a2`](https://github.com/NixOS/nixpkgs/commit/c9749655fe88bf3c322567b90b95240c524f90a2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40158215182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wyhp6v9h62khh9vadn1pzwwf6ml80hvi-muse-sequencer-4.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilwm6rrrcr3axhmy1ld0n66qwkia1i6h-muse-sequencer-4.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- muse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- muse
