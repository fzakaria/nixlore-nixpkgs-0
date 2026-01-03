From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfxreconstruct: 1.0.4 -> 1.0.4-unstable-2025-10-30
Date: Sat, 03 Jan 2026 16:22:32 +0000
Message-ID: <456742.c3707171294@nixpkgs.nixlore.dev>
In-Reply-To: <456742@nixpkgs.nixlore.dev>
References: <456742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456742#issuecomment-3707171294
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456742`
Commit: [`7a266d24eed394b7869926e91c3fdf250ee06e33`](https://github.com/NixOS/nixpkgs/commit/7a266d24eed394b7869926e91c3fdf250ee06e33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a266d24eed394b7869926e91c3fdf250ee06e33..pull/456742/head))
Merge: [`b99fc095f7d934a1e23d4d6a67cca1facc18a04f`](https://github.com/NixOS/nixpkgs/commit/b99fc095f7d934a1e23d4d6a67cca1facc18a04f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20679675713

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456742-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qac06ccpmkaih1sjj5g56bh7ck8pfqmc-gfxreconstruct-1.0.4-unstable-2025-10-30
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456742-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ai2kq9cw0vpawbqy36ia6h3c201vmgrs-gfxreconstruct-1.0.4-unstable-2025-10-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gfxreconstruct

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gfxreconstruct
