From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-age: 1.3.4 -> 1.4.0
Date: Tue, 24 Feb 2026 23:50:01 +0000
Message-ID: <493524.c3955391984@nixpkgs.nixlore.dev>
In-Reply-To: <493524@nixpkgs.nixlore.dev>
References: <493524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493524#issuecomment-3955391984
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493524`
Commit: [`bb65210a1425b9ce32d110a370adb9c70a964f82`](https://github.com/NixOS/nixpkgs/commit/bb65210a1425b9ce32d110a370adb9c70a964f82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb65210a1425b9ce32d110a370adb9c70a964f82..pull/493524/head))
Merge: [`c67b3d918b3ab7a454606c1eddab8c79318cb8d0`](https://github.com/NixOS/nixpkgs/commit/c67b3d918b3ab7a454606c1eddab8c79318cb8d0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22374616171

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493524-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pf50gxc2ckslibwcpvc4gw117z53s2pz-paper-age-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493524-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xp4ixcnimypivlh1fn8q1y5gmcmnxxrr-paper-age-1.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493524-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/95xy9ag3q2h4mgpyrhdv31054mc8svma-paper-age-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493524-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q4lcjfb6dkbzfc56f3f6qy5sza09b1m5-paper-age-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- paper-age

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- paper-age

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- paper-age

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- paper-age
