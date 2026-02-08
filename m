From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.puffer: 1.0.0 -> 1.1.0
Date: Sun, 08 Feb 2026 02:18:59 +0000
Message-ID: <486689.c3865962744@nixpkgs.nixlore.dev>
In-Reply-To: <486689@nixpkgs.nixlore.dev>
References: <486689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486689#issuecomment-3865962744
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486689`
Commit: [`cc06e785fa3d644bc20f4e9e3132ce233f5b5535`](https://github.com/NixOS/nixpkgs/commit/cc06e785fa3d644bc20f4e9e3132ce233f5b5535) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc06e785fa3d644bc20f4e9e3132ce233f5b5535..pull/486689/head))
Merge: [`b5d5b832ac511e2d0218245e3fc08194f29c22a2`](https://github.com/NixOS/nixpkgs/commit/b5d5b832ac511e2d0218245e3fc08194f29c22a2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790591783

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486689-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p7w0rsajnjh7qggw8fg72fj9ckyvgsd8-fishplugin-puffer-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486689-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q5lqvminxk7ki48d3d7x85gvjw2pvgzs-fishplugin-puffer-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486689-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kjlrcpzx2ixs1m3yrib6fp4l4pmvkvgj-fishplugin-puffer-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486689-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9x5l6pissha21wfssl7bw533k2fxjv6y-fishplugin-puffer-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.puffer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fishPlugins.puffer

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fishPlugins.puffer

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fishPlugins.puffer
