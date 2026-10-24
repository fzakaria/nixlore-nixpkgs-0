From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.42-unstable-2026-08-15 -> 0.0.43-unstable-2026-10-23
Date: Sat, 24 Oct 2026 22:28:43 +0000
Message-ID: <561837.c6390333117@nixpkgs.nixlore.dev>
In-Reply-To: <561837@nixpkgs.nixlore.dev>
References: <561837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561837#issuecomment-6390333117
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561837`
Commit: [`63f7949b7dbc4291f9b4f460bfd3154b6b5be0d8`](https://github.com/NixOS/nixpkgs/commit/63f7949b7dbc4291f9b4f460bfd3154b6b5be0d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63f7949b7dbc4291f9b4f460bfd3154b6b5be0d8..pull/561837/head))
Merge: [`3205b44aa1a9eada51e7da99d756611d55b96cde`](https://github.com/NixOS/nixpkgs/commit/3205b44aa1a9eada51e7da99d756611d55b96cde)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40136756478/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/83ml8krqyj46pizbp3crk9bz4l64fhrg-rpcs3-0.0.43-unstable-2026-10-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mr1gnk9bdfl90vlw4ar1wwv2sw4bsw63-rpcs3-0.0.43-unstable-2026-10-23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rpcs3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rpcs3
