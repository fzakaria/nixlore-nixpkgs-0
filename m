From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hayagriva: add trespaul as maintainer
Date: Sun, 05 Apr 2026 00:05:33 +0000
Message-ID: <502492.c4187958954@nixpkgs.nixlore.dev>
In-Reply-To: <502492@nixpkgs.nixlore.dev>
References: <502492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502492#issuecomment-4187958954
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502492`
Commit: [`0965ae890a2e276e0a9c77d530e675bc769a2edf`](https://github.com/NixOS/nixpkgs/commit/0965ae890a2e276e0a9c77d530e675bc769a2edf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0965ae890a2e276e0a9c77d530e675bc769a2edf..pull/502492/head))
Merge: [`ec9db6c74eb8d9fd71f7be005c7d7654861ccd07`](https://github.com/NixOS/nixpkgs/commit/ec9db6c74eb8d9fd71f7be005c7d7654861ccd07)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23990247207

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502492-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qqx7qx78h4xy34s189pzq3p8jy7k8s41-hayagriva-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502492-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0wcr8alcfadvwdwv9pnblwhxb6ydcvcm-hayagriva-0.9.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502492-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1454fqsacd2wv5m83qrazyghlh8vp64l-hayagriva-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502492-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j66ypraqsrry6f2n7cbv9lx9b7ymvrbn-hayagriva-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hayagriva

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hayagriva

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hayagriva

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hayagriva
