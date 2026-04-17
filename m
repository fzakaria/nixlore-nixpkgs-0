From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix-diff: 1.4.1 -> 1.5.0
Date: Fri, 17 Apr 2026 02:00:52 +0000
Message-ID: <510541.c4264750415@nixpkgs.nixlore.dev>
In-Reply-To: <510541@nixpkgs.nixlore.dev>
References: <510541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510541#issuecomment-4264750415
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510541`
Commit: [`f37c0d1d23d2fc53d7e1127f0eb92eaaaf54bf6f`](https://github.com/NixOS/nixpkgs/commit/f37c0d1d23d2fc53d7e1127f0eb92eaaaf54bf6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f37c0d1d23d2fc53d7e1127f0eb92eaaaf54bf6f..pull/510541/head))
Merge: [`fde68ef55bc8ed2175abc9c25551197b3e6b6556`](https://github.com/NixOS/nixpkgs/commit/fde68ef55bc8ed2175abc9c25551197b3e6b6556)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24543616618

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510541-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mwnbpws53klwv0clcv5sp6rsb75kl705-lix-diff-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510541-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s62jwhii04mk16j29k3gkq9sbsn0v02n-lix-diff-1.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510541-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w9gnw7lbrdw3snc1zq6m1aww4cwnbzy5-lix-diff-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510541-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0il4bszmf5ndncbq1nf3ajfnlilbp3d6-lix-diff-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lix-diff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lix-diff

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lix-diff

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lix-diff
