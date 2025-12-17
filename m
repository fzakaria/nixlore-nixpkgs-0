From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notesnook: 3.2.4 -> 3.3.5
Date: Wed, 17 Dec 2025 00:46:34 +0000
Message-ID: <462250.c3663075148@nixpkgs.nixlore.dev>
In-Reply-To: <462250@nixpkgs.nixlore.dev>
References: <462250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462250#issuecomment-3663075148
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462250`
Commit: [`39937c4e7543f19ebf671c2785d48995e41837c8`](https://github.com/NixOS/nixpkgs/commit/39937c4e7543f19ebf671c2785d48995e41837c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39937c4e7543f19ebf671c2785d48995e41837c8..pull/462250/head))
Merge: [`fa0d2180b74c2ed8205673f57c27c6d3114343e0`](https://github.com/NixOS/nixpkgs/commit/fa0d2180b74c2ed8205673f57c27c6d3114343e0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20287581342

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462250-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kmg2krfkzl0jbjzyaqzz3hmdr63cg8kb-notesnook-3.3.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462250-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zlsbaf56sw0gqsf4f2qs3qwc34kcznvm-notesnook-3.3.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462250-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gvn0g5g02nfbjcr5qppsnf2zd5brvp70-notesnook-3.3.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462250-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g0p0nm8amh4annbckfnxfsqzz2qhg1kx-notesnook-3.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- notesnook

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- notesnook
