From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evhz: unstable-2021-09-20 -> unstable-2025-10-09
Date: Sun, 04 Jan 2026 16:10:18 +0000
Message-ID: <476858.c3708213973@nixpkgs.nixlore.dev>
In-Reply-To: <476858@nixpkgs.nixlore.dev>
References: <476858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476858#issuecomment-3708213973
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476858`
Commit: [`066a8e502cf6d65a18597c54b466791d9334619a`](https://github.com/NixOS/nixpkgs/commit/066a8e502cf6d65a18597c54b466791d9334619a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/066a8e502cf6d65a18597c54b466791d9334619a..pull/476858/head))
Merge: [`54c769a32d63d25a16dc071e6a550a9778fe22ea`](https://github.com/NixOS/nixpkgs/commit/54c769a32d63d25a16dc071e6a550a9778fe22ea)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20695593371

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476858-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6bxdbrjv8s8zq6amaxf79x1hp9xglfli-evhz-unstable-2025-10-09
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476858-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zmd8mghr53phv5xqqlffyascgr0353gn-evhz-unstable-2025-10-09
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- evhz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- evhz
