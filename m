From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-posh: 26.23.6 -> 29.0.2
Date: Sat, 17 Jan 2026 15:38:26 +0000
Message-ID: <447017.c3764030348@nixpkgs.nixlore.dev>
In-Reply-To: <447017@nixpkgs.nixlore.dev>
References: <447017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447017#issuecomment-3764030348
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447017`
Commit: [`36e2d53799987d8b0b64a3514b62e7260e839914`](https://github.com/NixOS/nixpkgs/commit/36e2d53799987d8b0b64a3514b62e7260e839914) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36e2d53799987d8b0b64a3514b62e7260e839914..pull/447017/head))
Merge: [`ed0759d4162955df4b7836cf076b59cbb6866f14`](https://github.com/NixOS/nixpkgs/commit/ed0759d4162955df4b7836cf076b59cbb6866f14)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21096550728

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447017-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vqvpj0aqz1y2wzdmmzclxwwz5vz0xr5v-oh-my-posh-29.0.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447017-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hhpxrjj51v02slrmr74gxivb97ishp44-oh-my-posh-29.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447017-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7v8ziwps2bqk0qmmjzk79y7x53y72x06-oh-my-posh-29.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447017-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/89cjdnff573ai4pqw5ijpgg9c1cbaf8s-oh-my-posh-29.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oh-my-posh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oh-my-posh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oh-my-posh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oh-my-posh
