From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 10.2.0 -> 10.2.1
Date: Wed, 22 Apr 2026 21:51:30 +0000
Message-ID: <512545.c4300191070@nixpkgs.nixlore.dev>
In-Reply-To: <512545@nixpkgs.nixlore.dev>
References: <512545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512545#issuecomment-4300191070
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512545`
Commit: [`bad6683192cd4e69611f162367c3a90dc65a8290`](https://github.com/NixOS/nixpkgs/commit/bad6683192cd4e69611f162367c3a90dc65a8290) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bad6683192cd4e69611f162367c3a90dc65a8290..pull/512545/head))
Merge: [`6e4b90d7a07228b9977da84f94f0ffacbadec941`](https://github.com/NixOS/nixpkgs/commit/6e4b90d7a07228b9977da84f94f0ffacbadec941)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24804226828

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512545-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/93fbqc210d34914yxzpf3sqldmlfqwsr-eslint-10.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512545-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4qnkl660l9a9xd81lr246b63gzy0g7wj-eslint-10.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512545-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y8fqmjq6sfvi1vf19zjdc027c3p64jj9-eslint-10.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512545-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zc9smdbjhcji7smwjw9yh5vkfxb0ajr2-eslint-10.2.1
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint
