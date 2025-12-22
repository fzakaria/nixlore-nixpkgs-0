From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] airgorah: fix typo `dessktopItems`
Date: Mon, 22 Dec 2025 22:53:54 +0000
Message-ID: <473433.c3684459216@nixpkgs.nixlore.dev>
In-Reply-To: <473433@nixpkgs.nixlore.dev>
References: <473433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473433#issuecomment-3684459216
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473433`
Commit: [`fd9a636fff6de9f1f335d050be6ed60744a56208`](https://github.com/NixOS/nixpkgs/commit/fd9a636fff6de9f1f335d050be6ed60744a56208) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd9a636fff6de9f1f335d050be6ed60744a56208..pull/473433/head))
Merge: [`a70dbf268c638c0f1318bd6c78e505ced3b6fe4f`](https://github.com/NixOS/nixpkgs/commit/a70dbf268c638c0f1318bd6c78e505ced3b6fe4f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20445942247

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473433-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/irh6pfi4dy3axvfzz1hj7sfa4kb20nsy-airgorah-0.7.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473433-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8avnc2mdw57qfa8fy3s51qfl8qmhs8dr-airgorah-0.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- airgorah

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- airgorah
