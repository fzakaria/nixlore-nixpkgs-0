From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: 0.28.1 -> 0.29.0
Date: Sun, 01 Feb 2026 18:10:04 +0000
Message-ID: <483744.c3831640933@nixpkgs.nixlore.dev>
In-Reply-To: <483744@nixpkgs.nixlore.dev>
References: <483744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483744#issuecomment-3831640933
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483744`
Commit: [`db5b43ce5bb08e5120c104a35854237ca537c996`](https://github.com/NixOS/nixpkgs/commit/db5b43ce5bb08e5120c104a35854237ca537c996) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db5b43ce5bb08e5120c104a35854237ca537c996..pull/483744/head))
Merge: [`fbe4379769f779a3e2ecad586de279ff260d45a8`](https://github.com/NixOS/nixpkgs/commit/fbe4379769f779a3e2ecad586de279ff260d45a8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21567597628

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483744-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5k64969lbqvi0rvww6dfvfj0idcnymx2-github-mcp-server-0.29.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483744-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qykhwv1jhxmaz6fzvbwnnxrlx8437k2p-github-mcp-server-0.29.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483744-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mgsnc1pxid2wfhkxsqbglknx8jdhm6z5-github-mcp-server-0.29.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483744-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4bl2kqf6jpasqq8f9wyqcjnlwlgxv68z-github-mcp-server-0.29.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- github-mcp-server
