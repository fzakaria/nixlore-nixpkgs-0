From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtree: 0.1.0-unstable-2025-06-10 -> 0-unstable-2025-06-10
Date: Fri, 30 Oct 2026 06:03:44 +0000
Message-ID: <579629.c6516172502@nixpkgs.nixlore.dev>
In-Reply-To: <579629@nixpkgs.nixlore.dev>
References: <579629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579629#issuecomment-6516172502
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579629`
Commit: [`8b20bcf8d8119c4f84b57c385d053727e7a77051`](https://github.com/NixOS/nixpkgs/commit/8b20bcf8d8119c4f84b57c385d053727e7a77051) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b20bcf8d8119c4f84b57c385d053727e7a77051..pull/579629/head))
Merge: [`29a1ecd3862abde3380bb1e3a11f1ff5d0b92e34`](https://github.com/NixOS/nixpkgs/commit/29a1ecd3862abde3380bb1e3a11f1ff5d0b92e34)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011695455/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zk4kh1w6fdv8n8dfw4vaqk1rcwqshc0z-memtree-0-unstable-2025-06-10 \
  /nix/store/g4r1x43mpqfqxvadgah08ixw1pgribrw-memtree-0-unstable-2025-06-10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jdail0g03idwxbajmdynd5jbd84xix6q-memtree-0-unstable-2025-06-10-dist \
  /nix/store/yfvr7imsj17592qkbwh0pw1ag5jgq89f-memtree-0-unstable-2025-06-10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- memtree

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- memtree
