From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siketyan-ghr: 0.4.4 -> 0.4.5
Date: Sun, 26 Apr 2026 20:39:23 +0000
Message-ID: <513199.c4322951064@nixpkgs.nixlore.dev>
In-Reply-To: <513199@nixpkgs.nixlore.dev>
References: <513199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513199#issuecomment-4322951064
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513199`
Commit: [`be15e08208f7b16313fda591d2053d37289f8784`](https://github.com/NixOS/nixpkgs/commit/be15e08208f7b16313fda591d2053d37289f8784) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be15e08208f7b16313fda591d2053d37289f8784..pull/513199/head))
Merge: [`bcc7f51873791e69f32b747ebd37b3b1579a62d5`](https://github.com/NixOS/nixpkgs/commit/bcc7f51873791e69f32b747ebd37b3b1579a62d5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965995198

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513199-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m1kp08rr9nx8wwmyvdkmv3hkffmqis0p-ghr-0.4.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513199-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sr27dhidghhssxj1cjrqind4ka6ffz5x-ghr-0.4.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513199-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/scxvmgh00fr65ih1ihz6sbkvlsbmr3wx-ghr-0.4.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513199-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/85w9rdm5p9nc4186jxdzzxy8h3g6ygvm-ghr-0.4.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- siketyan-ghr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- siketyan-ghr

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- siketyan-ghr

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- siketyan-ghr
