From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musicpod: 2.14.0 -> 2.16.0
Date: Sat, 18 Apr 2026 15:25:30 +0000
Message-ID: <508364.c4273996103@nixpkgs.nixlore.dev>
In-Reply-To: <508364@nixpkgs.nixlore.dev>
References: <508364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508364#issuecomment-4273996103
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508364`
Commit: [`221e219fbdb4b120378cdde6a1e6f92da417be4c`](https://github.com/NixOS/nixpkgs/commit/221e219fbdb4b120378cdde6a1e6f92da417be4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/221e219fbdb4b120378cdde6a1e6f92da417be4c..pull/508364/head))
Merge: [`5337246a72e72ce67acaaabbcac549fe2f0eb959`](https://github.com/NixOS/nixpkgs/commit/5337246a72e72ce67acaaabbcac549fe2f0eb959)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24607689078

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508364-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dw1a45b7sl27pdv7rz6vbcqgw5k2672m-musicpod-2.16.0 \
  /nix/store/kfr4zwyw22znyixlyrg8zy107hlh9jky-musicpod-2.16.0-debug \
  /nix/store/zv7i5yvcndgd54pn47bzj8y62hx032da-musicpod-2.16.0-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508364-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m0s9d3rbnp5w0f4vhmi0kn884anfmlj4-musicpod-2.16.0 \
  /nix/store/rn6v7d0axkjp2dqw1y98sjwkms8v679i-musicpod-2.16.0-debug \
  /nix/store/w6rgnwhx93acb9sjx4dh6aklwqgfgasf-musicpod-2.16.0-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- musicpod
- musicpod.debug
- musicpod.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- musicpod
- musicpod.debug
- musicpod.pubcache
