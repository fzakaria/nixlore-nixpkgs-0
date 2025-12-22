From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] airgorah: fix typo `dessktopItems`
Date: Mon, 22 Dec 2025 22:54:11 +0000
Message-ID: <473432.c3684459627@nixpkgs.nixlore.dev>
In-Reply-To: <473432@nixpkgs.nixlore.dev>
References: <473432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473432#issuecomment-3684459627
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473432`
Commit: [`255d9f645ad1f4fd7f41af1899b2aa4aee1937eb`](https://github.com/NixOS/nixpkgs/commit/255d9f645ad1f4fd7f41af1899b2aa4aee1937eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/255d9f645ad1f4fd7f41af1899b2aa4aee1937eb..pull/473432/head))
Merge: [`f4a6d247ddce3c531801fe3d4682e863fb42ecd0`](https://github.com/NixOS/nixpkgs/commit/f4a6d247ddce3c531801fe3d4682e863fb42ecd0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20445938995

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473432-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hy3w547ny64nbjxcv3qp1glxb5igi4z2-airgorah-0.7.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473432-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yxcrcr6dlix28z9ygadlcs0ky7r2khgm-airgorah-0.7.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- airgorah

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- airgorah
