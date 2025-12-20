From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swipe-guess: 0.2.1 -> 0.3.1
Date: Sat, 20 Dec 2025 01:28:11 +0000
Message-ID: <443712.c3677182688@nixpkgs.nixlore.dev>
In-Reply-To: <443712@nixpkgs.nixlore.dev>
References: <443712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443712#issuecomment-3677182688
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443712`
Commit: [`a1e570511921c7449ae536797eb295d7c2821e80`](https://github.com/NixOS/nixpkgs/commit/a1e570511921c7449ae536797eb295d7c2821e80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1e570511921c7449ae536797eb295d7c2821e80..pull/443712/head))
Merge: [`57f0353c46e403db23896e6fa0c608fa261eaa85`](https://github.com/NixOS/nixpkgs/commit/57f0353c46e403db23896e6fa0c608fa261eaa85)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20386028036

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443712-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sf2amdsd3yz8pihmb88prxvmnn8f5r42-swipe-guess-0.3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443712-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8fcjrnrm1fy7xp30l336dw3prfa0bshq-swipe-guess-0.3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443712-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pqjy0l04azbmgl9x2j6rc2jx94q7mgx8-swipe-guess-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443712-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/msqasgpacxsi3qb0xv61i7zdg6mwm4hz-swipe-guess-0.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swipe-guess

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- swipe-guess

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swipe-guess

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swipe-guess
