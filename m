From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] havn: 0.3.5 -> 0.3.6
Date: Sun, 26 Apr 2026 20:18:06 +0000
Message-ID: <513174.c4322912901@nixpkgs.nixlore.dev>
In-Reply-To: <513174@nixpkgs.nixlore.dev>
References: <513174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513174#issuecomment-4322912901
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513174`
Commit: [`3d803f57296887e5b52c526f36c52b9cc4be564e`](https://github.com/NixOS/nixpkgs/commit/3d803f57296887e5b52c526f36c52b9cc4be564e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d803f57296887e5b52c526f36c52b9cc4be564e..pull/513174/head))
Merge: [`960ce7c61a40e269dacf99672a620a2c019cf715`](https://github.com/NixOS/nixpkgs/commit/960ce7c61a40e269dacf99672a620a2c019cf715)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24966014264

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513174-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1ahc5xzm1yagbfghmx8gcgis73iqnc5m-havn-0.3.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513174-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hcnk2awglvxl3jklp5mbj501nzkgjhla-havn-0.3.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- havn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- havn
