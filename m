From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.16.1 -> 2.17.0
Date: Sun, 29 Mar 2026 02:23:57 +0000
Message-ID: <504386.c4149258887@nixpkgs.nixlore.dev>
In-Reply-To: <504386@nixpkgs.nixlore.dev>
References: <504386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504386#issuecomment-4149258887
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504386`
Commit: [`7e77fe418b1c54522f07fbeff0b0b37a274f80f9`](https://github.com/NixOS/nixpkgs/commit/7e77fe418b1c54522f07fbeff0b0b37a274f80f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7e77fe418b1c54522f07fbeff0b0b37a274f80f9..pull/504386/head))
Merge: [`4e0d592da659b1f997cc01733caafb8cdf3b4f25`](https://github.com/NixOS/nixpkgs/commit/4e0d592da659b1f997cc01733caafb8cdf3b4f25)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699412136

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504386-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vjljlinzqjy1nkfzb6zz8klwc1230r1m-Tautulli-2.17.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504386-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8k1dwyy711674mqjsb7lnvhwhd5jd0vr-Tautulli-2.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tautulli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tautulli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
