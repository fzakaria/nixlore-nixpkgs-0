From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix-moretea: update dependencies for yarn2nix
Date: Wed, 26 Nov 2025 22:01:31 +0000
Message-ID: <465389.c3583343039@nixpkgs.nixlore.dev>
In-Reply-To: <465389@nixpkgs.nixlore.dev>
References: <465389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465389#issuecomment-3583343039
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465389`
Commit: [`840639e826c82150ddde94cc8f6235550ea3b39b`](https://github.com/NixOS/nixpkgs/commit/840639e826c82150ddde94cc8f6235550ea3b39b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/840639e826c82150ddde94cc8f6235550ea3b39b..pull/465389/head))
Merge: [`fa992110a6de224c4e4d9e231b338eff4c19b5ae`](https://github.com/NixOS/nixpkgs/commit/fa992110a6de224c4e4d9e231b338eff4c19b5ae)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19718366946

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465389-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k75y0dswdjibml18gazjcm9qqhhrb5yl-yarn2nix-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465389-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fbwzblqivh4l90x46lbgwnp8fpahn6a7-yarn2nix-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465389-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1gccbdh4vx9sc05vlmqdmqkf26hyp8gl-yarn2nix-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465389-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1q2njc5bcw7pqgs9vsvvz58l6z3hzn3s-yarn2nix-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yarn2nix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yarn2nix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yarn2nix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yarn2nix
