From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] kopia-ui: 0.22.0 -> 0.22.3
Date: Sun, 07 Dec 2025 18:57:42 +0000
Message-ID: <468756.c3622889766@nixpkgs.nixlore.dev>
In-Reply-To: <468756@nixpkgs.nixlore.dev>
References: <468756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468756#issuecomment-3622889766
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468756`
Commit: [`a9a5203392be415fdc399dae4ed914a3389d540b`](https://github.com/NixOS/nixpkgs/commit/a9a5203392be415fdc399dae4ed914a3389d540b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9a5203392be415fdc399dae4ed914a3389d540b..pull/468756/head))
Merge: [`310e32ab5437614ac37bdbf252eaf26c7ff104d4`](https://github.com/NixOS/nixpkgs/commit/310e32ab5437614ac37bdbf252eaf26c7ff104d4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20008799532

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468756-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nfq4760dgyhxqkrwk1lqfysla4n43pl1-kopia-ui-0.22.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468756-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mr06vhmp4cr8fl183p2d11qs0gjmdkqq-kopia-ui-0.22.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kopia-ui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kopia-ui
