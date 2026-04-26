From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.36.9 -> 0.37.3
Date: Sun, 26 Apr 2026 01:08:50 +0000
Message-ID: <511316.c4320963387@nixpkgs.nixlore.dev>
In-Reply-To: <511316@nixpkgs.nixlore.dev>
References: <511316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511316#issuecomment-4320963387
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511316`
Commit: [`8078a5d664e7f93aae153de5162afd278f6b1a23`](https://github.com/NixOS/nixpkgs/commit/8078a5d664e7f93aae153de5162afd278f6b1a23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8078a5d664e7f93aae153de5162afd278f6b1a23..pull/511316/head))
Merge: [`cfb009e2c77afdd314120bfa590887ff9096a3d3`](https://github.com/NixOS/nixpkgs/commit/cfb009e2c77afdd314120bfa590887ff9096a3d3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24944758997

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511316-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sylink9w7365x7zkfbfv0fk88kvb2w13-pocketbase-0.37.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511316-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0wczvpbh8li03jxaj30xc6bmrp00kgij-pocketbase-0.37.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511316-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l41wpfhwz4fybfpq655rim9maxsgj02v-pocketbase-0.37.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511316-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mxb2785v2mahg7wckb0dsqb0n00xwsm1-pocketbase-0.37.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pocketbase

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pocketbase

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pocketbase

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pocketbase
