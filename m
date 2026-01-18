From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: 1.41.5 -> 1.41.8
Date: Sun, 18 Jan 2026 21:44:08 +0000
Message-ID: <459668.c3765778961@nixpkgs.nixlore.dev>
In-Reply-To: <459668@nixpkgs.nixlore.dev>
References: <459668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459668#issuecomment-3765778961
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459668`
Commit: [`3619e8471bfb982beb12c17220ab7fc1daafaa64`](https://github.com/NixOS/nixpkgs/commit/3619e8471bfb982beb12c17220ab7fc1daafaa64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3619e8471bfb982beb12c17220ab7fc1daafaa64..pull/459668/head))
Merge: [`c59beac58eabc7dc0377127e9ee20f5d9d380017`](https://github.com/NixOS/nixpkgs/commit/c59beac58eabc7dc0377127e9ee20f5d9d380017)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21117569958

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459668-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bjsg5shpkzz38bhdmpgafhzvbbg5a980-moon-1.41.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459668-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4ac48rdjm5h2dpnhk129vz6li4ss49x2-moon-1.41.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459668-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5jlb14gwckrissl9q0a9ginhyw66b3zb-moon-1.41.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459668-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l3hz9qwn503wj90ricqplnhqrb91hrjn-moon-1.41.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- moon

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- moon

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- moon
