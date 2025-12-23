From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sharedown: 5.3.6 -> 5.3.6-unstable-2025-10-29
Date: Tue, 23 Dec 2025 22:02:30 +0000
Message-ID: <465846.c3688082875@nixpkgs.nixlore.dev>
In-Reply-To: <465846@nixpkgs.nixlore.dev>
References: <465846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465846#issuecomment-3688082875
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465846`
Commit: [`8f360ef67cfda23d5d67ed7e7bef36248131f54d`](https://github.com/NixOS/nixpkgs/commit/8f360ef67cfda23d5d67ed7e7bef36248131f54d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f360ef67cfda23d5d67ed7e7bef36248131f54d..pull/465846/head))
Merge: [`bb2b37458312fd926d8124e9d2cdc08dd911bf50`](https://github.com/NixOS/nixpkgs/commit/bb2b37458312fd926d8124e9d2cdc08dd911bf50)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20472472659

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465846-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s380kdxm6z640x7ma3bpg83qpki28z7h-Sharedown-5.3.6-unstable-2025-12-06
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465846-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nvq5pch3amdz8jzzplginwmmikg1ha0a-Sharedown-5.3.6-unstable-2025-12-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sharedown

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sharedown
