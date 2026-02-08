From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-abbr: 6.4.0 -> 6.5.0
Date: Sun, 08 Feb 2026 02:03:19 +0000
Message-ID: <486884.c3865939371@nixpkgs.nixlore.dev>
In-Reply-To: <486884@nixpkgs.nixlore.dev>
References: <486884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486884#issuecomment-3865939371
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486884`
Commit: [`e6e0d33f7c57cc5e155a0ea7e4f1d481a931737f`](https://github.com/NixOS/nixpkgs/commit/e6e0d33f7c57cc5e155a0ea7e4f1d481a931737f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6e0d33f7c57cc5e155a0ea7e4f1d481a931737f..pull/486884/head))
Merge: [`88a1a19612fbe10ee304c6bd34ebaee7889831f9`](https://github.com/NixOS/nixpkgs/commit/88a1a19612fbe10ee304c6bd34ebaee7889831f9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790455880

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486884-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7xjdhxqd75jich5jc7vp5rlixzj7k5r9-zsh-abbr-6.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486884-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/617qxbgnqwk81im85ab3vsys8bspcq6y-zsh-abbr-6.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486884-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nq6jb93rrs6hn98bp38p6hajwvy4n69n-zsh-abbr-6.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486884-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ymsf37ppls7k3lfv7m069r4wq33i0mb0-zsh-abbr-6.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zsh-abbr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zsh-abbr

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zsh-abbr

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zsh-abbr
