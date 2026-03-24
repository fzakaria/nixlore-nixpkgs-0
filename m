From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidginPackages.purple-lurch: fix build
Date: Tue, 24 Mar 2026 00:48:40 +0000
Message-ID: <502876.c4114658611@nixpkgs.nixlore.dev>
In-Reply-To: <502876@nixpkgs.nixlore.dev>
References: <502876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502876#issuecomment-4114658611
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502876`
Commit: [`b047913e147a3117562e7f16680fff822b3c7b95`](https://github.com/NixOS/nixpkgs/commit/b047913e147a3117562e7f16680fff822b3c7b95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b047913e147a3117562e7f16680fff822b3c7b95..pull/502876/head))
Merge: [`85809b3875c683a99eaa65bc91c599babcd4bf86`](https://github.com/NixOS/nixpkgs/commit/85809b3875c683a99eaa65bc91c599babcd4bf86)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467538280

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502876-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0y91c72w8hdbvvbfyfn9p37wn3s5i92x-purple-lurch-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502876-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bq9hya1zrzqc3ylck3423fjwv6mrhx48-purple-lurch-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pidginPackages.purple-lurch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pidginPackages.purple-lurch
