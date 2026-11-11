From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanilla-wiiu: 0-unstable-2026-09-22 -> 0-unstable-2026-11-05
Date: Wed, 11 Nov 2026 11:23:01 +0000
Message-ID: <585134.c6794492926@nixpkgs.nixlore.dev>
In-Reply-To: <585134@nixpkgs.nixlore.dev>
References: <585134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585134#issuecomment-6794492926
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585134`
Commit: [`962c11b9ccb7dde20aea21829e409e923155c687`](https://github.com/NixOS/nixpkgs/commit/962c11b9ccb7dde20aea21829e409e923155c687) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/962c11b9ccb7dde20aea21829e409e923155c687..pull/585134/head))
Merge: [`3a7c67417e8993b75bd5ee6bc9c8daee065f60da`](https://github.com/NixOS/nixpkgs/commit/3a7c67417e8993b75bd5ee6bc9c8daee065f60da)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43011126268/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/shjflfbvzimv1k3m7idm7s9bd1nwwvaq-vanilla-wiiu-0-unstable-2026-11-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7wcnmnc49qqv9wbgbbcg8cs71q3nwrvb-vanilla-wiiu-0-unstable-2026-11-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vanilla-wiiu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vanilla-wiiu
