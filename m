From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-acl: 0.0.1-unstable-2026-04-01 -> 0.0.1-unstable-2026-04-16
Date: Sat, 18 Apr 2026 15:32:00 +0000
Message-ID: <508725.c4274006533@nixpkgs.nixlore.dev>
In-Reply-To: <508725@nixpkgs.nixlore.dev>
References: <508725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508725#issuecomment-4274006533
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508725`
Commit: [`b7bd9f57bbd175bdf4cdee4811451510ec17164c`](https://github.com/NixOS/nixpkgs/commit/b7bd9f57bbd175bdf4cdee4811451510ec17164c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7bd9f57bbd175bdf4cdee4811451510ec17164c..pull/508725/head))
Merge: [`f54744551993c5806e8e4c109c8ff78b2d6d1f03`](https://github.com/NixOS/nixpkgs/commit/f54744551993c5806e8e4c109c8ff78b2d6d1f03)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24607779592

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508725-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/78qim615klh4lanz12cz16wz4gppw9nb-uutils-acl-0.0.1-unstable-2026-04-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508725-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z8gj7z7j8wvkimqp354q2wskns5kpld7-uutils-acl-0.0.1-unstable-2026-04-16
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508725-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jkh07f65hsfm9ra2ygprib3841vmffqz-uutils-acl-0.0.1-unstable-2026-04-16
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508725-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lxdyc1r60c2wlgg0d4vzbin89cfw5rw0-uutils-acl-0.0.1-unstable-2026-04-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-acl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-acl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- uutils-acl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- uutils-acl
