From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dim: 0-unstable-2023-12-29 -> 0-unstable-2025-09-21
Date: Fri, 28 Nov 2025 05:35:10 +0000
Message-ID: <465816.c3587978325@nixpkgs.nixlore.dev>
In-Reply-To: <465816@nixpkgs.nixlore.dev>
References: <465816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465816#issuecomment-3587978325
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465816`
Commit: [`e9970300fc9c9c2e01a86e03e3538d97fbfa2f0d`](https://github.com/NixOS/nixpkgs/commit/e9970300fc9c9c2e01a86e03e3538d97fbfa2f0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9970300fc9c9c2e01a86e03e3538d97fbfa2f0d..pull/465816/head))
Merge: [`b5713130c71f8d8fb4eba1868791ba5c27efefbe`](https://github.com/NixOS/nixpkgs/commit/b5713130c71f8d8fb4eba1868791ba5c27efefbe)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19754775809

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465816-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/93qx6k96p62phj29az9ncr3p0fhv8rsi-dim-0-unstable-2025-09-21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465816-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/280jl2p04ad3jd49pgxk61r2g5hkgcb9-dim-0-unstable-2025-09-21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465816-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/11h9na6ksrqgxwprs6z9yggdi99jm52l-dim-0-unstable-2025-09-21
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465816-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2z9v0892y7yhlydmyc8k4grhcv140w8h-dim-0-unstable-2025-09-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dim
