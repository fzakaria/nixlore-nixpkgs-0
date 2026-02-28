From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.17.5 -> 1.17.6
Date: Sat, 28 Feb 2026 16:47:00 +0000
Message-ID: <495110.c3977407093@nixpkgs.nixlore.dev>
In-Reply-To: <495110@nixpkgs.nixlore.dev>
References: <495110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495110#issuecomment-3977407093
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495110`
Commit: [`06a94a489a48a5291b483c797eb96a658f26333c`](https://github.com/NixOS/nixpkgs/commit/06a94a489a48a5291b483c797eb96a658f26333c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06a94a489a48a5291b483c797eb96a658f26333c..pull/495110/head))
Merge: [`94b9a7921c91b69aaaae383f7e661c2bf1d4f34b`](https://github.com/NixOS/nixpkgs/commit/94b9a7921c91b69aaaae383f7e661c2bf1d4f34b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22524383543

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495110-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fzlrwrr08lkqdxag83pbaggvygkksfcv-cargo-binstall-1.17.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495110-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bjj4yxpda0rmcyc8yv4fcg0g8b0dqd2r-cargo-binstall-1.17.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495110-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hykmzl05syf0irnqvs6hvdriz6vxlv56-cargo-binstall-1.17.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495110-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/alqi0zavb8mzx4wd3psr83yyq82ikc5r-cargo-binstall-1.17.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall
