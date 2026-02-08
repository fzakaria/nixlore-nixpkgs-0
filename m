From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: 0.19.3 -> 0.19.6
Date: Sun, 08 Feb 2026 03:01:37 +0000
Message-ID: <487997.c3866010327@nixpkgs.nixlore.dev>
In-Reply-To: <487997@nixpkgs.nixlore.dev>
References: <487997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487997#issuecomment-3866010327
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487997`
Commit: [`e97a1a7e32c14fec971996ed186138f1f5b441a8`](https://github.com/NixOS/nixpkgs/commit/e97a1a7e32c14fec971996ed186138f1f5b441a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e97a1a7e32c14fec971996ed186138f1f5b441a8..pull/487997/head))
Merge: [`4a34a1c20fdb29ccb2a055fe82ca2073d7153ba8`](https://github.com/NixOS/nixpkgs/commit/4a34a1c20fdb29ccb2a055fe82ca2073d7153ba8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790896196

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487997-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6x1jyfy3qp33b6q5xizx4rxjvk94pgkx-vicinae-0.19.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487997-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vd9cyzwmkva2d6hik2mdzyw0h19yc0zi-vicinae-0.19.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vicinae

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vicinae

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
