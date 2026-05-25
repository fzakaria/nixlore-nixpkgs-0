From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 10.3.0 -> 10.4.0
Date: Mon, 25 May 2026 21:41:48 +0000
Message-ID: <524208.c4537440307@nixpkgs.nixlore.dev>
In-Reply-To: <524208@nixpkgs.nixlore.dev>
References: <524208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524208#issuecomment-4537440307
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524208`
Commit: [`199418b360f6c1daf94394dd6962c71a3ae23fe7`](https://github.com/NixOS/nixpkgs/commit/199418b360f6c1daf94394dd6962c71a3ae23fe7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/199418b360f6c1daf94394dd6962c71a3ae23fe7..pull/524208/head))
Merge: [`f86cc755af1451755ed82412be316b2f200f9a10`](https://github.com/NixOS/nixpkgs/commit/f86cc755af1451755ed82412be316b2f200f9a10)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26420709261

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524208-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kw73vvkdky4cj8qxpmvdnrq7n9bn05kx-eslint-10.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524208-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mdjxjd6bg9h162x4y8ppjvkh252gglj0-eslint-10.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524208-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j2d3l28al2vqimfmzzpd9wzvhgw12p9w-eslint-10.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524208-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q7klkgkyhdnv56qhswp1mwcpbhdr7g93-eslint-10.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint
