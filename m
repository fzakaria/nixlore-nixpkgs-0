From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] sharedown: 5.3.6 -> 5.3.6-unstable-2025-10-29
Date: Tue, 23 Dec 2025 22:14:23 +0000
Message-ID: <473686.c3688100701@nixpkgs.nixlore.dev>
In-Reply-To: <473686@nixpkgs.nixlore.dev>
References: <473686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473686#issuecomment-3688100701
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473686`
Commit: [`e80b83014e66e6eaf14b7cc7672862bfca7a54be`](https://github.com/NixOS/nixpkgs/commit/e80b83014e66e6eaf14b7cc7672862bfca7a54be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e80b83014e66e6eaf14b7cc7672862bfca7a54be..pull/473686/head))
Merge: [`034549fa45a01b61a5480afb5d2b62d37d706fc2`](https://github.com/NixOS/nixpkgs/commit/034549fa45a01b61a5480afb5d2b62d37d706fc2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20472685868

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473686-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/08g8r2wkiylw8bgl21qaq8k9jx36mxka-Sharedown-5.3.6-unstable-2025-12-06
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473686-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sh95pmp28j3fxaf9abmfskpknz578638-Sharedown-5.3.6-unstable-2025-12-06
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sharedown

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sharedown
