From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] epson-escpr2: 1.2.36 -> 1.2.37
Date: Thu, 11 Dec 2025 22:00:02 +0000
Message-ID: <469955.c3643955365@nixpkgs.nixlore.dev>
In-Reply-To: <469955@nixpkgs.nixlore.dev>
References: <469955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469955#issuecomment-3643955365
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469955`
Commit: [`905159f604e1443d6db16b0782ae0b5d2c54da18`](https://github.com/NixOS/nixpkgs/commit/905159f604e1443d6db16b0782ae0b5d2c54da18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/905159f604e1443d6db16b0782ae0b5d2c54da18..pull/469955/head))
Merge: [`e044dc7081fd69bd8341aab2ba1ed64046c33167`](https://github.com/NixOS/nixpkgs/commit/e044dc7081fd69bd8341aab2ba1ed64046c33167)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20148614807

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469955-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a8kwjar0gf4i1156gmavb2w670rnh4p4-epson-inkjet-printer-escpr2-1.2.37
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469955-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f1h2rw5xg71mihfw7ilas0i1jqiml61n-epson-inkjet-printer-escpr2-1.2.37
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- epson-escpr2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- epson-escpr2

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
