From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pegasus-frontend: 0-unstable-2026-10-26 -> 0-unstable-2026-10-29
Date: Wed, 11 Nov 2026 11:34:45 +0000
Message-ID: <584885.c6794722823@nixpkgs.nixlore.dev>
In-Reply-To: <584885@nixpkgs.nixlore.dev>
References: <584885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584885#issuecomment-6794722823
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584885`
Commit: [`4a5bbe0dce7a032b619af5023a1e8bb5657f8610`](https://github.com/NixOS/nixpkgs/commit/4a5bbe0dce7a032b619af5023a1e8bb5657f8610) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a5bbe0dce7a032b619af5023a1e8bb5657f8610..pull/584885/head))
Merge: [`a0bc1996003dcbcbce48ba0e182a55bc7e2f3026`](https://github.com/NixOS/nixpkgs/commit/a0bc1996003dcbcbce48ba0e182a55bc7e2f3026)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43012528101/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hdgny2sl5ji0pllr7b0hkvi1ai89d1b5-pegasus-frontend-0-unstable-2026-10-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzip3bd4f0w973vg8x68i59vzh5f0srp-pegasus-frontend-0-unstable-2026-10-29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pegasus-frontend

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pegasus-frontend
