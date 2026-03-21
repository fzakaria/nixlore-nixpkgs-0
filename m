From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-v5: 0.8.2 -> 0.12.1
Date: Sat, 21 Mar 2026 02:34:57 +0000
Message-ID: <467266.c4101893252@nixpkgs.nixlore.dev>
In-Reply-To: <467266@nixpkgs.nixlore.dev>
References: <467266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467266#issuecomment-4101893252
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467266`
Commit: [`eac4bd55791978eff6d6a8138e09c90537327802`](https://github.com/NixOS/nixpkgs/commit/eac4bd55791978eff6d6a8138e09c90537327802) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eac4bd55791978eff6d6a8138e09c90537327802..pull/467266/head))
Merge: [`d80284fadb54955c9768b64bdc1636fe8ddf7376`](https://github.com/NixOS/nixpkgs/commit/d80284fadb54955c9768b64bdc1636fe8ddf7376)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23370086204

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467266-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5v07cfc2kn0pq3041ppbir73rm19pn4p-cargo-v5-0.12.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467266-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/58g7idplkrzgb0wgj74czxknfpnn0yhg-cargo-v5-0.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-v5

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-v5
