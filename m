From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadlock-mod-manager: remove webkit environment variables
Date: Tue, 23 Dec 2025 14:56:24 +0000
Message-ID: <473570.c3686927760@nixpkgs.nixlore.dev>
In-Reply-To: <473570@nixpkgs.nixlore.dev>
References: <473570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473570#issuecomment-3686927760
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473570`
Commit: [`cf3fbe0ea96327d85b2c830530ed8427ef7621f4`](https://github.com/NixOS/nixpkgs/commit/cf3fbe0ea96327d85b2c830530ed8427ef7621f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf3fbe0ea96327d85b2c830530ed8427ef7621f4..pull/473570/head))
Merge: [`4718ded3d4c3bc7c1d480de3d7e95ed85366ee0c`](https://github.com/NixOS/nixpkgs/commit/4718ded3d4c3bc7c1d480de3d7e95ed85366ee0c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20463528219

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473570-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/idhmm08y5alhwvykl60qzc7bzhp4hirm-deadlock-mod-manager-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473570-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h4iadcn4dczn6ip78791gbx9rcwa2q1d-deadlock-mod-manager-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deadlock-mod-manager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deadlock-mod-manager
