From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpm: 1.1.0 -> 1.2.0
Date: Mon, 16 Mar 2026 22:01:40 +0000
Message-ID: <500041.c4070897435@nixpkgs.nixlore.dev>
In-Reply-To: <500041@nixpkgs.nixlore.dev>
References: <500041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500041#issuecomment-4070897435
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500041`
Commit: [`67c1f597b10b81ffbe94cbb1b5dec537132ae102`](https://github.com/NixOS/nixpkgs/commit/67c1f597b10b81ffbe94cbb1b5dec537132ae102) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67c1f597b10b81ffbe94cbb1b5dec537132ae102..pull/500041/head))
Merge: [`ab6bb9e244b8054c5d1f2e7bc425270827e2517e`](https://github.com/NixOS/nixpkgs/commit/ab6bb9e244b8054c5d1f2e7bc425270827e2517e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23167809641

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500041-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dlfjm5hsv8spp8z95jfrvj627rf64smc-jpm-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500041-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/33h81whar3gd1xa446p35snzs3chk1p2-jpm-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500041-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6hvpgd0zsscwqyvapy89qy2rpk4q8z25-jpm-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500041-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/09pzwshcbaja017fzh7ifkc257xdsjdg-jpm-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jpm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jpm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jpm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jpm
