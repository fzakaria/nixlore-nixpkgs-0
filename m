From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 9.39.1 -> 9.39.2
Date: Sun, 14 Dec 2025 02:30:38 +0000
Message-ID: <470583.c3650080901@nixpkgs.nixlore.dev>
In-Reply-To: <470583@nixpkgs.nixlore.dev>
References: <470583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470583#issuecomment-3650080901
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470583`
Commit: [`8649633d1c3eef5578ef73db91ed24c4cc37c0fd`](https://github.com/NixOS/nixpkgs/commit/8649633d1c3eef5578ef73db91ed24c4cc37c0fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8649633d1c3eef5578ef73db91ed24c4cc37c0fd..pull/470583/head))
Merge: [`cf595a10c72e4e47962e54cfec9106beb8cdd238`](https://github.com/NixOS/nixpkgs/commit/cf595a10c72e4e47962e54cfec9106beb8cdd238)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20201322984

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mh2kj8m8lvkbgvb8ifiy0fsdjk5smmy3-eslint-9.39.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470583-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/59sdi9h7wlyfydzl30l0bmswlr19yhqk-eslint-9.39.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470583-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q8f1nm64bkcmk4cpfsbrgqrk55m4crv5-eslint-9.39.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470583-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/la50hv9vcigpag5lbqr7yli0sb1pqh7f-eslint-9.39.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- eslint
