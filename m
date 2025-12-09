From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nh,nh-unwrapped}: fix search; add mdaniels5757 as co-maintainer
Date: Tue, 09 Dec 2025 01:15:02 +0000
Message-ID: <469136.c3629759798@nixpkgs.nixlore.dev>
In-Reply-To: <469136@nixpkgs.nixlore.dev>
References: <469136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469136#issuecomment-3629759798
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469136`
Commit: [`33ca919914ab851e003736f3967e62aa751d489b`](https://github.com/NixOS/nixpkgs/commit/33ca919914ab851e003736f3967e62aa751d489b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33ca919914ab851e003736f3967e62aa751d489b..pull/469136/head))
Merge: [`9ba713d043fa7442fc43d1a342bd4ba1b3a56d21`](https://github.com/NixOS/nixpkgs/commit/9ba713d043fa7442fc43d1a342bd4ba1b3a56d21)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20048101105

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469136-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j09makqfdf7g1k24afrjdw5f8gfslgmv-nh-unwrapped-4.2.0 \
  /nix/store/4z392ks3a87rhb5cs3fmzgbh0kdpk6r4-nh-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469136-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vbb8vih22gxnkqfhzxcl2450z0b8ndfi-nh-4.2.0 \
  /nix/store/bnqydsvwh0gy9xn7836yyp6fvf1gsyp6-nh-unwrapped-4.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469136-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8fh0rvghgva6cq7hlhq9kyspz64in2ln-nh-unwrapped-4.2.0 \
  /nix/store/3svm52n616zavx0nkh4qjz2x2brd5pg1-nh-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469136-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/az1ivmmb6x9m449lbls94zsfnqhgqqgm-nh-4.2.0 \
  /nix/store/6p4ahac0i114sc25h5488vwgxbbf97q4-nh-unwrapped-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nh
- nh-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nh
- nh-unwrapped

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nh
- nh-unwrapped

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nh
- nh-unwrapped
