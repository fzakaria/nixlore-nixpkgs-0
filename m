From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yatto: 0.21.7 -> 1.2.0
Date: Sat, 04 Apr 2026 02:55:49 +0000
Message-ID: <503349.c4186113515@nixpkgs.nixlore.dev>
In-Reply-To: <503349@nixpkgs.nixlore.dev>
References: <503349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503349#issuecomment-4186113515
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503349`
Commit: [`e942871150a2042a9512612a9387cf33572971f3`](https://github.com/NixOS/nixpkgs/commit/e942871150a2042a9512612a9387cf33572971f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e942871150a2042a9512612a9387cf33572971f3..pull/503349/head))
Merge: [`1472df9d8c870fe1f053ecf3848ea200ab0dea94`](https://github.com/NixOS/nixpkgs/commit/1472df9d8c870fe1f053ecf3848ea200ab0dea94)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23969737988

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503349-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cfichwhw53q9gjc8gb9kdj89vf06jjrq-yatto-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503349-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/10d7vhdpmcj6j0dql9nw1rb7rg5m1wkf-yatto-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503349-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bx08cjdh7qrzsdf5j5l0alnncar87pwh-yatto-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503349-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ipbvlmqihdyqm5w63k7idmcqbvaldc7v-yatto-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yatto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yatto

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yatto

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yatto
