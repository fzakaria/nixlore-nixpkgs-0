From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solvespace: 3.2 -> 3.3
Date: Sun, 25 Oct 2026 00:34:34 +0000
Message-ID: <576751.c6391474261@nixpkgs.nixlore.dev>
In-Reply-To: <576751@nixpkgs.nixlore.dev>
References: <576751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576751#issuecomment-6391474261
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576751`
Commit: [`cdfdf5ed987a6e047175a16b594338ad3009c930`](https://github.com/NixOS/nixpkgs/commit/cdfdf5ed987a6e047175a16b594338ad3009c930) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdfdf5ed987a6e047175a16b594338ad3009c930..pull/576751/head))
Merge: [`ced5011cff64d1e3090b44977bd751f8920f9a4c`](https://github.com/NixOS/nixpkgs/commit/ced5011cff64d1e3090b44977bd751f8920f9a4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146882886/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4il5zdxshanzh3aqnk6p9qjwcpb8485-solvespace-3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqhmd7qpmgkqds3gzqhdgv75m9v5c95s-solvespace-3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- solvespace

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- solvespace
