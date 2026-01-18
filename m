From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: 0.24.3 -> 0.24.4
Date: Sun, 18 Jan 2026 19:18:10 +0000
Message-ID: <480946.c3765634308@nixpkgs.nixlore.dev>
In-Reply-To: <480946@nixpkgs.nixlore.dev>
References: <480946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480946#issuecomment-3765634308
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480946`
Commit: [`1ef5bc4c36021cd376d3e9534c8c419cbded06a1`](https://github.com/NixOS/nixpkgs/commit/1ef5bc4c36021cd376d3e9534c8c419cbded06a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ef5bc4c36021cd376d3e9534c8c419cbded06a1..pull/480946/head))
Merge: [`b44c2aa3f3e4e0baaaa3c60cbfac1546946ede9b`](https://github.com/NixOS/nixpkgs/commit/b44c2aa3f3e4e0baaaa3c60cbfac1546946ede9b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21116956988

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480946-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p52n0jzrrd7xc1ydgaq4dlh8cz8myf8m-lazydocker-0.24.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480946-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3cgcgwrg0c3nnsg9gby606wb860rdah0-lazydocker-0.24.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480946-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6nl2xkj34r1psg7qj9f8h7zfx5d478m9-lazydocker-0.24.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480946-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vgs7ymas32xsig1jfirvr8xgbvsw4yaw-lazydocker-0.24.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lazydocker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lazydocker

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lazydocker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lazydocker
