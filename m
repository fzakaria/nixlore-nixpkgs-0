From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.19.0 -> 1.20.0
Date: Mon, 01 Dec 2025 02:58:48 +0000
Message-ID: <463003.c3594319462@nixpkgs.nixlore.dev>
In-Reply-To: <463003@nixpkgs.nixlore.dev>
References: <463003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463003#issuecomment-3594319462
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#463003](https://github.com/NixOS/nixpkgs/pull/463003)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463003`
Commit: [`e1f05aabf9ee41bba84c830f347f856aa531f46a`](https://github.com/NixOS/nixpkgs/commit/e1f05aabf9ee41bba84c830f347f856aa531f46a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1f05aabf9ee41bba84c830f347f856aa531f46a..pull/463003/head))
Merge: [`946e3504cc4209a4f3407147e5d532f2868b7196`](https://github.com/NixOS/nixpkgs/commit/946e3504cc4209a4f3407147e5d532f2868b7196)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19809545070

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463003-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rga5hqya62xp334aihk4mwjqmqyz6r5z-hyperfine-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463003-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/297pyv1q28rx96ywy1vk6g2a4375mb4n-hyperfine-1.20.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463003-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s0mr54r433i52jzc7bnpv7dldqdia2h1-hyperfine-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463003-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7m367cq9gyxkak29m9vfwj8zk06w45jl-hyperfine-1.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyperfine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyperfine

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyperfine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyperfine
