From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.88.132 -> 1.88.134
Date: Sun, 22 Mar 2026 02:44:56 +0000
Message-ID: <502050.c4105169558@nixpkgs.nixlore.dev>
In-Reply-To: <502050@nixpkgs.nixlore.dev>
References: <502050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502050#issuecomment-4105169558
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502050`
Commit: [`227232f4e7da2580233f545fe84b5a0cabb649e7`](https://github.com/NixOS/nixpkgs/commit/227232f4e7da2580233f545fe84b5a0cabb649e7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/227232f4e7da2580233f545fe84b5a0cabb649e7..pull/502050/head))
Merge: [`436e730f47ff0ff38c67a7ab454b82092efddad2`](https://github.com/NixOS/nixpkgs/commit/436e730f47ff0ff38c67a7ab454b82092efddad2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23394061272

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502050-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/axxq0hbjl40my1n890852gk5c54jzn76-brave-1.88.134
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502050-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lf9w4amrzpi94wh9jh7ss3029d2z81ar-brave-1.88.134
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502050-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/27nfwg4v9rl03mbkmwsh7qjnr4i3dxs7-brave-1.88.134
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502050-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ksc68v1w7dyrxjz87i6ganm52rg4b55b-brave-1.88.134
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brave

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- brave

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- brave
