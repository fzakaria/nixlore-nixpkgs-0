From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-hostname: 0-unstable-2026-03-08 -> 0-unstable-2026-04-16
Date: Sat, 18 Apr 2026 15:38:32 +0000
Message-ID: <502654.c4274016966@nixpkgs.nixlore.dev>
In-Reply-To: <502654@nixpkgs.nixlore.dev>
References: <502654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502654#issuecomment-4274016966
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502654`
Commit: [`e2a86ab719a83fcec4ef76f7ae18170be53d8dc0`](https://github.com/NixOS/nixpkgs/commit/e2a86ab719a83fcec4ef76f7ae18170be53d8dc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2a86ab719a83fcec4ef76f7ae18170be53d8dc0..pull/502654/head))
Merge: [`ad07d67c3717e57f430aa7b8097bd0047b1b4745`](https://github.com/NixOS/nixpkgs/commit/ad07d67c3717e57f430aa7b8097bd0047b1b4745)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24607787751

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502654-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n4r07pwxn47zm0dlfzhsh8iny4487b4a-uutils-hostname-0-unstable-2026-04-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502654-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a32az5a8m1pb6qn195jzp6lq86cd3fv5-uutils-hostname-0-unstable-2026-04-16
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502654-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mxcjjlsxckrxhlcfrhh5wj42d2impxp7-uutils-hostname-0-unstable-2026-04-16
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502654-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dliv32vjkh7i4064ylxbryxgh050clij-uutils-hostname-0-unstable-2026-04-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-hostname

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-hostname

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- uutils-hostname

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- uutils-hostname
