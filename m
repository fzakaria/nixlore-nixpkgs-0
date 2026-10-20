From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydralauncher: 4.1.5 -> 4.1.6
Date: Tue, 20 Oct 2026 10:58:42 +0000
Message-ID: <573816.c6289336053@nixpkgs.nixlore.dev>
In-Reply-To: <573816@nixpkgs.nixlore.dev>
References: <573816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573816#issuecomment-6289336053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573816`
Commit: [`efebd11d4a640142d4bcc5971ccbd17a1a054be2`](https://github.com/NixOS/nixpkgs/commit/efebd11d4a640142d4bcc5971ccbd17a1a054be2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/efebd11d4a640142d4bcc5971ccbd17a1a054be2..pull/573816/head))
Merge: [`dc7fd49b1a7bb0591cc1588eaa3b2e30edf040f9`](https://github.com/NixOS/nixpkgs/commit/dc7fd49b1a7bb0591cc1588eaa3b2e30edf040f9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39410842441/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yw99kzchdw94sl9w7prsz0vj82vkv8ph-hydralauncher-4.1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pwb2n2awi3bz5p5hxgnfsv168bbajg7-hydralauncher-4.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hydralauncher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hydralauncher

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
