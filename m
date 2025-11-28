From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sharedown: 5.3.6 -> 5.3.6-unstable-2025-10-29
Date: Fri, 28 Nov 2025 06:06:41 +0000
Message-ID: <465846.c3588028204@nixpkgs.nixlore.dev>
In-Reply-To: <465846@nixpkgs.nixlore.dev>
References: <465846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465846#issuecomment-3588028204
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465846`
Commit: [`539a4b50ca476b1cbb311deb0843d3414be1d989`](https://github.com/NixOS/nixpkgs/commit/539a4b50ca476b1cbb311deb0843d3414be1d989) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/539a4b50ca476b1cbb311deb0843d3414be1d989..pull/465846/head))
Merge: [`4a88ce72eeff313c0958fcce960c7b45c485dddd`](https://github.com/NixOS/nixpkgs/commit/4a88ce72eeff313c0958fcce960c7b45c485dddd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19755467845

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465846-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wi9k6sxllh0dm9bnc22zs91rmnwhj9w8-Sharedown-5.3.6-unstable-2025-10-29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465846-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mbx6p1c17xknz2dfvwd8akrp0j6pr50h-Sharedown-5.3.6-unstable-2025-10-29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sharedown

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sharedown

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
