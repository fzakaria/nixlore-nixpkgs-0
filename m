From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xlights: 2026.16 -> 2026.18
Date: Fri, 23 Oct 2026 00:03:53 +0000
Message-ID: <561364.c6354070307@nixpkgs.nixlore.dev>
In-Reply-To: <561364@nixpkgs.nixlore.dev>
References: <561364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561364#issuecomment-6354070307
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561364`
Commit: [`e094d88e752e80f187484c85dcbb8e6400e04511`](https://github.com/NixOS/nixpkgs/commit/e094d88e752e80f187484c85dcbb8e6400e04511) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e094d88e752e80f187484c85dcbb8e6400e04511..pull/561364/head))
Merge: [`0034862292fb699913e13b10a624cbe8e8128f5f`](https://github.com/NixOS/nixpkgs/commit/0034862292fb699913e13b10a624cbe8e8128f5f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39874268804/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zfmdafjr08rjracz10c9n4jl22irm8vc-xlights-2026.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9wfkm460yjln97hayvvxzhc1sxfmdlxl-xlights-2026.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xlights

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xlights

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
