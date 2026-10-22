From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.42-unstable-2026-08-15 -> 0.0.43-unstable-2026-10-23
Date: Thu, 22 Oct 2026 22:23:06 +0000
Message-ID: <561837.c6352617126@nixpkgs.nixlore.dev>
In-Reply-To: <561837@nixpkgs.nixlore.dev>
References: <561837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561837#issuecomment-6352617126
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561837`
Commit: [`6373fad5e2bae8b5d9e4de09d89f3bbdbe33bdca`](https://github.com/NixOS/nixpkgs/commit/6373fad5e2bae8b5d9e4de09d89f3bbdbe33bdca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6373fad5e2bae8b5d9e4de09d89f3bbdbe33bdca..pull/561837/head))
Merge: [`3ba273a7384e7ae86ed82bc5b24eda546b2195c8`](https://github.com/NixOS/nixpkgs/commit/3ba273a7384e7ae86ed82bc5b24eda546b2195c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39854054489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9zk9b7mlvx9a9bbblc35xf23y04w2sj9-rpcs3-0.0.43-unstable-2026-10-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2dwb5g5kxbyxz7p7b61hdbvwgcfvh531-rpcs3-0.0.43-unstable-2026-10-11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rpcs3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rpcs3

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
