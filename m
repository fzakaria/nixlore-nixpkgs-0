From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ersatztv: 26.1.1 -> 26.2.0
Date: Sun, 08 Feb 2026 03:45:44 +0000
Message-ID: <487555.c3866063077@nixpkgs.nixlore.dev>
In-Reply-To: <487555@nixpkgs.nixlore.dev>
References: <487555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487555#issuecomment-3866063077
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487555`
Commit: [`483027f8bc936606d5fc88eb348cc6639f2e85ec`](https://github.com/NixOS/nixpkgs/commit/483027f8bc936606d5fc88eb348cc6639f2e85ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/483027f8bc936606d5fc88eb348cc6639f2e85ec..pull/487555/head))
Merge: [`1547b95aa5c43b91e35286beb4c1486bf3f9ef01`](https://github.com/NixOS/nixpkgs/commit/1547b95aa5c43b91e35286beb4c1486bf3f9ef01)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790934777

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487555-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zwj2ywa6fnz10df9jaz104hmqhg6fwyw-ersatztv-26.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487555-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8z4bhi5cjznkns6yr9sdc6r20kyqmawg-ersatztv-26.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487555-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2ck62kz1bmff68vryb36d8p7rbwki4cl-ersatztv-26.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487555-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hnwb92iri046glvl84aa4xq4pwbpsb9c-ersatztv-26.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ersatztv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ersatztv

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ersatztv

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ersatztv
