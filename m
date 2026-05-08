From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: 1.6.1 -> 1.6.4
Date: Fri, 08 May 2026 15:46:54 +0000
Message-ID: <516049.c4407761238@nixpkgs.nixlore.dev>
In-Reply-To: <516049@nixpkgs.nixlore.dev>
References: <516049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516049#issuecomment-4407761238
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516049`
Commit: [`c353924813cff4671f3e3538c2f67e7bfca9a3d7`](https://github.com/NixOS/nixpkgs/commit/c353924813cff4671f3e3538c2f67e7bfca9a3d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c353924813cff4671f3e3538c2f67e7bfca9a3d7..pull/516049/head))
Merge: [`2d2e09b6ac56ff30ba2204877d402bf102269269`](https://github.com/NixOS/nixpkgs/commit/2d2e09b6ac56ff30ba2204877d402bf102269269)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25564676067

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516049-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w1wz7nk1a95f58rl0lxp7s120gx3vz9b-lubelogger-1.6.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516049-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1xkf0gwspdqkf7f1k0g7a9c1dxr536qs-lubelogger-1.6.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516049-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fw1848vazxz8vlfrjzllzxzybxxk4iz5-lubelogger-1.6.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516049-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sc89i7y38rk1cxx1fm6hh8nr4lq5pmzb-lubelogger-1.6.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lubelogger

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lubelogger

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lubelogger

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lubelogger
